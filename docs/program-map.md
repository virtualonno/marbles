# Program map

*Marble Madness* occupies 128 KiB of PRG-ROM organized as four 32 KiB Mapper 7 (AxROM) banks mapped into `$8000`–`$FFFF`, plus 2 KiB of internal NES RAM (`$0000`–`$07FF`) and 8 KiB of cartridge CHR-RAM (`$0000`–`$1FFF` on the PPU bus). Because AxROM switches the entire 32 KiB CPU window on every mapper store, the cartridge has no fixed bank; all four banks end with a synchronized trampoline tail anchored at `$FF69` (USA) or `$FF80` (Europe).

## PRG-ROM bank overview

| Bank | Segment | Synchronized tail | Primary responsibilities | Modules |
| --- | --- | --- | --- | --- |
| 0 | `BANK0` | `BANK0_TAIL` | Main loop, reset, NMI dispatch, menus, name entry, high scores, player and actor simulation, isometric physics, rebounds, HUD, palette and scroll queues | `src/bank0/` (38 files) |
| 1 | `BANK1`, `BANK1_MASKS` | `BANK1_TAIL` | Course heightmaps and surface probing, contact dispatch, checkpoints, hazards, page-aligned visibility masks (`BANK1_MASKS align = $100`) and `$0700`/`$0728` RAM kernel, PAL high-score seed | `src/bank1/` (20 files) |
| 2 | `BANK2` | `BANK2_TAIL` | Course row and sprite streams, screen command descriptors, entity spawn tables, CHR-RAM 1-bit/2-bit glyph uploaders, intro and overlay drawings | `src/bank2/` (18 files) |
| 3 | `BANK3` | `BANK3_TAIL` | 19-opcode music and SFX sequencer (10 songs, 10 effects), bulk RLE and raw PPU pattern uploaders, course background patch tables, Rare logo stream | `src/bank3/` (11 files) |

The shared root `src/marblemadness.s` includes `src/common/header.s` (optional 16-byte NES 2.0 `HEADER` segment under `-D WITH_HEADER=1`) and sequences all four bank bodies and their `BANK_TRAMPOLINE` tails (`src/common/bank_trampoline.s`).

## Why moving the sound driver changes a graphics tile

In Bank 3, graphics data runs straight into executable audio code with no end-of-stream terminator. When `setup_course` (`src/bank0/race/course_setup.s`) initializes the Practice course (`COURSE_PRACTICE`, `zp_course = 0`), it loads `course_block_offsets[0]` (`PPU_BLOCK_PRACTICE_OBJ = $05`) and calls `upload_ppu_block` (`src/bank3/ppu_blocks.s`). Descriptor `PPU_BLOCK_PRACTICE_OBJ` (`$05`, `ppu_block_01`, distinct from `PPU_BLOCK_COMMON_OBJ_1930 = $19` whose source label is `ppu_block_05`) requests 48 tiles (768 bytes) at PPU `$1010`–`$130F` with `CHR_FLAG_RUNS` (`$80`) set on `ppu_hi`, dispatching to the `$00`/`$FF` run-length expander `expand_chr_runs`.

Because `expand_chr_runs` counts only emitted output tiles (`48 × 16 = 768` bytes) and never checks for an input sentinel, it consumes 550 contiguous encoded bytes spanning three adjacent Bank 3 regions (guarded by compile-time `.assert`s in `src/bank3/audio_engine.s`):

1. `ppu_block_01` (`235` encoded bytes, `$A0C7`–`$A1B1` USA / `$A0D0`–`$A1BA` Europe) expands to 304 bytes (19 tiles) at PPU `$1010`–`$113F`.
2. `ppu_block_05` (`286` encoded bytes, `$A1B2`–`$A2CF` USA / `$A1BB`–`$A2D8` Europe; also referenced independently by `PPU_BLOCK_COMMON_OBJ_1930` = `$19` for 18 tiles at PPU `$1930`) expands to 288 bytes (18 tiles) at PPU `$1140`–`$125F`.
3. The first `29` executable machine-code bytes of `audio_poll_request` (`$A2D0`–`$A2EC` USA / `$A2D9`–`$A2F5` Europe) expand to the remaining 176 bytes (11 tiles) at PPU `$1260`–`$130F`.

```mermaid
flowchart LR
    subgraph B3["Bank 3 contiguous ROM (550 encoded bytes)"]
        S1["Span 1: ppu_block_01 (235 B, $A0C7/$A0D0)"]
        S2["Span 2: ppu_block_05 (286 B, $A1B2/$A1BB)"]
        S3["Span 3: audio_poll_request +0..+28 (29 B, $A2D0/$A2D9)"]
        S1 --> S2 --> S3
    end

    DEC["expand_chr_runs (48 tiles = 768 output bytes)"]
    S1 --> DEC
    S2 --> DEC
    S3 --> DEC

    subgraph PPU["CHR-RAM sprite pattern table ($1010-$130F)"]
        P1["$1010-$113F: 19 tiles (304 B) from ppu_block_01"]
        P2["$1140-$125F: 18 tiles (288 B) from ppu_block_05"]
        P3["$1260-$126B: 12 literal opcodes/operands (overwritten by ppu_block_16)"]
        P4["$126C-$1300: 149 zeroes from $00 $95 ($126C-$12BF overwritten by ppu_block_16)"]
        P5["$1301-$130F: 15 literal bytes into tile $30 ($130C = $70 USA / $79 EU)"]
    end

    DEC --> P1
    DEC --> P2
    DEC --> P3
    DEC --> P4
    DEC --> P5
```

Inside those 29 executable bytes of `audio_poll_request`, the immediate operand `$00` of `lda #$00` (`A9 00`) acts as an RLE zero-run escape, and the immediately following opcode `$95` of `sta zp_sound_requests,x` (`95 D3` USA / `95 D1` Europe) acts as the run count (`$95 = 149`), emitting 149 zero bytes across PPU `$126C`–`$1300`. The remaining 15 machine-code bytes emit verbatim into PPU `$1301`–`$130F`, populating the rest of sprite tile `$30` (`$1300`–`$130F`).

| `audio_poll_request` offset | 6502 instruction | USA bytes | Europe bytes | RLE interpretation | PPU destination |
| --- | --- | --- | --- | --- | --- |
| `+0..+4` | `lda $0A; and #$03; tax` | `A5 0A 29 03 AA` | `A5 0A 29 03 AA` | 5 literal bytes | `$1260`–`$1264` |
| `+5..+6` | `lda zp_sound_requests,x` | `B5 D3` | `B5 D1` | 2 literal bytes | `$1265`–`$1266` |
| `+7..+11` | `beq @no_request; sta $B6; lda ...` | `F0 12 85 B6 A9` | `F0 12 85 B6 A9` | 5 literal bytes | `$1267`–`$126B` |
| `+12..+13` | `#$00` (of `lda #$00`) + `sta zp,x` opcode | `00 95` | `00 95` | Zero run of 149 (`$95`) bytes | `$126C`–`$1300` |
| `+14` | `zp_sound_requests` operand | `D3` | `D1` | 1 literal byte (tile `$30` plane 0 row 1) | `$1301` |
| `+15..+23` | Three `dex; bmi @route_chN` pairs | `CA 30 0A CA 30 0A CA 30 0A` | `CA 30 0A CA 30 0A CA 30 0A` | 9 literal bytes | `$1302`–`$130A` |
| `+24..+26` | `jmp audio_queue_sfx_ch3` | `4C 70 A3` | `4C 79 A3` | 3 literal bytes (`$130C` = low target byte) | `$130B`–`$130D` |
| `+27..+28` | `rts; jmp` (opcode of `@route_ch0`) | `60 4C` | `60 4C` | 2 literal bytes (tile `$30` plane 1 rows 6–7) | `$130E`–`$130F` |

Later in `setup_course`, Practice invokes `ppu_block_16` (`PPU_BLOCK_PRACTICE_EXTRA` = `$50`, 12 tiles) targeting PPU `$1200`–`$12BF`, overwriting `$1260`–`$126B` and the first 84 zeroes of the `$00 $95` run. Nothing in `setup_course` overwrites PPU `$12C0`–`$130F` (tiles `$2C`–`$30`). Consequently, PPU `$130C` (tile `$30`, bitplane 1, row 4) holds the relocated low byte of `audio_queue_sfx_ch3`: `$70` in USA (`$A370`) and `$79` in Europe (`$A379`), while `$1301` holds the zero-page address of `zp_sound_requests` (`$D3` USA / `$D1` Europe). Shifting `BANK3` in memory relocates `audio_queue_sfx_ch3` and changes the pixel byte uploaded to CHR-RAM at `$130C` (and `$130D` if `audio_queue_sfx_ch3` crosses a page boundary).

Evidence status for this overlap splits into two parts:

- **Statically and trace-proved:** `setup_course` executes `expand_chr_runs` across all 550 bytes into CHR-RAM `$1010`–`$130F` on Practice (confirmed by the 29-byte code-and-data-read PRG overlap at `$A2D0`/`$A2D9` in cold-boot CDL traces in [cartography.md](cartography.md)), and `ppu_block_16` leaves PPU `$12C0`–`$130F` intact.
- **Not observed as visible pixels:** Static overlap analysis and existing gameplay traces do not establish whether any Practice-course OAM sprite ever displays tile `$30` (`$1300`–`$130F`) on screen.

A second code-and-data overlap exists in Bank 1 (`src/bank1/marble/marble_patterns.s`): `marble_frame_53` is 32 data bytes placed immediately before `upload_pattern_1840`, whose 64-byte raw upload loop reads 32 bytes past `marble_frame_53` into executable instructions of `upload_pattern_1840`.

## Four-bank AxROM zero-fixed-bank trampoline

Mapper 7 latches PRG bank bits (`0..2`) and one-screen CIRAM nametable select (`bit 4`, `AXROM_PAGE_BIT = $10`) on any CPU write to `$8000`–`$FFFF`. Because the new 32 KiB bank appears on the cartridge bus before the CPU fetches the next opcode, every cross-bank call and hardware interrupt executes through a synchronized tail (`BANK_TRAMPOLINE` in `src/common/bank_trampoline.s`) replicated at `$FF69`–`$FFFF` (USA, 151 bytes) or `$FF80`–`$FFFF` (Europe, 128 bytes) in all four banks.

```mermaid
flowchart TD
    subgraph CALLER["Caller bank (e.g. Bank 0)"]
        C1["Load A = lo(export_slot), Y = target_bank; jsr bank_call"]
        C2["bank_call: sta zp_bank_target_lo; push old zp_bank_shadow"]
        C3["Keep AXROM_PAGE_BIT ($10), OR Y into zp_bank_shadow"]
        C4["AXROM_WRITE_A_CLOBBER_Y switches $8000-$FFFF"]
        C1 --> C2 --> C3 --> C4
    end

    subgraph TARGET["Target bank (Bank 1, 2, or 3 at identical PC)"]
        T1["jsr bank_dispatch ($FF84 US / $FFA1 EU)"]
        T2["bank_dispatch: jmp (zp_bank_target_lo) ($80xx export table)"]
        T3["Target routine executes and returns via rts"]
        T4["pla restores old zp_bank_shadow; AXROM_WRITE_A_PRESERVE_Y"]
        T1 --> T2 --> T3 --> T4
    end

    C5["rts executes in caller bank (original bank + NT bit restored)"]
    C4 --> T1
    T4 --> C5

    subgraph IRQ["Synchronized NMI / RESET tails across all 4 banks"]
        N1["NMI vector ($FFFA) → nmi_vector_stub: test zp_nmi_mode"]
        N2["zp_nmi_mode ≥ 0: write BANK_MAIN → Bank 0 jmp nmi_main (Banks 1-3: nop; nop; nop)"]
        N3["zp_nmi_mode negative (short_nmi): write BANK_AUDIO → Bank 3 jsr audio_tick (Banks 0-2: nop; nop; nop)"]
        N4["short_nmi restores zp_bank_shadow → caller bank runs pla/tax/pla/tay/pla/rti"]
        R1["RESET vector ($FFFC) → reset_vector_stub: write BANK_MAIN → Bank 0 jmp reset_main (Banks 1-3: nop; nop; nop)"]
        N1 --> N2
        N1 --> N3 --> N4
    end
```

### Cross-bank ABI

Cross-bank callers place the 3-byte `jmp` slot low byte (`<export_*`) in `A` and the destination bank ID (`BANK_COLLISION = 1`, `BANK_COURSE = 2`, `BANK_AUDIO = 3`) in `Y`, then call `bank_call`. `reset_main` initializes `zp_bank_target_hi` (`$10`) once to `$80`. Banks 1, 2, and 3 place their export jump tables immediately after any bus-conflict prefix (`$8000` in USA, 32 total slots: 9 in Bank 1, 12 in Bank 2, 11 in Bank 3; `$8014` in Europe, 33 total slots with `export_seed_high_scores` added at Bank 1 `$802F` targeting `$FF00`).

On Europe, `AXROM_WRITE_A_PRESERVE_Y` temporarily saves the callee's return `Y` in `zp_bank_target_lo` (`$0F`) so `tay; sta bank_bus_table,y` can select the bus-conflict-safe byte at `$8000,y` without clobbering `Y`; callers therefore must not assume `zp_bank_target_lo` retains the export offset after return. Link-time `.assert` directives in `src/common/bank_trampoline.s` verify that `bank_call`, `bank_dispatch`, `nmi_vector_stub`, `reset_vector_stub`, `nmi_short_return`, and `vectors = $FFFA` resolve to identical CPU addresses across all four banks.

## Single-frame marble execution loop

During active racing (`zp_nmi_mode = NMI_MODE_SCROLL = $02`, `zp_overlay = OVERLAY_NONE = $FF`), the CPU executes one deterministic loop anchored by vertical blank (`nmi_main`) at the top of the frame and a mid-frame sprite-0 split (`wait_sprite_zero_split`) near the bottom HUD strip. Every stage crosses banks through `bank_call` while sharing zero-page state and Structure-of-Arrays (SoA) WRAM tables.

```mermaid
flowchart TD
    VBL["NMI → nmi_vector_stub → Bank 0 nmi_main (inc zp_frame_counter, OAMDMA $0200, SP=$FF)"]
    UP["VBlank drain (race_loop.s): upload_animated_planes / indirect quad CHR / stack-popped NT rectangles → restore_scroll_and_mask"]
    PAD["poll_race_input → poll_joypads (JOY1/JOY2 → zp_p1/p2_held and pressed; zp_oam_cursor = $34)"]
    ACT["update_actor_slots (Bank 0): walk 8 SoA WRAM slots 7..0 ($0388-$03FF)"]
    PHYS["STATE_PLAYER (player_motion.s): Bank 1 map_control_axes (90/45 deg) → integrate_xyz (24-bit X/Y/Z)"]
    TERR["probe_and_dispatch_contact → Bank 1 probe_course_surface (max(x,y) diagonal walk, 74 handlers) → Bank 0 dispatch_contact"]
    CAM["Odd-frame PvP collide_actor_pair + camera scroll_forward/scroll_backward"]
    PROJ["Bank 2 project_visible_actors: X-Y-$80, depth=(X+Y)/2, depth-sort → emit metasprites to ram_oam ($0200)"]
    MASK["Even frame: Bank 1 build_marble_patterns → mask_marble_by_course → patch and run $0700/$0728 WRAM kernel → ram_marble_chr ($066F/$06AF)"]
    GIM["Course gimmicks (Beginner/Intermediate/Aerial/Ultimate) + tick_race_timer (70-tick mod-8 clock)"]
    ROW["Bank 2 build_scroll_row (row OAM + odd-frame 32B ram_scroll_row) + Bank 3 build_hud_digits + orbit/score OAM"]
    AUD["Bank 3 audio_tick (poll 1 mailbox slot + 8-voice music/SFX step; EU +PAL_AUDIO_PHASE_STEP carry pass) + prepare_pattern_step ($0110)"]
    SPL["wait_sprite_zero_split ($FCA0): spin SPR0_HIT → blank PPUMASK → patch $0FF0 split tile → upload odd row+$1840 or even $1Fxx/$18xx marble CHR + $1Cxx HUD tile → select NT1 → wait_for_nmi"]

    VBL --> UP --> PAD --> ACT --> PHYS --> TERR --> CAM --> PROJ --> MASK --> GIM --> ROW --> AUD --> SPL
    SPL --> VBL
```

Key data handoffs across one frame:

- **Controller to physics (`src/bank0/boot/system_io.s`, `src/bank0/physics/player_motion.s`, `src/bank1/marble/marble_masking.s`):** `poll_joypads` samples both controller shift registers into `zp_p1_held`/`zp_p2_held` and rising-edge `zp_p1_pressed`/`zp_p2_pressed`. Inside `update_player_marble`, `apply_player_pad_axes` calls Bank 1 `map_control_axes`, which rotates the D-pad bitmask by 90° or 45° according to `zp_control_type[X]` and returns a 4-bit isometric acceleration mask (`AXIS_POS_Y`/`AXIS_POS_X`/`AXIS_NEG_Y`/`AXIS_NEG_X`) in `zp_scratch` for `accelerate_actor_axes`.
- **SoA WRAM integration and Bank 1 terrain contact (`include/ram.inc`, `src/bank1/terrain/surface_probe.s`, `src/bank0/physics/contact_dispatch.s`):** All 8 entity slots (0–1 players, 2–7 dynamic spawns) live in parallel 8-byte columns (`ram_x_frac` through `ram_vz_int` at `$0388`–`$03FF`, signs in `ram_x_subtract`/`ram_y_subtract`/`ram_z_subtract` at `$0410`–`$0427`). After `integrate_xyz` advances 24-bit fixed-point `(X, Y, Z)`, `probe_and_dispatch_contact` runs Bank 1 `probe_course_surface` in `PROBE_MODE_FULL_CONTACT` (`$FF`): it shifts X and Y right 3 bits into cell indices, looks up the diagonal row at `max(x, y)`, walks `|x - y|` cells updating 16-bit surface height `H`, dispatches one of 74 height handlers, and snaps or reflects the marble via Bank 0 `dispatch_contact`.
- **Projection and OAM assembly (`src/bank2/projection.s`):** `project_visible_actors` computes `ram_screen_x = (X - Y) - $80` (with fractional borrow), `ram_depth = (X + Y) >> 1`, and `ram_screen_y = ram_depth - (camera - $C0) + Z`, keeps actors on visible page `$80`, bubble-sorts `ram_visible_slots` back-to-front by `ram_depth`, and writes metasprites into `ram_oam` (`$0200`–`$02FF`).
- **Even-frame marble occlusion masking (`src/bank1/marble/marble_patterns.s`, `src/bank1/marble/marble_masking.s`):** On even frames (`frame & 3 == 0` for P1, `frame & 3 == 2` for P2 via `player_frame_schedule`), Bank 1 blends 1-bpp rolling stripes (`rotation_lookup`) onto `marble_plane_a`/`marble_plane_b`, scans 4 visibility columns, patches opcodes, shift-table page high bytes (`$F900`–`$FEFF`), mask-row addresses (`pattern_masks` at `$F700`), and exit `JMP` into the 93-byte (`$5D`) WRAM kernel copied to `$0700`/`$0728`, redirects `SP` via `txs` to push composited mask bytes onto `$0100`, and ANDs the marble planes into `ram_marble_chr` (`$066F`, 64 bytes) and `ram_marble_aux_chr` (`$06AF`, 32 bytes).
- **Mid-frame VRAM split and next VBlank (`src/bank0/video/raster.s`, `src/bank0/menus/title_menus.s`):** `wait_sprite_zero_split` catches the sprite-0 hit (maintained on the bottommost playfield row via `patch_split_marker_tile` at tile `$FF` / `$0FF0`), blanks rendering for a brief mid-frame VRAM window to upload either the odd-frame 32-byte scroll row + `$1840` aux pattern or the even-frame 96-byte masked marble CHR + one 16-byte `$1Cxx` HUD digit tile, switches to nametable 1 (`AXROM_PAGE_BIT`) for the static HUD strip, and spins in `wait_for_nmi`. The next NMI immediately transfers the completed `ram_oam` page via `OAMDMA` (`$4014`).

## CPU address space

| Range | Purpose | Reference |
| --- | --- | --- |
| `$0000`–`$00FF` | Zero-page engine state, bank shadow, NMI mode, player timers/scores, indirect pointers, scratch | `include/zp.inc`, [memory-map.md](memory-map.md) |
| `$0100`–`$01FF` | Hardware stack (`$01FF` downward), crush metasprite templates (`$0108`/`$0128`), RLE decompression staging (`$0110`–`$01DF`), visibility-mask stack output, and stack-popped rectangle PPU queue | `include/ram.inc`, [memory-map.md](memory-map.md) |
| `$0200`–`$02FF` | OAM shadow page transferred by `OAMDMA` (`$4014`) | [memory-map.md](memory-map.md) |
| `$0300`–`$06FF` | Structure-of-Arrays 8-slot actor tables, PPU transfer buffers, audio channel state, high-score table, marble CHR staging (`$066F`/`$06AF`) | `include/ram.inc`, [memory-map.md](memory-map.md) |
| `$0700`–`$07FF` | Self-modifying 93-byte visibility-mask kernel copied from Bank 1 (`$0700`/`$0728`), Aerial tile grid, score glyphs, and scratch | [memory-map.md](memory-map.md), [assembly.md](assembly.md) |
| `$2000`–`$4017` | Ricoh 2C02/2C07 PPU, 2A03/2A07 APU, DMA, and controller I/O registers | `include/nes.inc` |
| `$8000`–`$FFFF` | Active 32 KiB AxROM PRG-ROM bank (`BANK0`–`BANK3`) and hardware vectors (`$FFFA`–`$FFFF`) | [module-map.md](module-map.md), [cartography.md](cartography.md) |

See [module-map.md](module-map.md) for the complete 91-unit byte partition across both builds, [cartography.md](cartography.md) for runtime trace coverage and export table addresses, and [subsystems-audio-gfx-levels.md](subsystems-audio-gfx-levels.md) for PPU streaming, audio sequencer, and terrain decoder tables.

## Subsystem chapters

Each major subsystem is traced in detail across ten dedicated chapters under `docs/systems/`:

| Chapter | Scope |
| --- | --- |
| [Boot sequence and AxROM banking](systems/boot-and-axrom-banking.md) | Cold reset, Mapper 7 latch, synchronized 4-bank tail (`$FF69`/`$FF80`), bus-conflict prefix, and 32/33 cross-bank exports |
| [NMI scheduler, VBlank drain, and Sprite-0 raster splits](systems/nmi-raster-and-vblank.md) | `NMI_MODE_*` dispatch, unrolled stack-popped VBlank drain, and `wait_sprite_zero_split` (`$FCA0`) 90/91-cycle timing |
| [Isometric scrolling, course headers, and dynamic CHR streaming](systems/isometric-scroll-and-courses.md) | 12-byte `CourseHeader`, `ROW_OP_*` stream decoder, Pattern Groups 0–8, Silly upward scroll, and Ultimate camera lock |
| [Terrain heightmaps, isometric physics, and surface dispatch](systems/terrain-surface-and-physics.md) | 24-bit `(X, Y, Z)` integration, diagonal `max(x, y)` heightmap traversal, 74 surface handlers, 81 contact handlers, and Ultimate vanishing bridge |
| [Actor state machine and entity taxonomy](systems/actor-state-machine.md) | 8-slot Structure-of-Arrays WRAM tables and complete identification of all 45 `actor_handlers` (`$01`–`$2D`) |
| [Marble compositing and the `$0700` WRAM occlusion kernel](systems/marble-compositing-and-occlusion.md) | 93-byte self-modifying WRAM visibility kernel, page-aligned shift tables, and Steelie `marble_frame_53` overrun |
| [PPU asset pipelines, CHR-RAM codecs, and nametable overlays](systems/ppu-assets-and-overlays.md) | 8 KiB CHR-RAM map, `BIT`-skip 1-bpp uploader, Bank 3 RLE blocks, sparse tile streams, HUD digits, and overlays |
| [Audio sequencer, 19-opcode bytecode, and PAL tempo scaling](systems/audio-sequencer-and-sfx.md) | 8-voice music/SFX engine, 19-opcode bytecode, Silly tempo ramp, and `PAL_AUDIO_PHASE_STEP` (`#$33`) cadence |
| [Course completion, Victory particles, and High Rollers ranking](systems/results-particles-and-high-rollers.md) | Finish-pad transition, death-penalty bonus formula, `9..32` bouncing marble particles, and 9-byte `ScoreRow` bubble sort |
| [NTSC and PAL engineering: 1988 USA vs. 1990 Europe](systems/ntsc-and-pal-engineering.md) | Complete five-pillar engineering comparison of North America Submapper 1 NTSC and Europe Submapper 2 PAL |

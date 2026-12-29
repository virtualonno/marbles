# Hand-written MOS 6502 assembly architecture

Every routine in *Marble Madness* was originally written directly in MOS 6502 assembly for the Nintendo Entertainment System's Ricoh 2A03 (NTSC) / 2A07 (PAL) CPU. No high-level compiler was used for the retail ROM, and this repository reconstructs all 90 source modules directly in `ca65`-compatible 6502 assembly with full symbolic relocatability.

## Why the entire codebase is assembly

- **Hardware architecture:** The 6502 has three 8-bit registers (`A`, `X`, `Y`), a 256-byte hardware stack (`$0100`–`$01FF`), 256 bytes of fast zero-page memory (`$0000`–`$00FF`), and no hardware multiplier or fixed PRG bank on AxROM.
- **Cycle-tight PPU/NMI budgets:** VBlank transfers (`OAMDMA`, nametable rows, palette cycling, and CHR-RAM streaming) rely on unrolled stack-popped `PPUDATA` loops (`ppu_pop_11_bytes` down to `ppu_pop_1_bytes` in `src/bank0/race/race_loop.s`) and exact register preservation.
- **Intentional 6502 idioms preserved faithfully:**
  - **AxROM synchronized bank trampolines (`src/common/bank_trampoline.s`):** Every bank switches the entire `$8000`–`$FFFF` space at the exact cycle of `sta bank_bus_table[,y]`. Inactive `nop; nop; nop` slots in banks 1–3 align byte-for-byte with active `jmp nmi_main` (`nmi_bank_zero_entry`), `jmp reset_main` (`reset_bank_zero_entry`), and `jsr audio_tick` (`nmi_audio_bank_entry` in Bank 3), enforced by link-time `.assert`s on every continuation PC so execution resumes seamlessly across banks.
  - **Overlapping `BIT` entry points (`src/bank2/chr_upload.s`):** `upload_chr_mode_zero`, `upload_chr_mode_ff`, and `upload_chr_mode_one` share a single routine body by embedding `lda #$FF` (`$A9 $FF`) and `lda #$01` (`$A9 $01`) as the 2-byte operands of absolute `BIT` instructions (`CHR_SKIP_FF = $FFA9`, `CHR_SKIP_ONE = $01A9`).
  - **Self-modifying RAM kernel (`src/bank1/marble/marble_masking.s`):** Bank 1 copies a 93-byte (`$5D`) visibility-masking template into WRAM at `$0700`/`$0728` and patches opcodes, page-aligned shift-table high bytes, mask-row addresses, and exit jumps at runtime before redirecting `SP` and jumping into page seven.
  - **Shared tails and multi-entry routines:** Routines frequently branch backwards into tiny prefix helpers or fall directly into a following routine to save bytes and cycles.

## Self-modifying `$0700`/`$0728` WRAM visibility masking kernel

To occlude a rolling marble behind isometric walls without per-pixel shift loops, `init_surface_lookup` (`src/bank1/terrain/terrain_setup.s`) copies 93 bytes (`$5D`) from `mask_pair_template` (`src/bank1/marble/marble_masking.s`) into internal WRAM at `ram_pattern_kernel` (`$0700`–`$075C`), placing the 2-column (16-pixel) loop at `$0700` and the 3-column (24-pixel) loop at `$0728`. Before each masked marble build, `mask_marble_by_course` scans four course visibility columns (`visibility_columns_lo`/`hi[zp_course * 32 + col]`) into 12 vertical-band selectors (`ram_pattern_select`) and rewrites the executable WRAM instructions in place according to the horizontal sub-tile phase `zp_cursor_x = ((screen_x - half_width) & 6) >> 1`:

```mermaid
flowchart TD
    INIT["Course setup (init_surface_lookup): copy $5D (93 B) template to WRAM $0700 (2-col) and $0728 (3-col)"]
    SCAN["mask_marble_by_course: scan 4 visibility columns → 12 selectors in ram_pattern_select ($059D US / $059E EU)"]
    PHASE{"kernel_phase_order[zp_cursor_x] (0, 3, 2, 1)"}
    P0["Phase 0 (tile-aligned X): patch OP_LDA_ABS_X ($BD) + dummy OP_LDY_ABS_X ($BC), skip shift pages"]
    P13["Phase 1-3 (2/4/6 px shift): patch OP_LDY_ABS_X ($BC), OP_LDA_ABS_Y ($B9) + left-shift page ($FC-$FE), OP_ORA_ABS_Y ($19) + right-shift page ($F9-$FB)"]
    OPER["patch_pattern_operand: write pattern_masks ($F700) + selector*8 into LDY operands (bit 7 set → STATE_RESPAWN + clear 96 B)"]
    RUN["Save SP in zp_saved_stack; TXS $1F (2-col) or $2F (3-col); jmp $0700 / $0728 pushes 16 scanlines via PHA onto $0100"]
    COMP["resume_two_planes / resume_three_planes: restore SP; AND zp_pattern_ptr_a/b with ram_page_one → ram_marble_chr ($066F) + ram_marble_aux_chr ($06AF)"]

    INIT --> SCAN --> PHASE
    PHASE -->|"0"| P0 --> OPER
    PHASE -->|"1, 2, 3"| P13 --> OPER
    OPER --> RUN --> COMP
```

When the marble is shifted right by `2p` pixels inside an 8-pixel tile column (`p = zp_cursor_x` in `1..3`), each output mask byte combines `left << 2p` with `right >> (8 - 2p)`. Indexing `kernel_phase_order` (`0, 3, 2, 1`) lets a single `adc #>(shift_right_two - 256)` pick the right-shift page (`$F900` `shift_right_two`, `$FA00` `shift_right_four`, or `$FB00` `shift_right_six` in `BANK1_MASKS`) and `adc #$03` pick the matching left-shift page (`$FC00` `shift_left_six`, `$FD00` `shift_left_four`, or `$FE00` `shift_left_two`). Redirecting the hardware stack pointer `SP` to `$1F` or `$2F` lets every column emit its composited mask byte with a single 3-cycle `pha` instruction directly into `ram_page_one` (`$0100`–`$012F`).

## Overlapping `BIT`-skip entry points

In `src/bank2/chr_upload.s`, three exported 1-bpp CHR upload modes share one 8-byte prologue (`upload_chr_mode_zero`, `upload_chr_mode_ff = +3`, `upload_chr_mode_one = +6`) by encoding `lda #$FF` (`A9 FF`) and `lda #$01` (`A9 01`) inside the 2-byte little-endian operands of `BIT abs` (`2C`):

```mermaid
flowchart LR
    E0["+0 upload_chr_mode_zero: A9 00 (lda #$00)"]
    B1["+2: 2C A9 FF (bit $FFA9 skips +3..+4)"]
    E1["+3 upload_chr_mode_ff: A9 FF (lda #$FF)"]
    B2["+5: 2C A9 01 (bit $01A9 skips +6..+7)"]
    E2["+6 upload_chr_mode_one: A9 01 (lda #$01)"]
    ST["+8: 85 2D (sta zp_chr_mode → shared uploader)"]

    E0 --> B1 --> B2 --> ST
    E1 --> B2
    E2 --> ST
```

Entering at `+0` loads `A = $00` (plane 0 only / color 1) and consumes the next two 3-byte `BIT` instructions without altering `A`; entering at `+3` executes `lda #$FF` (plane 1 only / color 2 plus ASCII dictionary lookup) and skips `+6..+7` via `bit $01A9`; entering at `+6` executes `lda #$01` (both planes / color 3) and falls directly into `sta zp_chr_mode`.

## Calling conventions and memory discipline

- **Structure-of-Arrays entities:** Active actors (players and hazards) are indexed by `X` (`0..7`) across parallel WRAM arrays in `include/ram.inc` (`ram_x_frac,x` through `ram_vz_int,x`) and zero-page state in `include/zp.inc`.
- **Symbolic operands only:** Every hardware register (`include/nes.inc`), zero-page slot (`include/zp.inc`), WRAM array (`include/ram.inc`), game constant (`include/constants.inc`), branch target, pointer table entry, and cross-bank export low byte (`<export_*`) is referenced symbolically.
- **No raw machine-code blobs:** Every executable routine is written as 6502 mnemonics with **0.00% generic local labels** (`0/1,116` USA, `0/1,117` Europe), zero raw hex/MMIO operands, zero raw MMIO bitmask immediates, 100% authored routine intent comments, and **190 (USA, across 46 `.s` files) / 191 (Europe, across 47 `.s` files) machine-verified interprocedural `; In:/Out:/Clobbers:` routine contracts** (including `5` explicit `Preserves:` headers, verified with `0` mismatches against interprocedural 6502 CFG register, flag, and zero-page dataflow; WRAM and MMIO side effects are reported separately). Read-only domain tables use non-emitting `.struct` layouts (`OamEntry`, `ScoreRow`, `ChrDescriptor`, `CourseHeader`, `VoiceSlot`..`VoiceEnvelope`), single-source-of-truth symbolic enums and opcodes (`SCREEN_*`, `PPU_BLOCK_*`, `CHR_DESC_*`, `EVENT_*`, `AXIS_*`, `PATH_*`, `CONTACT_MODE_*`, `PROBE_MODE_*`, `ROW_OP_*`, `TERRAIN_*`, `AERIAL_OP_*`), decoded English overlay banners and captions via `.charmap` (`src/bank0/overlays/overlay_text.s`), declarative `ca65` macros (`include/course_macros.inc` including `rect_begin`/`rect_row`/`rect_end`, `include/chr_macros.inc`, `include/terrain_macros.inc`, `include/music_macros.inc`, `include/visibility_macros.inc` including `mask_vis`/`mask_hid`/`mask_edge`/`mask_respawn`, `include/axrom.inc`, `include/timing.inc`), algebraic `.repeat` tables, and visual binary occlusion silhouettes guarded by compile-time `.assert` checks, leaving `0` consecutive runs of 16+ pure-literal `.byte` lines and `2,777` raw hex `.byte` literals across all `101` source files (`src/` + `include/`) for compressed CHR pixel streams and compact lookup tables.
- **Verified shiftability (static and bounded paired-emulator runtime):** The linker (`link/marblemadness.cfg`) places each bank body sequentially from `$8000` with no per-module `.org` pinning, anchoring only the four synchronized AxROM tails (`$FF69` USA / `$FF80` Europe), hardware vectors (`$FFFA`), and the page-aligned `BANK1_MASKS` (`align = $100`) lookup segment (`pattern_masks`, `shift_right_two`..`shift_left_two`, and PAL `score_defaults`). Shifting each movable bank body by `+1` byte statically checks **`28,893` (USA) / `28,971` (Europe) symbolic relocation records per link** (`115,572` / `115,884` across four per-bank relinks) with `0` page-alignment warnings and `0` absolute-store bus-conflict hazards. Under paired baseline-vs-shifted cold-boot emulation — which records intermediate blanking slips and compares APU register-write address/value order separately from synthesized PCM rather than promising cycle-identical relocation — all four shifted bank bodies (`BANK0`–`BANK3`) match unshifted output planes (`framebuffer`, `OAM`, `CIRAM`, `CHR-RAM`, `palette`, `APU` writes, `PRG` bank-slot map) and synthesized PCM audio through frame `690` (boot, title, player menu, name entry, and control selection), and Bank 2 matches through frame `2,447` (USA, Practice clear into Beginner) / `2,088` (Europe, through Practice clear up to the Beginner course-index transition at frame `2,089`). During active gameplay, `+1`-byte shifts encounter real hardware timing and data-overlap sensitivities:
  - **Bank 0 (`src/bank0/video/raster.s`):** static shift analysis flags branch-timing page crossings at `$FE08` (`-1` cycle, USA) and `$FCEF`/`$FCF3` (`+1` cycle, Europe), alongside other Bank 0 branch crossings (`15` USA / `16` Europe total across all banks); retail builds also pin `wait_sprite_zero_split = $FCA0` under `-D WITH_HEADER=1`.
  - **Bank 1 (`src/bank1/marble/marble_masking.s`):** static shift analysis flags a branch-timing page crossing at `$CBF6` (`+1` cycle, Europe) in the visibility-masking loop alongside Bank 1 surface-probe branch crossings.
  - **Bank 2 (`src/bank2/scroll_decoder.s`):** paired emulation remains bit-exact through frame `2,447` (USA) / `2,088` (Europe) before diverging during scroll/blanking timing.
  - **Bank 3 (`src/bank3/ppu_blocks.s` → `src/bank3/audio_engine.s`):** retail descriptor `PPU_BLOCK_PRACTICE_OBJ` (`$05`, `ppu_block_01`, distinct from `PPU_BLOCK_COMMON_OBJ_1930` = `$19` / label `ppu_block_05`) is an RLE stream whose `235 + 286 + 29 = 550` source bytes expand into `48 × 16 = 768` bytes at PPU `$1010`–`$130F`. Its final `29` source bytes (`$A2D0` USA / `$A2D9` Europe, inside `audio_poll_request` in `src/bank3/audio_engine.s`) decode into PPU `$1260`–`$130F`, where `$00 $95` expands to 149 zeroes and `$130C` receives the relocated `JMP` low operand (`$70` USA / `$79` Europe; `$130C` is that operand byte, not the end of the `$1010`–`$130F` upload). Link-time assertions check layout spacing rather than decoded pixel identity, so displacing `BANK3` alters the tile bytes uploaded to CHR-RAM (see the full byte-by-byte walkthrough in [program-map.md](program-map.md#why-moving-the-sound-driver-changes-a-graphics-tile)).

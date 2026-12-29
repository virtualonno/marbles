# Boot sequence and AxROM banking

> **Abstract.** *Marble Madness* runs on a 128 KiB Mapper 7 (AxROM) cartridge with four switchable 32 KiB PRG-ROM banks (`$8000`–`$FFFF`) and 8 KiB CHR-RAM, leaving zero fixed ROM bank on the 6502 CPU bus. Every bank switch replaces the entire upper 32 KiB window before the next opcode fetch, forcing all four banks to carry a byte-synchronized trampoline tail at `$FF69` (USA) or `$FF80` (Europe) and requiring Europe's ANROM/AMROM revision to pin a 20-byte bus-conflict identity table at `$8000` in every bank.

## Cartridge address space and AxROM hardware latch

Mapper 7 maps one 32 KiB PRG-ROM bank across `$8000`–`$FFFF` and selects one of two 1 KiB internal CIRAM nametables (`$2000` or `$2400`) for single-screen mirroring. Writing any byte to `$8000`–`$FFFF` updates both fields simultaneously on the rising edge of the write cycle, so the very next instruction fetch reads from the newly selected PRG bank.

```bitfield
v1
word bits=8 endian=little title="AxROM ($8000-$FFFF) mapper latch register"
field name="PRG bank (0..3 in 128 KiB ROM)" bits=0..2 role=count
field name="unused" bits=3..3 role=const fill=hatch
field name="NT page (AXROM_PAGE_BIT = $10)" bits=4..4 role=flag fill=light
field name="unused" bits=5..7 role=const fill=hatch
```

```memory-map
v1
title="NES CPU 64 KiB address space and four switchable 32 KiB AxROM PRG banks"
region 0x0000..0x00FF label="Zero page ($0000-$00FF, engine state and bank shadow)" fill=light
region 0x0100..0x01FF label="Stack ($0100-$01FF, SP + RLE staging + mask output)" fill=light
region 0x0200..0x02FF label="OAM shadow ($0200-$02FF -> OAMDMA $4014)" fill=light
region 0x0300..0x06FF label="SoA actors, PPU queues, audio, scores, marble CHR" fill=light
region 0x0700..0x07FF label="WRAM $0700/$0728 self-modifying visibility kernel" fill=hatch
region 0x8000..0x8013 label="BANK0..3_HEAD ($8000: EU 20 B PAL_BUS_PREFIX / US Bank 0 8 B)" fill=hatch
region 0x8014..0xFF68 label="Active 32 KiB PRG bank body (Bank 0/1/2/3 + Bank 1..3 exports)" fill=light
region 0xFF69..0xFFFF label="Synchronized BANK_TRAMPOLINE + 6502 vectors ($FF80 EU)" fill=hatch
```

> **Invariant.** `zp_bank_shadow` (`$0C`) is the sole software record of the hardware latch. Every write to `$8000`–`$FFFF` updates `zp_bank_shadow` first (or restores the pushed copy on return) while preserving `AXROM_PAGE_BIT` (`$10`) so mid-frame nametable switching never corrupts the active bank number and cross-bank calls never flip the displayed nametable.

## Cold reset and RAM initialization

Power-on or reset enters the hardware vector at `$FFFC` (`reset_vector_stub` in `src/common/bank_trampoline.s`), which executes `sei`, clears `zp_bank_shadow` (`BANK_MAIN = 0`), writes `0` to `bank_bus_table` (`$8000`), and lands directly on `jmp reset_main` in Bank 0 (`src/bank0/boot/reset_scores.s`). Banks 1, 2, and 3 occupy those exact three bytes with `nop; nop; nop`, so resetting from any previously latched bank switches cleanly into Bank 0 before fetching `jmp reset_main`.

`reset_main` executes a deterministic cold initialization sequence before enabling NMI:

1. **Hardware quiet and two-VBlank PPU warmup:** clears decimal mode (`cld`), sets `SP = $FF`, writes `0` to `PPUCTRL` (`$2000`) and `PPUMASK` (`$2001`), and polls `PPUSTATUS` (`$2002`) bit 7 twice (`@first_vblank`, `@second_vblank`) so the 2C02/2C07 completes power-on reset.
2. **WRAM and OAM clear:** zeroes internal RAM (`$0000`–`$07FF`, excluding the stack return area in use) and moves all 64 OAM shadow sprites offscreen (`Y = $FF` in `ram_oam` at `$0200`–`$02FF`).
3. **Cross-bank indirect pointer setup:** stores `$80` into `zp_bank_target_hi` (`$10`) once for the lifetime of the program. Every subsequent `bank_call` only updates the low byte `zp_bank_target_lo` (`$0F`), saving cycles and register pressure on every cross-bank call.
4. **APU silence and high-score seed:** writes `$0F` (`APU_ENABLE_ALL_MELODY`) to `APU_STATUS` (`$4015`) and silences channel registers (`@silence_apu`), then copies the 10 default `ScoreRow` records (90 bytes, `52,500` down to `10,250`) into `ram_high_scores` (`$060C`). USA copies `initial_high_scores` directly inside Bank 0 (`src/bank0/boot/reset_scores.s`); Europe calls Bank 1's 33rd cross-bank export `export_seed_high_scores` (`$802F` -> `$FF00` in `src/bank1/eu/score_defaults.s`) to reclaim 100 bytes of Bank 0 space.
5. **NMI arm and boot menu entry:** sets `zp_nmi_mode = NMI_MODE_MAIN` (`$00`), enables NMI (`PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_1000`), and enters `enter_boot_sequence` (`src/bank0/menus/title_menus.s`) to display the Milton Bradley / Tengen licensing screen and title logo.

## Synchronized four-bank trampoline and cross-bank ABI

Because Banks 1, 2, and 3 expose 32 (USA) or 33 (Europe) callable services through page-`$80xx` jump tables (`src/bank1/exports.s`, `src/bank2/exports.s`, `src/bank3/exports.s`), Bank 0 invokes any remote routine with three instructions:

```text
lda #<export_probe_course_surface   ; 3-byte JMP slot offset inside page $80xx
ldy #BANK_COLLISION                 ; target bank index (1, 2, or 3)
jsr bank_call                       ; synchronized tail ($FF69 US / $FF80 EU)
```

```mermaid
sequenceDiagram
    participant B0 as Caller (Bank 0)
    participant TR as BANK_TRAMPOLINE ($FF69 US / $FF80 EU)
    participant BT as Target Bank (1, 2, or 3)
    B0->>TR: A = lo(export_slot), Y = target_bank, jsr bank_call
    TR->>TR: sta zp_bank_target_lo ($0F); push old zp_bank_shadow ($0C)
    TR->>TR: Merge Y into (zp_bank_shadow & AXROM_PAGE_BIT)
    TR->>BT: AXROM_WRITE_A_CLOBBER_Y switches $8000-$FFFF mid-tail
    BT->>BT: jsr bank_dispatch -> jmp (zp_bank_target_lo) ($80xx export)
    BT->>BT: Target routine executes and returns via rts to tail
    BT->>B0: pla restores old zp_bank_shadow; AXROM_WRITE_A_PRESERVE_Y switches back
    B0->>B0: rts returns to Bank 0 caller with A, X, Y, and NT bit intact
```

### Bus-conflict protection across revisions

North American AOROM cartridges (Mapper 7 Submapper 1) disable PRG-ROM output drivers during CPU writes to `$8000`–`$FFFF`, so `sta bank_bus_table` (`$8000`) always latches `A` cleanly regardless of ROM contents. European ANROM/AMROM boards (Mapper 7 Submapper 2) do not disable ROM output during writes, forcing the latch input to equal `A & ROM[addr]`.

To prevent bus contention without changing caller semantics, Europe places `PAL_BUS_PREFIX` (`.byte $00..$13`, 20 bytes covering banks `0..3` with `AXROM_PAGE_BIT` clear or set) at `$8000` in all four banks (`BANK0_HEAD`–`BANK3_HEAD`, asserted to `$8000` in `src/marblemadness.s`) and swaps mapper stores through `include/axrom.inc`:

| Macro (`include/axrom.inc`) | USA emission | USA cycles | Europe emission | Europe cycles |
| --- | --- | ---: | --- | ---: |
| `AXROM_WRITE_ZERO` | `sta bank_bus_table` | 4 | `sta bank_bus_table` (`0 & ROM == 0`) | 4 |
| `AXROM_WRITE_CONST val` | `sta bank_bus_table` | 4 | `sta bank_bus_table + val` | 4 |
| `AXROM_WRITE_A_CLOBBER_Y` | `sta bank_bus_table` | 4 | `tay; sta bank_bus_table,y` | 7 |
| `AXROM_WRITE_A_PRESERVE_Y` | `sta bank_bus_table` | 4 | `sty zp_bank_target_lo; tay; sta bank_bus_table,y; ldy zp_bank_target_lo` | 13 |

> **Remark.** `AXROM_WRITE_A_PRESERVE_Y` adds 9 cycles on every European cross-bank return and overwrites `zp_bank_target_lo` (`$0F`) with the callee's returned `Y` so `Y` survives the indexed bus-conflict write. Adding indexed stores grew the trampoline instructions by 7 bytes per bank; Europe recovered 23 bytes per bank by dropping USA's 21-byte `" PAUL.P & RACHEL.M.E "` tail signature and shortening the copyright banner from 39 to 28 bytes, relocating the synchronized tail from `$FF69` (151 bytes) to `$FF80` (128 bytes).

### Short audio NMI inside a foreign bank

When `zp_nmi_mode` (`$03`) has bit 7 set (negative, during multi-frame loading screens or PPU upload loops), `nmi_vector_stub` takes the `short_nmi` path instead of switching into Bank 0 `nmi_main`. It saves `A`, `Y`, `X`, and `zp_bank_shadow` on the stack, switches directly to `BANK_AUDIO` (`3`) where Bank 3 executes `jsr audio_tick` (aligned with `nop; nop; nop` in Banks 0–2), restores `zp_bank_shadow` back into whichever bank was interrupted, pops registers, and returns via `rti`.

## Bank export inventory

| Bank | Export base (USA / EU) | Exports (USA / EU) | Primary exported services |
| --- | --- | ---: | --- |
| Bank 1 | `$8000` / `$8014` | 9 / 10 | `init_surface_lookup`, `probe_course_surface`, `map_control_axes`, `build_marble_patterns`, `upload_pattern_1840`, `remap_checkpoint`, `place_at_checkpoint`, `probe_checkpoint_height`, `advance_marble_phase`, and EU-only `seed_high_scores` (`$802F`) |
| Bank 2 | `$8000` / `$8014` | 12 / 12 | `load_course_header`, `build_scroll_row`, `upload_screen_resource`, `upload_chr_mode_zero`/`ff`/`one`, `project_visible_actors`, `update_aerial_groups`, `clear_aerial_grid`, `draw_timed_actor_overlay`, `emit_orbit_sprites`, plus uncalled `export_unused_return` |
| Bank 3 | `$8000` / `$8014` | 11 / 11 | `audio_init`, `audio_tick`, `upload_ppu_block`, `unpack_course_patterns`, `build_hud_digits`, `convert_u8_digits`, `build_wave_patch`, `upload_animated_planes`, `clear_wave_buffer`, `seed_time_award_oam`, `upload_rare_logo` |

Proof: `src/common/bank_trampoline.s`, `bank_call`, `bank_dispatch`, `nmi_vector_stub`, `reset_vector_stub`, `short_nmi`; `include/axrom.inc`; `src/bank0/boot/reset_scores.s`, `reset_main`; `src/bank1/exports.s`; `src/bank1/eu/score_defaults.s`, `seed_high_scores`; `src/bank2/exports.s`; `src/bank3/exports.s`; `src/marblemadness.s`.

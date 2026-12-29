# Release history and regional differences

Two retail NES releases of *Marble Madness* build from the unified source tree (`VERSION_US` and `VERSION_EU`). Both cartridges are 131,088-byte NES 2.0 Mapper 7 images (16-byte header + four 32,768-byte switchable PRG-ROM banks, 8 KiB CHR-RAM); the header differs in exactly two bytes (`src/common/header.s`): byte 8 (`$10` to `$20`, Mapper 7 Submapper 1 to 2) and byte 12 (`$00` to `$01`, NTSC to PAL).

| Build | Region | Copyright string | Year | Mapper variant | CPU clock / frame rate | PRG exports |
| --- | --- | --- | --- | --- | --- | ---: |
| `USA` | North America | `(C) COPYRIGHT 1988 RARE LTD. ENGLAND.` | 1988 | Mapper 7, Submapper 1 (AOROM, no bus conflicts) | Ricoh 2A03, 1.789773 MHz / ~60.10 Hz | 32 |
| `EUROPE` | Europe | `(C) COPYRIGHT 1990 RARE LTD.` | 1990 | Mapper 7, Submapper 2 (ANROM/AMROM, bus conflicts) | Ricoh 2A07, 1.662607 MHz / ~50.01 Hz | 33 |

Across all 131,072 PRG bytes, structural alignment (`docs/usa-vs-europe.md`) identifies 122,800 identical aligned bytes, 122 localized block replacements (2,073 bytes), and 3,534 changed equal-length runs (6,199 bytes, predominantly relocated addresses and branch displacements). Moving from the 1988 NTSC AOROM board to the 1990 PAL ANROM/AMROM board required five concrete engineering changes across hardware banking, audio pacing, Bank 1 storage allocation, raster timing, and licensing UI.

## Bus-conflict protection across all four banks

North American AOROM boards (Submapper 1) disable PRG-ROM output during writes to `$8000`–`$FFFF`, so `sta bank_bus_table` (`$8000`) latches the accumulator value regardless of what byte sits at `$8000` in the outgoing bank. USA therefore emits an 8-byte `$00..$07` table only in Bank 0 (`src/bank0/boot/bank_table.s`) and starts Banks 1–3 export jump tables directly at `$8000`.

European ANROM/AMROM boards (Submapper 2) do not suppress PRG-ROM output during mapper writes: the cartridge latch receives `A & ROM[addr]`. If the outgoing bank's ROM byte at the write address has a `0` bit where `A` has a `1` bit, the wrong bank or nametable bit latches. Europe solves this by pinning a 20-byte identity table (`PAL_BUS_PREFIX`, `$00..$13`, covering banks `0..3` with `AXROM_PAGE_BIT = $10` both clear and set) at `$8000` in every bank (`BANK0_HEAD`–`BANK3_HEAD`, checked by `.assert bank_bus_table[_1..3] = $8000` in `src/marblemadness.s`) and rewriting mapper stores through four macros in `include/axrom.inc`:

| Macro (`include/axrom.inc`) | USA emission (cycles) | Europe emission (cycles) | Where used |
| --- | --- | --- | --- |
| `AXROM_WRITE_ZERO` | `sta bank_bus_table` (4) | `sta bank_bus_table` (4; `0 & ROM == 0`) | Reset, full NMI, bank-0 reset |
| `AXROM_WRITE_CONST val` | `sta bank_bus_table` (4) | `sta bank_bus_table + val` (4) | `short_nmi` (`$8003`), `AXROM_PAGE_BIT` (`$8010`) |
| `AXROM_WRITE_A_CLOBBER_Y` | `sta bank_bus_table` (4) | `tay; sta bank_bus_table,y` (7) | `bank_call` entry, `short_nmi` restore, `clear_selected_nametable` |
| `AXROM_WRITE_A_PRESERVE_Y` | `sta bank_bus_table` (4) | `sty zp_bank_target_lo; tay; sta bank_bus_table,y; ldy zp_bank_target_lo` (13) | `bank_call` return (preserves callee's returned `Y`, clobbering `$0F`) |

Two structural shifts follow directly from adding `PAL_BUS_PREFIX`:

- **Export table shift (`+$14`):** All Bank 1–3 export jump tables move from `$8000` (USA) to `$8014` (Europe). Because `zp_bank_target_hi` stays `$80` and all 33 exports fit inside page `$80xx` (guarded by link-time `.assert`s), callers simply load `<export_*` symbolically.
- **Synchronized tail relocation (`$FF69` to `$FF80`):** Adding indexed bus-conflict writes inside `BANK_TRAMPOLINE` (`src/common/bank_trampoline.s`) grew the trampoline instructions by 7 bytes per bank (6 active bytes plus 1 unreachable short-NMI restore byte in Bank 0). To preserve headroom and keep all four banks aligned on `$FFFA` hardware vectors, Europe drops the 21-byte USA developer signature (`" PAUL.P & RACHEL.M.E "`) and shortens the copyright banner from 39 bytes to 28 bytes (`"(C) COPYRIGHT 1990 RARE LTD."`), shrinking the synchronized tail from 151 bytes (`$FF69`–`$FFFF`, 4 `$FF` pad bytes) to 128 bytes (`$FF80`–`$FFFF`, 6 `$FF` pad bytes) and reclaiming 23 bytes at the top of every bank.

## PAL 50 Hz audio pacing with `PAL_AUDIO_PHASE_STEP` (`#$33`)

The Ricoh 2A07 PAL console fires NMI at ~50.01 Hz instead of NTSC's ~60.10 Hz. Running the music sequencer once per PAL NMI would slow every track to 83.2% of NTSC speed. Rather than rewriting `song_dividers` (`$01, $02, $03, ...`) or rescaling note durations across 10 songs, Europe inserts 15 bytes (`$A5A9`–`$A5B7`) at the top of `audio_tick` (`src/bank3/audio_engine.s`, `$A5A6` Europe vs `$A5AC` USA) to run a fractional phase accumulator (`PAL_AUDIO_PHASE_STEP = $33`) in the PAL-only WRAM byte `ram_pal_audio_phase` (`$0560`).

```mermaid
flowchart TD
    ENT["audio_tick called once per 50 Hz PAL NMI"]
    POLL["jsr audio_poll_request (poll 1 of 4 ZP SFX slots ONCE per frame)"]
    STEP1["jsr audio_step_slots (unconditional 1st sequencer step)"]
    ACC["ram_pal_audio_phase += PAL_AUDIO_PHASE_STEP (#$33 = +51 mod 256)"]
    CARRY{"Carry set? (sum ≥ 256)"}
    STEP2["bcs audio_step_slots (2nd sequencer step: 51 times per 256 calls)"]
    RET["rts (1 step this frame: 205 times per 256 calls)"]

    ENT --> POLL --> STEP1 --> ACC --> CARRY
    CARRY -->|"Yes (51 / 256 calls)"| STEP2
    CARRY -->|"No (205 / 256 calls)"| RET
```

### Worked arithmetic of `PAL_AUDIO_PHASE_STEP` (`#$33`)

Adding `PAL_AUDIO_PHASE_STEP` (`#$33`, `51` decimal) modulo `256` on every call of `audio_tick` satisfies `gcd(51, 256) = 1`, so `ram_pal_audio_phase` visits every residue `0..255` once across a 256-frame cycle and generates exact integer totals:

- **Extra sequencer steps per 256 PAL frames:** `51` carries (`51 / 256 = 0.19921875`).
- **Total sequencer steps per 256 PAL frames:** `256 + 51 = 307` calls to `audio_step_slots`.
- **Effective cadence at 50.00 Hz PAL:** `50 × 307 / 256 = 59.9609375` steps/s (`~59.97` steps/s at exact 50.0070 Hz 2C07 VBlank), matching NTSC's 60.0988 Hz within 0.23%.
- **Carry spacing pattern:** Starting from `ram_pal_audio_phase = 0`, five additions reach `5 × 51 = 255` (`$FF`) without carry, and the sixth wraps to `50` (`$32`) with carry set; from `50`, five more additions reach `305` (`49` with carry). Across each 256-frame cycle, 50 double-step intervals span 5 frames and 1 interval spans 6 frames (`50 × 5 + 1 × 6 = 256`).

Two architectural properties of the Europe audio driver follow directly from `src/bank3/audio_engine.s` and `src/bank3/audio_tables.s`:

1. **SFX mailbox polling stays 1× per frame.** `jsr audio_poll_request` executes before the `#$33` accumulator, so the extra carry pass branches into `audio_step_slots`, never back to `audio_poll_request`.
2. **Pitch table is unmodified.** All 81 little-endian words of `note_periods` (`src/bank3/audio_tables.s`) are byte-identical between USA and Europe. Because the PAL 2A07 CPU runs at 1.662607 MHz versus NTSC's 1.789773 MHz, equal APU timer reloads sound at `1.662607 / 1.789773 ≈ 0.92895` of NTSC frequency (~1.28 semitones flat).

Separately, Europe deletes USA's three `ram_race_music_gate` (`$05CA`) output-suppression checks inside `audio_engine.s`. On pause, USA clears `ram_race_music_gate` and writes `SFX_MUTE` (`$0C`) into all four `zp_sound_requests` slots (`src/bank0/race/race_loop.s`), whereas Europe writes `0` directly to `APU_STATUS` (`$4015`) on pause and restores `$0F` (`APU_ENABLE_ALL_MELODY`) on resume and course setup.

## The 33rd cross-bank export and Bank 1 slack reclamation

PAL raster-split delays, pause gating, and extra music ticks increased code size in Bank 0. To recover 100 bytes in `src/bank0/boot/reset_scores.s` (442 bytes in USA down to 342 bytes in Europe), Europe moves the 90-byte `initial_high_scores` table (`10 × ScoreRow`) and its 12-byte initialization loop out of Bank 0 into Bank 1's `BANK1_MASKS` slack region (`$FF00`–`$FF65` in `src/bank1/eu/score_defaults.s`, which was 105 bytes of `$FF` fill in USA) and exposes it as Bank 1's tenth export (the cartridge's 33rd cross-bank export):

- `export_seed_high_scores` (`src/bank1/exports.s`, `$802F`) jumps to `seed_high_scores` (`$FF00`), called once from `reset_main` (`src/bank0/boot/reset_scores.s`).
- Alongside `initial_high_scores`, Europe relocates `surface_repeat_counts` (14 bytes, `3..16`) and `player_frame_schedule` (4 bytes, `$00, $FF, $01, $FF`) to `$FF66`–`$FF77` in `src/bank1/eu/score_defaults.s`, and moves `course_side_limits` (6 bytes: `$4B, $80, $6A, $6F, $7B, $68`) into the 8-byte alignment gap at `$F8F8`–`$F8FD` in `src/bank1/marble/mask_lookup.s`.
- All 10 default high-score values (`52,500` down to `10,250`, 3 base-100 bytes each) stay identical, while all 10 default 6-character names change:

| Rank | Default score | USA name (`src/bank0/boot/reset_scores.s`) | Europe name (`src/bank1/eu/score_defaults.s`) |
| ---: | ---: | --- | --- |
| 1 | 52,500 | `SWEEP ` | `PAUL  ` |
| 2 | 52,250 | `JULIE ` | `TIM   ` |
| 3 | 42,000 | `TESS  ` | `CAROLE` |
| 4 | 41,750 | `BARRY ` | `CHRIS ` |
| 5 | 31,500 | `KEV   ` | `MARK  ` |
| 6 | 31,250 | `POPPI ` | `SIMON ` |
| 7 | 21,000 | `RACHEL` | `STEVEN` |
| 8 | 20,750 | `PAUL  ` | `HUW   ` |
| 9 | 10,500 | `ALI   ` | `JOE   ` |
| 10 | 10,250 | `SIMON ` | `SAM   ` |

## Raster timing, memory shifts, and regional gameplay or UI edits

No wholesale PAL physics conversion exists in the matched source: `RACE_SECOND_FRAMES = 70` (`$46`), `course_time_grants` (`60, 65, 35, 30, 20, 20`), airborne gravity (`$19`/`$0A`), slope accelerations, and drag tables are unchanged, so simulation and countdown timers advance at 50 frames/s wall time on PAL while music runs near 59.96 steps/s. The remaining verified regional changes fall into four groups:

| Subsystem | Source files | USA (NTSC) | Europe (PAL) |
| --- | --- | --- | --- |
| Zero page and WRAM layout | `include/zp.inc`, `include/ram.inc` | `ZP_REGION_SHIFT = 0` (`zp_sound_requests = $D3`); `RAM_REGION_SHIFT = 0`; overlay readback shares `ram_scroll_row` (`$0310`) | `ZP_REGION_SHIFT = -2` (`zp_sound_requests = $D1`, freeing `$FE` for `zp_pal_pause_gate`); `RAM_REGION_SHIFT = +1` (allocating `ram_pal_audio_phase` at `$0560`); dedicated 32-byte `ram_pal_ppu_row` at `$05D1` |
| Mid-frame sprite-0 split and intro raster splits | `include/timing.inc`, `src/bank0/video/raster.s`, `src/bank0/race/race_loop.s` | `wait_sprite_zero_split` (`$FCA0`) uses `SPLIT_LEAD_DELAY = $0D` (90 static cycles to first `PPUMASK` write), `SPLIT_BLANK_MASK = $16` (sprites on); `run_intro_pattern_splits` uses NTSC loop pads | `wait_sprite_zero_split` (`$FCA0`) snapshots `zp_nmi_mode` into `zp_pal_pause_gate`, uses `SPLIT_LEAD_DELAY = $0C` (91 static cycles), `SPLIT_BLANK_MASK = $01` (grayscale); `run_intro_pattern_splits` adds `lda #$3F; lda ram_page_one` / `lda #$1E; lda ram_page_one` pads and `$07`/`$01` `nop` cadence; `race_loop.s` inserts 58-byte `pal_delay_after_upload` / `count_split_delay_players` path |
| Pause, wand, and player recovery | `src/bank0/race/race_loop.s`, `src/bank1/terrain/checkpoints.s`, `src/bank1/marble/marble_patterns.s` | Pause tests `zp_p1_pressed` AND `BTN_START`; wand PRNG targets `$52`/`$4D`; `build_marble_patterns` clears marble on `STATE_RESPAWN`/`STATE_REENTRY_WAIT` | Pause requires (`zp_nmi_mode` OR `zp_pal_pause_gate`) == `NMI_MODE_SCROLL` and tests (`zp_p1_pressed` OR `zp_p2_pressed`) AND `BTN_START`; wand PRNG targets `$4D`/`$5A` and also tests `zp_player_offset`; `build_marble_patterns` also blanks on `STATE_TRANSFER_FINISH` and falls back to the active player in 2P; two respawn X cells shift by ±1 cell (`+8`/`-8` px in Beginner and Ultimate) |
| Licensing credits, font glyphs, and course CHR table | `src/bank2/screens.s`, `src/bank2/chr_upload.s`, `src/bank0/video/score_and_palette.s`, `src/bank0/overlays/overlay_frames.s` | 53 screen descriptors (`NINTENDO OF AMERICA INC.`, `RARE COIN-IT, INC.`); 36 glyph descriptors; 6-entry jump table `course_upload_handlers` | 56 screen descriptors (`LICENSED BY NINTENDO.`, `RARE / RARE COIN-IT, INC.`, 4-resource `SCREEN_BOOT_CREDIT_TAIL` = `$34`..`$37`); 37th glyph descriptor `CHR_DESC_PAL_SLASH_GLYPH` (`$B4`, `pal_glyph_set_36`, diagonal slash `/`) + factored `upload_menu_font_chr`/`upload_dash_glyph_chr`; replaces `course_upload_handlers` with 12-byte `course_chr_primary`/`course_chr_secondary` pair tables |

See [usa-vs-europe.md](usa-vs-europe.md) for the complete byte-by-byte alignment ledger and executable verification script across all four PRG banks.

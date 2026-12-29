---
schema: monograph.findings.v1
slug: regional-revisions-ntsc-pal
title: Regional revision deltas (1988 USA NTSC vs. 1990 Europe PAL)
kind: regional-delta
status: evidenced
basis: [source, runtime, build-diff]
builds: [USA, EUROPE]
order: 50
---

# Regional revision deltas (1988 USA NTSC vs. 1990 Europe PAL)

> **Abstract.** Two retail NES cartridges assemble from this unified tree: North America's 1988 NTSC AOROM release (`usa`) and Europe's 1990 PAL ANROM/AMROM revision (`europe`). Across 131,072 PRG bytes, `93.69%` (`122,800` B) align identically while localized changes implement Submapper 2 bus-conflict immunity, 50 Hz audio tempo scaling via `PAL_AUDIO_PHASE_STEP` (`#$33`), a 33rd cross-bank export for relocated high scores, two checkpoint X shifts, and updated European Nintendo licensing screens.

## Functional verdict

| Question | Verdict | Scope |
| --- | --- | --- |
| Why does Europe pin `$00..$13` at `$8000` in every bank? | European ANROM/AMROM boards (Submapper 2) suffer bus conflicts (`A & ROM[addr]`), whereas North American AOROM boards (Submapper 1) disable PRG output on writes. | `usa` vs. `europe` |
| Does Europe adjust gameplay physics or race timers for 50 Hz PAL? | No: `RACE_SECOND_FRAMES = 70`, time grants, gravity, and slope tables are identical, so gameplay runs `16.8%` slower in wall time at 50 Hz while music runs near `59.97` steps/s (`~1.28` semitones flat). | `usa` vs. `europe` |
| Did any course geometry or checkpoint positions change between USA and Europe? | Two respawn checkpoint X cells shift by `±1` cell (`±8` px): Beginner (`$56 -> $57`) and Ultimate final spiral (`$61 -> $60`). | `usa` vs. `europe` |
| What changed on the boot licensing screens? | USA displays `"LICENSED BY NINTENDO OF AMERICA INC."` and `"RARE COIN-IT, INC."`; Europe adds `CHR_DESC_PAL_SLASH_GLYPH` (`/`) and 3 screen descriptors to display `"LICENSED BY NINTENDO."` and `"RARE / RARE COIN-IT, INC."`. | `usa` vs. `europe` |

## Hardware banking, audio cadence, and memory shifts

### Submapper 2 bus conflicts shift every Bank 1–3 export by `+$14` and compact the tail from `$FF69` to `$FF80`

Pinning the 20-byte `PAL_BUS_PREFIX` (`$00..$13`) at `$8000` in `BANK0_HEAD`–`BANK3_HEAD` pushes Banks 1–3 export jump tables from `$8000` (USA) to `$8014` (Europe). Adding indexed `tay; sta bank_bus_table,y` stores inside `BANK_TRAMPOLINE` grew trampoline code by 7 bytes per bank, which Europe offset by removing USA's 21-byte developer signature (`" PAUL.P & RACHEL.M.E "`) and shortening the copyright banner from `"(C) COPYRIGHT 1988 RARE LTD. ENGLAND."` to `"(C) COPYRIGHT 1990 RARE LTD."`, reclaiming 23 bytes per bank (`$FF69` -> `$FF80`).

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/common/header.s`; `src/common/bank_trampoline.s`; `include/axrom.inc`; `src/bank0/boot/bank_table.s`; `src/marblemadness.s`.

### Europe compensates 50 Hz PAL music tempo via `+$33` (`+51 / 256`) while leaving `note_periods` untouched

`audio_tick` (`src/bank3/audio_engine.s`) inserts 15 PAL-only bytes after the first `audio_step_slots` call to accumulate `PAL_AUDIO_PHASE_STEP` (`#$33` = `51`) in `ram_pal_audio_phase` (`$0560`) and take a second `audio_step_slots` step on carry (`51` times per `256` frames, `50.007 * 307 / 256 = 59.97` steps/s). Because `audio_poll_request` runs before the accumulator, SFX polling stays 1× per frame, and because all 81 words of `note_periods` (`src/bank3/audio_tables.s`) are byte-identical across regions, the 2A07's 1.662607 MHz clock plays every note `~1.28` semitones flatter than NTSC.

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank3/audio_engine.s`, `audio_tick`; `src/bank3/audio_tables.s`, `note_periods`; `include/ram.inc`, `ram_pal_audio_phase`.

## Bank 1 relocation, checkpoint shifts, and licensing screens

### Europe adds a 33rd cross-bank export (`export_seed_high_scores`) and replaces all 10 default High Rollers names

To fund PAL raster-split and pause routines in Bank 0, Europe relocates `initial_high_scores` (90 bytes + 12-byte copy loop), `surface_repeat_counts` (14 bytes), and `player_frame_schedule` (4 bytes) into Bank 1's `$FF00`–`$FF77` slack (`src/bank1/eu/score_defaults.s`) behind new export `export_seed_high_scores` (`$802F`). All 10 default scores (`52,500` down to `10,250`) remain identical while all 10 default 6-character names change (`SWEEP, JULIE, TESS, BARRY, KEV, POPPI, RACHEL, PAUL, ALI, SIMON` in USA -> `PAUL, TIM, CAROLE, CHRIS, MARK, SIMON, STEVEN, HUW, JOE, SAM` in Europe). Two respawn checkpoint X cells in `src/bank1/terrain/checkpoints.s` also shift by `±1` cell (`±8` px): Beginner checkpoint 30 (`$56 -> $57`) and Ultimate checkpoint 58 (`$61 -> $60`).

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank0/boot/reset_scores.s`, `initial_high_scores`; `src/bank1/eu/score_defaults.s`, `seed_high_scores`; `src/bank1/exports.s`, `export_seed_high_scores`; `src/bank1/terrain/checkpoints.s`, `checkpoint_x`.

### Boot licensing credits add `CHR_DESC_PAL_SLASH_GLYPH` and three European screen descriptors

North America renders `"LICENSED BY NINTENDO OF AMERICA INC."` and `"RARE COIN-IT, INC."` across 53 screen descriptors and 36 1-bpp glyph descriptors. Europe expands `SCREEN_TABLE` to 56 descriptors (`SCREEN_BOOT_CREDIT_TAIL` `$34`–`$37`) and adds a 37th glyph descriptor (`CHR_DESC_PAL_SLASH_GLYPH` = `$B4`, `pal_glyph_set_36` for `/`) to display `"LICENSED BY NINTENDO."` and `"RARE / RARE COIN-IT, INC."`.

Basis: source, runtime, build-diff
Builds: USA; EUROPE
Proof: `src/bank2/screens.s`, `upload_screen_resource`; `src/bank2/chr_upload.s`, `pal_glyph_set_36`.
Figure: `licensing-usa`
Figure: `licensing-eu`

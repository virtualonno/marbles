# Data and asset formats

All graphics, course geometry, text layouts, palettes, and music data in *Marble Madness* are stored directly in PRG-ROM and streamed to the NES PPU (8 KiB CHR-RAM and nametables) or decoded by the 6502 CPU at runtime. There is no external CHR-ROM or filesystem.

## Cartridge container (NES 2.0)

Both retail builds share a 16-byte NES 2.0 header (`src/common/header.s`) declaring 8 × 16 KiB PRG-ROM units (128 KiB), 0 CHR-ROM units, 8 KiB CHR-RAM (`shift = 7`), and Mapper 7 (AxROM):

- **USA:** Submapper 1 (no bus conflicts, AOROM), NTSC timing (`byte 8 = $10`, `byte 12 = $00`).
- **Europe:** Submapper 2 (bus conflicts, ANROM/AMROM), PAL timing (`byte 8 = $20`, `byte 12 = $01`).

## Graphics and CHR-RAM streams

*Marble Madness* uses four distinct pattern/tile encodings rather than a single global compressor:

1. **Five-byte 1-bit glyph descriptors (Bank 2, `src/bank2/chr_upload.s`):** `word src`, `byte ppu_hi`, `byte ppu_lo`, `byte tile_count` (`ChrDescriptor`, indexed by `CHR_DESC_*` in `include/constants.inc`). Uploaded via three overlapping `BIT`-skip entry points (`upload_chr_mode_zero`, `upload_chr_mode_ff`, `upload_chr_mode_one`) selecting how the 1-bit glyph populates the two NES tile bitplanes: mode `$00` emits `(bits, 0)` (color 1), mode `$FF` emits `(0, bits)` (color 2, with zero-terminated `'@'`-based dictionary lookup into `glyph_set_00` on `CHR_DESC_PRACTICE_TITLE` = `$05`, `CHR_DESC_RACE_COMMON_GLYPHS` = `$A5`, and `CHR_DESC_BEGINNER_TITLE`..`CHR_DESC_COURSE_TITLE_END` = `$14`–`$2C`, seeking `PPUADDR` to `$14E0` after `'Y'`, `$1840` after `'K'`, and `$1800` after `'T'` when the saved selector is negative), and mode `$01` emits `(bits, bits)` (color 3).
2. **Run-length and raw pattern blocks (Bank 3, `src/bank3/ppu_blocks.s`):** Five-byte descriptors (`ChrDescriptor`, indexed by `PPU_BLOCK_*` in `include/constants.inc`) where bit 7 of the **destination high byte** (`+2`, `CHR_FLAG_RUNS`, saved across `PPUADDR` setup via `PHP`/`PLP`) selects `$00`/`$FF` run expansion into `count × 16` CHR bytes, and bit 7 clear selects raw verbatim copy (`PPU_BLOCK_LOGO_NT` = `$78` skips `PPUADDR` setup).
3. **Sparse tile patch lists (Bank 3, `src/bank3/course_unpack.s`, `src/bank3/course_patterns_front.s`, `src/bank3/course_patterns_back.s`):** Streams of run-encoded 17-byte records (`nonzero_tile_id` followed by 16 pattern bytes written to `tile_id << 4`) terminated by a `$00` tile index; `src/bank3/wave_patches.s` separately reads biased word tables to write zero-delimited runs into page one (`$0100`).
4. **Mode-8 pattern runs and overlay staging (Bank 0, `src/bank0/video/pattern_decode.s`, `src/bank0/overlays/overlay_upload.s`):** `pattern_decode.s` uses split lo/hi pointer arrays to expand `$00`/`$FF` runs into the `$0110` stack-page buffer for mode-8 `PPUDATA` (`$2007`) uploads; `overlay_upload.s` separately stages nametable/attribute overlay strips and performs scroll-row readback.

## Screen commands, courses, and terrain

- **Nametable screen builders (Bank 2, `src/bank2/screens.s`):** Parallel descriptor arrays (`SCREEN_TABLE`, indexed by `SCREEN_*` in `include/constants.inc`) encoding menu layouts, high-score tables, and HUD borders.
- **Course row and sprite streams (Bank 2, `src/bank2/practice_rows.s` through `src/bank2/ultimate_rows.s`):** Six 12-byte `CourseHeader` records (`src/bank2/course_headers.s`) referencing split lo/hi row tables (decoded via `ROW_OP_*` escape opcodes in `include/course_macros.inc` and `src/bank2/scroll_decoder.s`), interleaved attribute pointers, and zero-terminated `(tile, attr, x)` sprite triples.
- **Isometric heightmaps and surface dispatch (Bank 1, `src/bank1/terrain/surface_probe.s`, `src/bank1/terrain/practice_terrain.s` through `src/bank1/terrain/ultimate_terrain.s`):** Per-course cell geometry streams (sharing `TERRAIN_*` opcodes across `include/terrain_macros.inc`, `surface_probe.s`, and `surface_controls.s`), slope vectors, hazard masks, checkpoint coordinates, and remap tables indexed by isometric coordinates.

## Audio sequencer (Bank 3)

Bank 3 (`src/bank3/audio_engine.s`, `src/bank3/audio_tables.s`, `src/bank3/music_sequences.s`) implements a 4-channel (Pulse 1, Pulse 2, Triangle, Noise) bytecode sequencer driven during NMI (`audio_tick`) with 10 populated songs (11 four-word table rows including the null row at index 8) and 10 sound effects. Music sequences distinguish note events (bit 7 set: `$80` = rest, `$81`–`$BC` = 12-TET NTSC periods C2–B6, `$C1`–`$D0` = noise periods 0–15; `$BD`–`$C0` are zero words and `$D1`–`$FF` are out of table range) from 19 control opcodes (`$00`–`$12`, defined in `include/constants.inc`: end, jump, fx-even, yield, patch, repeat call, next/return, short/long notes, APU preset, vibrato, pitch bends, volume, fade, tremolo, modulation off, accelerate); sound effects use a 3-byte header (`sfx_header`) followed by `(volume4, period11)` frames (`sfx_frame`) terminated by `$00` (`sfx_end`).

See [subsystems-audio-gfx-levels.md](subsystems-audio-gfx-levels.md) for full byte-level tables, PPU write inventories, and decoder specifications.

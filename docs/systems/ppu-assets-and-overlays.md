# PPU asset pipelines, CHR-RAM codecs, and nametable overlays

> **Abstract.** With zero external CHR-ROM, *Marble Madness* streams every tile, menu screen, HUD score digit, title logo, and pause overlay from PRG-ROM into 8 KiB CHR-RAM (`$0000`–`$1FFF`) and internal CIRAM nametables (`$2000`/`$2400`) through four distinct Bank 2, Bank 3, and Bank 0 decoders. Understanding these four pipelines exposes both the overlapping `BIT`-skip glyph uploader in Bank 2 and the famous Practice-course RLE overrun from `ppu_block_01` into `audio_poll_request` in Bank 3.

## CHR-RAM 8 KiB partition during gameplay

During active racing, `PPUCTRL` assigns pattern table 0 (`$0000`–`$0FFF`) to isometric background terrain and pattern table 1 (`$1000`–`$1FFF`) to OAM sprites, dynamic marble masks, and HUD digits:

```memory-map
v1
title="8 KiB PPU CHR-RAM live map during active gameplay ($0000-$1FFF)"
region 0x0000..0x0FEF label="Isometric terrain BG tiles (course base + Pattern Groups 0..8)" fill=light
region 0x0FF0..0x0FFF label="Tile $FF: Sprite-0 split marker tile (patch_split_marker_tile)" fill=hatch
region 0x1000..0x17FF label="Course-specific sprite tiles (flags, Slinkies, Acid Pools, Hammers, Birds)" fill=light
region 0x1800..0x183F label="Player 1/2 auxiliary masked marble CHR ($1800 P1 / $1820 P2)" fill=hatch
region 0x1840..0x187F label="Dynamic 64 B aux actor slot (Steelie / Acid dissolution via upload_pattern_1840)" fill=hatch
region 0x1880..0x1BFF label="Common sprites (broom, poof, orbit sparkle, dizzy stars, captions)" fill=light
region 0x1C00..0x1EFF label="HUD digits and bonus text glyphs (16 B/frame via build_hud_digits)" fill=light
region 0x1F00..0x1FFF label="Masked player marbles ($1F80 P1 / $1FC0 P2, 64 B even-frame upload)" fill=hatch
```

## Four PRG-to-PPU streaming codecs

### 1. Bank 2 `BIT`-skip 1-bpp glyph uploader (`src/bank2/chr_upload.s`)

Menu fonts, intro captions, overlay letters, and the title font are stored as 1-bpp tiles (8 bytes per tile instead of 16) referenced by 5-byte `ChrDescriptor` records (`word src`, `byte ppu_hi`, `byte ppu_lo`, `byte tile_count`, indexed by `CHR_DESC_*` in `include/constants.inc`). Three exported entry points share one 8-byte prologue via overlapping `BIT abs` (`$2C`) instructions:

- `upload_chr_mode_zero` (`+0`): `A = $00` -> emits `(bits, $00)` (palette color 1).
- `upload_chr_mode_ff` (`+3`): `A = $FF` -> emits `($00, bits)` (palette color 2) and switches to `'@'`-based ASCII dictionary lookup into `glyph_set_00` for course title banners and common race glyphs, seeking `PPUADDR` to `$14E0` after `'Y'`, `$1840` after `'K'`, and `$1800` after `'T'` when the selector is negative.
- `upload_chr_mode_one` (`+6`): `A = $01` -> emits `(bits, bits)` (palette color 3).

```bytefield
v1
bytes 5 endian=little title="ChrDescriptor record (5 B, shared by Bank 2 chr_upload.s and Bank 3 ppu_blocks.s)"
field name="src_ptr" offset=0 size=2 value="PRG source pointer"
field name="ppu_hi" offset=2 size=1 value="PPUADDR hi (bit 7 = CHR_FLAG_RUNS in Bank 3)"
field name="ppu_lo" offset=3 size=1 value="PPUADDR lo"
field name="tile_count" offset=4 size=1 value="tiles x 16 B"
```

### 2. Bank 3 RLE and raw pattern blocks (`src/bank3/ppu_blocks.s`)

`upload_ppu_block` indexes 26 five-byte `ChrDescriptor` rows (`PPU_BLOCK_*`, with slot 23 unused `0, $0000, 0`). Bit 7 of `ppu_hi` (`CHR_FLAG_RUNS = $80`) selects between verbatim copy and `$00`/`$FF` run-length expansion (`expand_chr_runs`): encountering `$00` or `$FF` reads the next byte as a repeat count (`1..255`, or `256` on `0`), emitting that many copies of `$00`/`$FF`. Because `expand_chr_runs` terminates solely on emitted output byte count (`tile_count * 16`) with no input sentinel, `PPU_BLOCK_PRACTICE_OBJ` (`$05`, 48 tiles = 768 bytes) overruns `ppu_block_01` and `ppu_block_05` by 29 bytes straight into `audio_poll_request` in `src/bank3/audio_engine.s`.

### 3. Bank 3 sparse tile lists (`src/bank3/course_unpack.s`)

Initial background tile sets for each course (`course_patterns_front.s`, `course_patterns_back.s`) use sparse streams of `(tile_id, 16 pattern bytes)` written to `PPUADDR = tile_id << 4` until a `$00` tile terminator. Intermediate's dynamic wave tiles (`src/bank3/wave_patches.s`) separately stage zero-delimited strips into page one (`$0100`) before VBlank transfer.

### 4. Bank 0 overlays and HUD digits (`src/bank0/overlays/`, `src/bank3/hud_digits.s`)

Eighteen runtime overlays (`OVERLAY_PAUSE`, bonus banners, extra-time prompts, Game Over) are stored as `.charmap`-encoded text and blanking boxes in `src/bank0/overlays/overlay_text.s`, paired with 18-entry screen position, nametable starting column, and OAM clip-rectangle tables. Before drawing an overlay onto the playfield nametable, `overlay_upload.s` saves the displaced playfield tiles (`ram_scroll_row` on USA, dedicated 32-byte `ram_pal_ppu_row` on Europe) so unpausing restores the isometric course cleanly. Score digits (`zp_p1_score`, `zp_p2_score`, base-100 MSB-first) are rendered into 1-bpp-styled 2bpp sprite tiles at `$1C00`–`$1EFF` by Bank 3 `build_hud_digits`, uploading one 16-byte tile per even-frame Sprite-0 split.

## Nametable screen descriptors (`src/bank2/screens.s`)

All non-gameplay screens (licensing credits, title logo, 1P/2P selector, name entry grid, control select, course intros, Results, and High Rollers) are constructed from parallel descriptor tables (`SCREEN_TABLE`, 53 entries in USA, 56 in Europe) combining literal ASCII text streams, attribute RLE runs, and cursor rows. Europe adds three extra descriptors (`SCREEN_BOOT_CREDIT_TAIL` `$34`–`$37`) and a 37th glyph descriptor (`CHR_DESC_PAL_SLASH_GLYPH` = `$B4`) to render `"RARE / RARE COIN-IT, INC."` and `"LICENSED BY NINTENDO."` without overflowing USA's screen table.

Proof: `src/bank2/chr_upload.s`, `upload_chr_mode_zero`, `upload_chr_mode_ff`, `upload_chr_mode_one`; `src/bank2/screens.s`, `upload_screen_resource`; `src/bank3/ppu_blocks.s`, `upload_ppu_block`, `expand_chr_runs`; `src/bank3/course_unpack.s`, `unpack_course_patterns`; `src/bank3/hud_digits.s`, `build_hud_digits`; `src/bank0/overlays/overlay_upload.s`; `src/bank0/overlays/overlay_text.s`; `src/bank0/overlays/overlay_frames.s`.

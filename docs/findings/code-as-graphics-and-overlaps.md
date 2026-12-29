---
schema: monograph.findings.v1
slug: code-as-graphics-and-overlaps
title: Code-as-graphics overlaps in CHR-RAM uploads
kind: hardware-trap
status: evidenced
basis: [source, runtime, build-diff]
builds: [USA, EUROPE]
order: 10
---

# Code-as-graphics overlaps in CHR-RAM uploads

> **Abstract.** Two independent CHR-RAM upload loops in *Marble Madness* read past the end of graphics data directly into executable 6502 machine code. Moving the Bank 3 sound driver alters a live CHR-RAM byte at PPU `$130C` during Practice setup, and every active Black Marble (Steelie) on Beginner or Ultimate streams 32 executable bytes of Bank 1's own uploader into PPU `$1860`–`$187F`; static audits of every course sprite table prove both corrupted tile ranges are never displayed on screen.

## Functional verdict

| Question | Verdict | Scope |
| --- | --- | --- |
| Does moving Bank 3's audio driver change Practice CHR-RAM? | Yes: `expand_chr_runs` overruns `ppu_block_01` and `ppu_block_05` by 29 bytes into `audio_poll_request`, writing the relocated low byte of `audio_queue_sfx_ch3` (`$70` USA / `$79` Europe) into PPU `$130C`. | `usa`, `europe` |
| Is Practice sprite tile `$30` (`$1300`–`$130F`) ever visible? | No: exhaustive static audit of Practice row sprites, spawned actors, HUD, captions, and overlays confirms zero references to sprite tiles `$2C`–`$30`. | `usa`, `europe` |
| Does Bank 1 also stream executable code into CHR-RAM? | Yes: `upload_pattern_1840` always copies 64 bytes when `marble_frame_53` (Steelie) is only 32 bytes, streaming 32 instruction bytes of `upload_pattern_1840` into unused tiles `$86`–`$87`. | `usa`, `europe` |

## Bank 3 Practice upload overrun into `audio_poll_request`

### Practice `PPU_BLOCK_PRACTICE_OBJ` decodes 29 bytes of the audio driver into sprite tile `$30`

When `setup_course` (`src/bank0/race/course_setup.s`) initializes `COURSE_PRACTICE`, it invokes `upload_ppu_block` (`src/bank3/ppu_blocks.s`) with `PPU_BLOCK_PRACTICE_OBJ` (`$05`), requesting `48` tiles (`768` bytes) at PPU `$1010`–`$130F` (sprite tiles `$01`–`$30`) via the `$00`/`$FF` run-length decoder `expand_chr_runs`.

Because `expand_chr_runs` terminates solely on emitted output bytes (`768`) with no input sentinel, it consumes `550` contiguous Bank 3 bytes spanning three adjacent regions (enforced by `.assert` in `src/bank3/audio_engine.s`):

1. `ppu_block_01` (`235` encoded bytes) -> `304` bytes (`19` tiles, PPU `$1010`–`$113F`).
2. `ppu_block_05` (`286` encoded bytes, also referenced independently by `PPU_BLOCK_COMMON_OBJ_1930`) -> `288` bytes (`18` tiles, PPU `$1140`–`$125F`).
3. The first `29` executable machine-code bytes of `audio_poll_request` (`$A2D0`–`$A2EC` USA / `$A2D9`–`$A2F5` Europe) -> `176` bytes (`11` tiles, PPU `$1260`–`$130F`).

Inside `audio_poll_request`, the immediate `$00` operand of `lda #$00` (`A9 00`) followed by the `$95` opcode of `sta zp_sound_requests,x` (`95 D3` USA / `95 D1` Europe) decodes as an RLE zero-run of `149` (`$95`) bytes across PPU `$126C`–`$1300`. The final 15 machine-code bytes then stream verbatim into PPU `$1301`–`$130F` (sprite tile `$30`). Immediately afterward, `setup_course` uploads `PPU_BLOCK_PRACTICE_EXTRA` (`ppu_block_16`, 12 tiles -> `$1200`–`$12BF`), overwriting the first 12 leaked bytes at `$1260`–`$126B` and leaving tiles `$2C`–`$2F` all zero while tile `$30` (`$1300`–`$130F`) retains:

```bytefield
v1
bytes 16 endian=little title="Practice CHR-RAM sprite tile $30 ($1300-$130F) populated by audio_poll_request"
field name="RLE tail" offset=0 size=1 value="$00"
field name="zp_sound_requests" offset=1 size=1 value="$D3 US / $D1 EU"
field name="3x (dex; bmi +10)" offset=2 size=9 value="CA 30 0A x3"
field name="jmp opcode" offset=11 size=1 value="$4C"
field name="lo(audio_queue_sfx_ch3)" offset=12 size=1 value="$70 US / $79 EU"
field name="hi(audio_queue_sfx_ch3)" offset=13 size=1 value="$A3"
field name="rts; jmp" offset=14 size=2 value="60 4C"
```

Static enumeration of every Practice sprite consumer proves tile `$30` is invisible: `src/bank2/practice_rows.s` (all 84 row sprites) references only tiles `$01`–`$07`, `$09`–`$0D`, `$0F`, `$10`, `$12`, and `$13`; `src/bank2/scroll_events.s` spawns only `STATE_PRACTICE_FIXED_A/B` (`$22`–`$2B`), `STATE_FINISH_SPRITE` (`$93`–`$A4`), and `STATE_DEFERRED_ANIM` (`$A7`–`$BE`); player marbles, HUD, broom/poof/orbit, dizzy stars, captions, and overlay digits occupy `$20`–`$2A` and `$56`–`$FF` (Magic Wand is disabled on Practice). Relocating Bank 3 shifts `audio_queue_sfx_ch3`, mutating PPU `$130C` without affecting rendered pixels.

Basis: source, runtime, build-diff
Builds: USA; EUROPE
Proof: `src/bank3/ppu_blocks.s`, `upload_ppu_block`, `expand_chr_runs`, `ppu_block_01`, `ppu_block_05`; `src/bank3/audio_engine.s`, `audio_poll_request`, `audio_queue_sfx_ch3`; `src/bank0/race/course_setup.s`, `setup_course`; `src/bank2/practice_rows.s`.

## Bank 1 Steelie upload overrun into `upload_pattern_1840`

### `marble_frame_53` reads 32 executable bytes of `upload_pattern_1840` into sprite tiles `$86`–`$87`

Every odd gameplay frame (except Silly), `wait_sprite_zero_split` (`src/bank0/video/raster.s`) calls Bank 1 `upload_pattern_1840` (`src/bank1/marble/marble_patterns.s`), which unconditionally copies `64` bytes (`$40`) from `aux_frame_sources[ram_pattern_1840_index]` to PPU `$1840`–`$187F` (sprite tiles `$84`–`$87`).

Whenever a Black Marble (Steelie, `STATE_MARBLE_MOVER`) is active on Beginner or Ultimate, `draw_mover_marble` (`src/bank0/physics/player_motion.s`) selects index `$32` (entry 25 = `marble_frame_53`). Unlike the 64-byte and 96-byte shatter/acid frames at entries `0..24`, `marble_frame_53` (`01:DD15`–`$DD34` USA / `01:DD0D`–`$DD2C` Europe) is only `32` bytes (2 tiles: `$84` and `$85`) placed immediately before `upload_pattern_1840` itself (`01:DD35` USA / `01:DD2D` Europe). Bytes `32..63` of the upload loop therefore copy the first 32 executable bytes of `upload_pattern_1840` directly into sprite tiles `$86` and `$87` (`PPU $1860`–`$187F`):

- **USA (`01:DD35`–`$DD54`):** `A9 18 8D 06 20 A9 40 8D 06 20 AC C9 05 B9 34 DF 85 26 B9 35 DF 85 27 A0 00 B1 26 8D 07 20 C8 B1`
- **Europe (`01:DD2D`–`$DD4C`):** identical except `$05CA` (`ram_pattern_1840_index`) and `$DF39`/`$DF3A` (`aux_frame_sources`).

The overrun remains invisible because `drawing_68` (`$44`, Steelie's active metasprite in `src/bank2/drawings.s`) references only tiles `$84` and `$85` (flipping `$85` vertically for the lower half). When Steelie falls off (`STATE_FALLOUT_A`/`B`), `animate_pattern_1840_sequence` immediately switches `ram_pattern_1840_index` to `0..18` (`marble_frame_28..37`, full 64–96 B frames) before `drawing_105..108` display tiles `$86`–`$89`.

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank1/marble/marble_patterns.s`, `marble_frame_53`, `upload_pattern_1840`, `aux_frame_sources`; `src/bank0/physics/player_motion.s`, `draw_mover_marble`, `animate_pattern_1840_sequence`; `src/bank2/drawings.s`, `drawing_68`.

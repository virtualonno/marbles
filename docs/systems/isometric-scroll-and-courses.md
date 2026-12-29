# Isometric scrolling, course headers, and dynamic CHR streaming

> **Abstract.** All six courses in *Marble Madness* are stored as compact procedural row streams in Bank 2 governed by six 12-byte `CourseHeader` records (`src/bank2/course_headers.s`), paired with nine camera-triggered mid-course CHR/palette streaming schedules (`Pattern Groups 0..8`) in Bank 0 so an 8 KiB CHR-RAM cartridge can display distinct architectural themes, enemies, and moving floors across 700–1,000 pixels of vertical scroll.

## Course header layout

`load_course_header` (`src/bank2/scroll_decoder.s`) indexes `course_headers` (`src/bank2/course_headers.s`) by `zp_course * 12` (`0..5`: Practice, Beginner, Intermediate, Aerial, Silly, Ultimate) and unpacks the active course's row stream pointers, attribute pointers, sprite-row pointers, and camera span into zero page.

```bytefield
v1
bytes 12 endian=little title="CourseHeader record (src/bank2/course_headers.s, 6 courses x 12 B)"
field name="row_lo_ptr" offset=0 size=2 value="split row table lo"
field name="row_hi_ptr" offset=2 size=2 value="split row table hi"
field name="attr_ptr" offset=4 size=2 value="interleaved NT attrs"
field name="spr_lo_ptr" offset=6 size=2 value="row OAM lo ptrs"
field name="spr_hi_ptr" offset=8 size=2 value="row OAM hi ptrs"
field name="scroll_meta" offset=10 size=2 value="row limit + flags"
```

| Course index | Constant | Scroll direction | Start camera (`zp_camera`) | Final camera stop | Pattern Groups |
| ---: | --- | --- | --- | --- | --- |
| `0` | `COURSE_PRACTICE` | Downward (forward) | `$0000` | `$0183` | None |
| `1` | `COURSE_BEGINNER` | Downward (forward) | `$0000` | `$047F` | Group 3 (`$03A7`), Group 0 (`$041F`) |
| `2` | `COURSE_INTERMEDIATE` | Downward (forward) | `$0000` | `$040B` | Group 1 (`$0307`), Group 2 (`$037F`) |
| `3` | `COURSE_AERIAL` | Downward (forward) | `$0000` | `$03E7` | Group 4 (`$01A7`), Group 7 (`$0397`) |
| `4` | `COURSE_SILLY` | **Upward (backward)** | `$03A7` (`zp_scroll_y = $D7`) | `$0000` | Group 5 (`$02B8`), Group 6 (`$0220`) |
| `5` | `COURSE_ULTIMATE` | Downward (autoscroll >= `$02D6`) | `$0000` | `$0343` | Group 8 (`$021F`) |

## Isometric row stream decoder (`ROW_OP_*`)

Each 8-pixel-tall horizontal nametable strip (32 tiles wide) is decoded on demand by `build_scroll_row` (`src/bank2/scroll_decoder.s`) into `ram_scroll_row` (`$0310`–`$032F`) for upload during the next odd-frame Sprite-0 split. Rather than storing uncompressed 32-byte rows, `src/bank2/{practice,beginner,intermediate,aerial,silly,ultimate}_rows.s` encode runs with `ROW_OP_*` escape bytes defined in `include/course_macros.inc`:

- **Literal runs and single-tile RLE:** emits contiguous background tile IDs or repeats a single isometric shading tile across flat plateaus and vertical walls.
- **Alternating checkerboard / dither pairs:** encodes the characteristic two-tile isometric grid floor in 3 bytes instead of 32.
- **Row-anchored decorative OAM sprites:** `spr_lo_ptr` / `spr_hi_ptr` attach zero-terminated `(tile, attr, x)` triples to specific scroll rows (such as Practice's recessed chute edges and Beginner's wall highlights), emitted into `ram_oam` whenever that row lies inside the active 240-pixel viewport.

## Nine mid-course Pattern Groups (`0..8`)

Because the NES PPU holds only 256 background tiles (`$0000`–`$0FFF`) and 256 sprite tiles (`$1000`–`$1FFF`) at once, *Marble Madness* dynamically repaints CHR-RAM and palettes mid-course whenever the camera crosses specific thresholds in `scroll_forward` or `scroll_backward` (`src/bank0/race/scrolling.s`). Crossing a threshold switches `zp_nmi_mode` from `NMI_MODE_SCROLL` (`$02`) to `NMI_MODE_PATTERN` (`$08`), loads `zp_pattern_step` from `pattern_group_steps`, and streams pre-decoded `$00`/`$FF`-compressed runs (`src/bank0/video/pattern_decode.s`) through `$0110` during consecutive VBlanks.

| Group | Course | Trigger camera (dir) | Opposite stop | Steps | Source module (`src/bank0/chr_streams/`) | VRAM / CHR target & side effects |
| ---: | --- | --- | --- | ---: | --- | --- |
| `0` | Beginner | `$041F` (fwd) | `$0420` | 34 | `beg_interm_scroll_chr.s` | BG `$0010`–`$0FB0`; sets `$3F0D..$3F0F` & `$3F15..$3F17` palettes |
| `1` | Intermediate | `$0307` (fwd) | `$0308` | 24 | `beg_interm_scroll_chr.s` | BG `$0010`–`$0FB0`; sets `$3F0D..$3F0F` & `$3F15..$3F17` palettes |
| `2` | Intermediate | `$037F` (fwd) | `$0380` | 37 | `beg_interm_scroll_chr.s` | BG `$0100`–`$0DF0`; resets `zp_surface_phase` & `zp_second_wave_enabled` to start waves |
| `3` | Beginner | `$03A7` (fwd) | `$03A8` | 31 | `beginner_scroll_chr.s` | BG `$03F0`–`$0E20` (mid-Beginner architectural swap) |
| `4` | Aerial | `$01A7` (fwd) | `$01A8` | 28 | `aerial_scroll_chr.s` | BG `$0010`–`$0FE0` + inline `$3F04`/`$3F14` palettes |
| `5` | Silly | `$02B8` (bwd) | `$02B7` | 21 | `silly_scroll_chr.s` + `beginner_forces.s` tail | BG `$0330`–`$0F20` + Sprite `$1310`–`$13EF` (Marble Bird tiles `$31`–`$3E`) + `$3F14` |
| `6` | Silly | `$0220` (bwd) | `$021F` | 17 | `silly_scroll_chr.s` | BG `$0010`–`$0950` (upper Silly finish zone) |
| `7` | Aerial | `$0397` (fwd) | `$0398` | 11 | `actor_and_aerial_chr.s` | Sprite `$1190`–`$13DF` (Swinging Hammer tiles `$19`–`$3D`) + `$3F14` |
| `8` | Ultimate | `$021F` (fwd) | `$0198` | 8 | `ultimate_scroll_chr.s` | BG `$02C0`–`$0C90` (lower Ultimate architecture) + `$3F04` |

```mermaid
flowchart LR
    CAM["Camera crosses trigger in scrolling.s"] --> ARM["Set zp_nmi_mode = NMI_MODE_PATTERN ($08), load pattern_group_steps"]
    ARM --> DEC["Active frame: pattern_decode.s expands 1 run into $0110 buffer"]
    DEC --> VBL["Next VBlank: nmi_pattern_step drains $0110 into PPUDATA ($2007)"]
    VBL --> MORE{"zp_pattern_step >= 0?"}
    MORE -->|"Yes"| DEC
    MORE -->|"No"| DONE["Apply finish palette/wave hook -> restore NMI_MODE_SCROLL ($02)"]
```

## Silly upward scrolling and Ultimate camera lock

Two courses alter standard downward camera tracking in `src/bank0/actors/actor_dispatch.s` and `src/bank0/race/course_setup.s`:

- **Silly Race (`COURSE_SILLY = 4`):** `setup_course` initializes `zp_camera = $03A7` and `zp_scroll_y = $D7`. The marble races *upward* toward `$0000`, so `scroll_backward` drives progression and triggers Pattern Groups 5 and 6; `actor_dispatch.s` mirrors projected `ram_screen_y` around page `$80` to match the inverted vertical camera.
- **Ultimate Race (`COURSE_ULTIMATE = 5`):** once `zp_camera >= $02D6`, `actor_dispatch.s` (`@check_ultimate_autoscroll`) forces `scroll_forward` every frame regardless of player position until `forward_ultimate` locks `zp_camera == $0343` (109 frames). Only when `zp_camera == $0343` does `cycle_ultimate_surface` (`src/bank0/physics/terrain_response.s`) activate the 23-phase (`ULTIMATE_FLOOR_PHASES = $17`) vanishing-bridge spiral, queueing paired nametable rectangles `55..100` (`src/bank0/video/ultimate_rectangles.s`) and pausing at hold phases `$05`, `$0B`, `$10`, and `$16` until `(zp_frame_counter & $1F) == 0`.

Figure: `course-2-beginner`
Figure: `course-3-intermediate`
Figure: `course-4-aerial`
Figure: `course-5-silly`
Figure: `course-6-ultimate`

Proof: `src/bank2/course_headers.s`, `course_headers`; `src/bank2/scroll_decoder.s`, `load_course_header`, `build_scroll_row`; `src/bank0/race/scrolling.s`, `scroll_forward`, `scroll_backward`; `src/bank0/video/pattern_schedule.s`, `nmi_pattern_step`, `pattern_group_steps`; `src/bank0/video/pattern_decode.s`; `src/bank0/actors/actor_dispatch.s`, `update_actor_slots`; `src/bank0/physics/terrain_response.s`, `cycle_ultimate_surface`.

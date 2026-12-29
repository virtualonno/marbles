# NMI scheduler, VBlank transfer drain, and Sprite-0 raster splits

> **Abstract.** Every rendered race frame in *Marble Madness* splits PPU VRAM bandwidth across two hardware windows: a VBlank transfer drain dispatched from `nmi_main` (`OAMDMA`, animated tile planes, stack-popped nametable rectangles, and palette updates) and a cycle-timed mid-frame Sprite-0 split anchored at `wait_sprite_zero_split` (`$FCA0`) that briefly blanks rendering near the bottom HUD strip to upload either the next scroll row plus auxiliary actor tiles (odd frames) or 96 bytes of dynamically masked marble CHR plus one HUD digit tile (even frames).

## NMI dispatch state machine

When VBlank asserts NMI (`$FFFA`), `nmi_vector_stub` (`src/common/bank_trampoline.s`) branches on the sign of `zp_nmi_mode` (`$03`):

- **Negative `zp_nmi_mode` (`$80`–`$FF`, e.g. `NMI_MODE_AUDIO_ONLY`):** executes `short_nmi` directly in Bank 3 (`audio_tick`) and returns via `rti` without disturbing Bank 0 main-thread execution or `PPUCTRL`/`PPUMASK`.
- **Non-negative `zp_nmi_mode` (`$00`–`$7F`):** switches to `BANK_MAIN` (`0`) and jumps to `nmi_main` (`src/bank0/boot/system_io.s`), which increments `zp_frame_counter` (`$0A`), performs `OAMDMA` (`$4014 = >ram_oam`), resets the hardware stack pointer to `$FF`, and dispatches through `nmi_mode_handlers`:

| Mode constant | Value | Handler | Active screen / workload |
| --- | --- | --- | --- |
| `NMI_MODE_MAIN` | `$00` | `nmi_idle_return` | Licensing, menus, name entry (clears NMI wait flag and returns to main loop) |
| `NMI_MODE_SCROLL` | `$02` | `nmi_race_frame` | Active isometric gameplay: VBlank PPU drain + full physics/actor/HUD frame |
| `NMI_MODE_OVERLAY` | `$04` | `nmi_overlay_frame` | Pause, bonus banners, extra-time, and Game Over nametable overlays |
| `NMI_MODE_TALLY` | `$06` | `nmi_results_tally` | Post-course Results screen (+200 pts/frame tally, bouncing marble particles, palette shimmer) |
| `NMI_MODE_PATTERN` | `$08` | `nmi_pattern_step` | Active gameplay plus `$0110`-buffered Pattern Group (`0..8`) CHR/palette streaming |
| `NMI_MODE_RANKING` | `$0A` | `nmi_ranking_frame` | High Rollers table shimmer and attract-loop timeout |

## Single-frame VBlank and mid-frame split budget

During active racing (`NMI_MODE_SCROLL` / `NMI_MODE_PATTERN`), the NES PPU exposes roughly 2,273 NTSC CPU cycles (20 scanlines) or 7,459 PAL CPU cycles (70 scanlines) of VBlank before scanline 0 begins rendering. *Marble Madness* preserves strict NTSC VBlank safety by splitting uploads across VBlank and an active-frame blanking slit at scanline ~215:

```timing
v1
unit="scanlines (262 NTSC)"
lane PPU_Beam
lane Bank0_Main
lane Bank1_2_3_Calls
span PPU_Beam range=0..20 label="VBlank (20 lines NTSC / 70 PAL)"
span PPU_Beam range=20..235 label="Visible isometric playfield (NT0)"
span PPU_Beam range=235..244 label="Sprite-0 blanking slit (VRAM upload)"
span PPU_Beam range=244..262 label="Bottom HUD / split transition -> NT1"
span Bank0_Main range=0..18 label="OAMDMA + VBlank drain + scroll restore"
span Bank0_Main range=18..75 label="Joypads + 8-slot actor & marble physics"
span Bank1_2_3_Calls range=75..135 label="Bank 1 probe_course_surface + Bank 2 project_visible_actors"
span Bank1_2_3_Calls range=135..195 label="Even: Bank 1 $0700 mask kernel | Odd: Bank 2 scroll row + Bank 3 audio_tick"
span Bank0_Main range=195..235 label="Spin PPUSTATUS SPR0_HIT ($40)"
span Bank0_Main range=235..244 label="Blank PPUMASK + upload odd row/$1840 or even marble/HUD CHR"
span Bank0_Main range=244..262 label="Select NT1 + wait_for_nmi"
edge from="OAMDMA + VBlank drain + scroll restore" to="Joypads + 8-slot actor & marble physics" label="render on"
edge from="Spin PPUSTATUS SPR0_HIT ($40)" to="Blank PPUMASK + upload odd row/$1840 or even marble/HUD CHR" label="90 cyc US / 91 cyc EU"
```

### Unrolled stack-popped VBlank drain

In `src/bank0/race/race_loop.s`, `nmi_race_frame` drains pending course animations and rectangular nametable patches (`rectangle_queue.s`) before restoring `PPUSCROLL` and `PPUMASK`:

1. **Animated course planes (`upload_animated_planes`, Bank 3):** updates cycling hazard tiles (water shimmer, conveyor bands, Ultimate floor lights).
2. **Mode-8 CHR pattern step (`nmi_pattern_step`, `src/bank0/video/pattern_schedule.s`):** when `zp_nmi_mode == NMI_MODE_PATTERN`, streams the pre-decoded `$0110` buffer (prepared during the previous frame's active time by `pattern_decode.s`) directly into `PPUDATA` (`$2007`), decrementing `zp_pattern_step` until `< 0` restores `NMI_MODE_SCROLL`.
3. **Stack-popped rectangle queue (`ppu_pop_11_bytes` down to `ppu_pop_1_bytes`):** because `pla; sta PPUDATA` executes in 8 cycles per byte with zero loop-counter overhead, the rectangle queue stages tile strips near the base of `$0100`, points `SP` at the strip header, and jumps directly into the exact unrolled `pla; sta PPUDATA` tail for strip lengths `1..11`.

## Mid-frame Sprite-0 split at `$FCA0`

Every active gameplay frame reserves OAM slot 0 (`ram_oam[0..3]`) for the Sprite-0 split marker (`overlay_settings`: initial `Y = $D7`, `tile = $C0` / split marker tile `$FF` patched by `patch_split_marker_tile` at PPU `$0FF0`, `attr = OAM_PAL_1`, `X = $00`). `wait_sprite_zero_split` (`src/bank0/video/raster.s`, pinned to `$FCA0` on retail builds via `.assert` under `-D WITH_HEADER=1`) synchronizes to the raster beam in three stages:

1. **Wait for clear then hit:** spins on `bit PPUSTATUS; bvs` until the previous frame's Sprite-0 flag clears on pre-render line -1, then spins on `bit PPUSTATUS; bvc` until the PPU detects opaque pixel overlap between Sprite 0 and the background playfield tile.
2. **Exact horizontal-blank lead delay (`include/timing.inc`):** before touching `PPUMASK`, the CPU burns a calibrated delay so rendering disables cleanly inside horizontal blank without tearing the active scanline.
3. **Alternating odd/even VRAM payload:** while rendering is blanked, the game uploads the frame-parity payload directly to `PPUDATA`:
   - **Odd frames (`zp_frame_counter & 1 != 0`):** writes the 32-byte nametable scroll row (`ram_scroll_row` at `$0310`) to the scrolling seam AND calls Bank 1 `export_upload_pattern_1840` to stream 64 bytes (`$40`) of auxiliary actor CHR (Black Marble / Steelie or acid dissolution frames) to PPU `$1840`–`$187F` (except on Silly).
   - **Even frames (`zp_frame_counter & 1 == 0`):** writes 64 bytes of masked player marble CHR (`ram_marble_chr` at `$066F`) to `$1F80`/`$1FC0`, 32 bytes of auxiliary marble mask CHR (`ram_marble_aux_chr` at `$06AF`) to `$1800`/`$1820`, and one 16-byte HUD score digit tile (`$1Cxx` prepared by Bank 3 `build_hud_digits`).

### Static cycle arithmetic for NTSC vs. PAL split lead

`include/timing.inc` isolates the exact split lead delay between USA (NTSC) and Europe (PAL):

```math
v1
ntsc_lead: cycles_us = 2 + 6 + 2 + 5 * 13 - 1 + 4 + 6 + 2 + 4 = 90
pal_lead: cycles_eu = 2 + 6 + 2 + 5 * 12 - 1 + 6 + 6 + 2 + 4 + 4 = 91
```

| Parameter (`include/timing.inc`) | USA (NTSC, 2A03) | Europe (PAL, 2A07) | Effect |
| --- | --- | --- | --- |
| `SPLIT_LEAD_DELAY` | `$0D` (13 iterations) | `$0C` (12 iterations) | Delay count inside `wait_split_delay` |
| Static cycles to 1st `PPUMASK` write | `90` cycles | `91` cycles (+`sta zp_pal_pause_gate` snapshot) | Aligns blanking to horizontal blank across 3.0 vs. 3.2 PPU dots/CPU cycle |
| `SPLIT_BLANK_MASK` | `$16` (`PPUMASK_SHOW_SPR \| SHOW_BG_LEFT \| SHOW_SPR_LEFT`) | `$01` (`PPUMASK_GRAYSCALE`) | Disables background while avoiding OAM decay artifacts; Europe switches to grayscale blank |
| Post-upload delay (`race_loop.s`) | None | `pal_delay_after_upload` / `count_split_delay_players` (58 B) | Keeps PAL split return synchronized when 1P vs. 2P upload widths differ |

> **Invariant.** Retail builds assert `wait_sprite_zero_split = $FCA0` under `-D WITH_HEADER=1` so the `bvc` spin loop and delay branches never cross a 256-byte page boundary (a `+1`-cycle page-cross penalty shifts the horizontal-blank alignment by 3 NTSC / 3.2 PAL pixels).

## Intro raster split curtain

During course intro transitions (`run_intro_pattern_splits` in `src/bank0/video/raster.s`), the engine draws a multi-band raster wipe across the playfield without Mapper IRQs by chaining timed CPU spin loops (`$54/$07` lead constants in USA; `$56/$05` plus `lda #$3F; lda ram_page_one` and `lda #$1E; lda ram_page_one` dummy-read pads in Europe) between `PPUSCROLL` and `PPUCTRL` nametable-bit toggles.

Proof: `src/common/bank_trampoline.s`, `nmi_vector_stub`, `short_nmi`; `src/bank0/boot/system_io.s`, `nmi_main`; `src/bank0/race/race_loop.s`, `nmi_race_frame`, `ppu_pop_11_bytes`, `pal_delay_after_upload`; `src/bank0/video/raster.s`, `wait_sprite_zero_split`, `patch_split_marker_tile`, `run_intro_pattern_splits`; `src/bank0/video/pattern_schedule.s`, `nmi_pattern_step`; `include/timing.inc`.

# NTSC and PAL engineering: 1988 USA vs. 1990 Europe

> **Abstract.** Porting *Marble Madness* from North America's 1988 NTSC AOROM cartridge (`VERSION_US`) to Europe's 1990 PAL ANROM/AMROM board (`VERSION_EU`) required five interlocking engineering changes across hardware bus-conflict immunity, 50 Hz audio tempo compensation, Bank 0 space reclamation into a 33rd cross-bank export, PAL raster split retiming, and licensing/bug-fix edits — all reconstructed inside one unified assembly tree.

## Structural alignment summary

Comparing all 131,072 PRG-ROM bytes across both retail builds yields `122,800` identical aligned bytes (`93.69%`), `122` localized block replacements (`2,073` bytes), and `3,534` equal-length changed runs (`6,199` bytes, predominantly relocated pointer operands and branch displacements). The 16-byte NES 2.0 header (`src/common/header.s`) differs in exactly two bytes: byte 8 (`$10` Submapper 1 -> `$20` Submapper 2) and byte 12 (`$00` NTSC -> `$01` PAL).

| Axis | USA (1988, `VERSION_US`) | Europe (1990, `VERSION_EU`) |
| --- | --- | --- |
| CPU / PPU clock | Ricoh 2A03 (`1.789773` MHz, `60.0988` Hz, 3.0 dots/cyc) | Ricoh 2A07 (`1.662607` MHz, `50.0070` Hz, 3.2 dots/cyc) |
| Mapper variant | Mapper 7 Submapper 1 (AOROM, no bus conflicts) | Mapper 7 Submapper 2 (ANROM/AMROM, bus conflicts) |
| `$8000` head prefix | Bank 0 only (8 B `$00..$07`) | All 4 banks (`20` B `PAL_BUS_PREFIX` `$00..$13`) |
| Export table base / count | `$8000` / `32` exports (`9 + 12 + 11`) | `$8014` / `33` exports (`10 + 12 + 11`, adds `export_seed_high_scores`) |
| Synchronized tail (`BANK_TRAMPOLINE`) | `$FF69`–`$FFFF` (`151` B, includes `" PAUL.P & RACHEL.M.E "`) | `$FF80`–`$FFFF` (`128` B, drops signature, shortens copyright) |
| Zero page & WRAM shift | `ZP_REGION_SHIFT = 0`, `RAM_REGION_SHIFT = 0` | `ZP_REGION_SHIFT = -2` (frees `$FE` `zp_pal_pause_gate`), `RAM_REGION_SHIFT = +1` (allocates `$0560` `ram_pal_audio_phase`) |
| Overlay scroll readback buffer | Shares `ram_scroll_row` (`$0310`) | Dedicated 32 B `ram_pal_ppu_row` (`$05D1`) |
| Audio speed / pitch | Native 60.10 Hz / standard pitch | `59.97` steps/s (`PAL_AUDIO_PHASE_STEP = $33`) / `~1.28` semitones flat |
| Physics & timer cadence | `RACE_SECOND_FRAMES = 70`, 60 Hz wall time | Unchanged constants -> runs `16.8%` slower in wall time at 50 Hz |

## Five engineering pillars of the 1990 PAL revision

1. **Bus-conflict immunity (`include/axrom.inc`):** Europe pins `$00..$13` at `$8000` in every bank (`BANK0_HEAD`–`BANK3_HEAD`) and converts dynamic mapper stores into indexed `tay; sta bank_bus_table,y` (`AXROM_WRITE_A_CLOBBER_Y` / `AXROM_WRITE_A_PRESERVE_Y`). That shifts Banks 1–3 exports by `+$14` and adds 7 bytes to the trampoline, which Europe offsets by trimming 23 bytes from the tail banner (`$FF69 -> $FF80`).
2. **Fractional PAL audio pacing (`src/bank3/audio_engine.s`):** `audio_tick` runs `audio_poll_request` once and `audio_step_slots` once, then accumulates `+$33` (`+51 mod 256`) into `ram_pal_audio_phase` (`$0560`), firing a second `audio_step_slots` pass on the 51 carry frames per 256-frame cycle (`50.007 * 307 / 256 = 59.97` steps/s).
3. **Bank 1 slack reclamation (`src/bank1/eu/score_defaults.s`):** to fund PAL's extra raster-split and pause code in Bank 0, Europe moves `initial_high_scores` (90 bytes + 12-byte loop), `surface_repeat_counts` (14 bytes), and `player_frame_schedule` (4 bytes) into Bank 1's `$FF00`–`$FF77` slack, moves `course_side_limits` (6 bytes) into `$F8F8`–`$F8FD`, and adds `export_seed_high_scores` (`$802F`), while changing all 10 default high-score names (`SWEEP..SIMON` -> `PAUL..SAM`).
4. **PAL raster split and pause gating (`include/timing.inc`, `src/bank0/video/raster.s`, `src/bank0/race/race_loop.s`):** `wait_sprite_zero_split` snapshots `zp_nmi_mode` into `zp_pal_pause_gate`, adjusts `SPLIT_LEAD_DELAY` from `$0D` (90 cycles) to `$0C` (91 cycles), switches `SPLIT_BLANK_MASK` from `$16` to `$01` (grayscale), and appends `pal_delay_after_upload` / `count_split_delay_players` (58 bytes). Pause now accepts either P1 or P2 Start (`zp_p1_pressed | zp_p2_pressed`) and writes `0` directly to `APU_STATUS`.
5. **Gameplay fixes, checkpoint tweaks, and licensing UI:** Europe fixes three USA quirks (blocking Magic Wand during Aerial catapult via `zp_player_offset != 0`, keeping camera scroll alive during Magic Wand freeze, and hiding the marble during `STATE_TRANSFER_FINISH`), shifts two respawn checkpoint X cells by `±1` cell (`±8` px on Beginner `$56 -> $57` and Ultimate `$61 -> $60`), adds `CHR_DESC_PAL_SLASH_GLYPH` (`/`), updates licensing text from `"NINTENDO OF AMERICA INC."` to `"LICENSED BY NINTENDO."` and `"RARE / RARE COIN-IT, INC."`, and replaces USA's `course_upload_handlers` jump table with `course_chr_primary`/`course_chr_secondary` pairs (introducing a benign redundant double upload on Practice and Aerial).

Figure: `licensing-usa`
Figure: `licensing-eu`

Proof: `src/common/header.s`; `src/common/bank_trampoline.s`; `include/axrom.inc`; `include/timing.inc`; `include/zp.inc`; `include/ram.inc`; `src/bank0/boot/reset_scores.s`; `src/bank0/video/raster.s`; `src/bank0/race/race_loop.s`; `src/bank1/eu/score_defaults.s`; `src/bank1/terrain/checkpoints.s`; `src/bank2/screens.s`; `src/bank2/chr_upload.s`; `src/bank3/audio_engine.s`.

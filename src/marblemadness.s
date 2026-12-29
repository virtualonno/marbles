; Marble Madness, AxROM. Define exactly one release.
.include "nes.inc"
.include "zp.inc"
.include "ram.inc"
.include "constants.inc"
.include "axrom.inc"
.include "timing.inc"
.include "music_macros.inc"
.include "visibility_macros.inc"
.include "course_macros.inc"
.include "chr_macros.inc"
.include "terrain_macros.inc"

.ifdef VERSION_US
    .ifdef VERSION_EU
        .assert 0, error, "select only one region"
    .endif
.else
    .ifndef VERSION_EU
        .assert 0, error, "select VERSION_US or VERSION_EU"
    .endif
.endif

; Native layouts take the iNES header separately. For link/marblemadness.cfg
; use ca65 -D WITH_HEADER=1 and pass VERSION_EU=1 to ld65 for PAL.
.ifdef WITH_HEADER
.include "common/header.s"
.endif
.include "common/bank_trampoline.s"

.segment "BANK0"
.include "bank0/boot/bank_table.s"
.include "bank0/overlays/overlay_upload.s"
.include "bank0/boot/reset_scores.s"
.include "bank0/menus/title_menus.s"
.include "bank0/chr_streams/silly_scroll_chr.s"
.include "bank0/physics/rebounds.s"
.include "bank0/video/rectangle_queue.s"
.include "bank0/menus/name_entry.s"
.include "bank0/menus/ranking_frame.s"
.include "bank0/race/course_setup.s"
.include "bank0/overlays/overlay_text.s"
.include "bank0/race/race_loop.s"
.include "bank0/race/scrolling.s"
.include "bank0/overlays/overlay_frames.s"
.include "bank0/video/course_rectangles.s"
.include "bank0/physics/waves.s"
.include "bank0/chr_streams/aerial_scroll_chr.s"
.include "bank0/physics/motion_math.s"
.include "bank0/physics/contact_dispatch.s"
.include "bank0/actors/actor_dispatch.s"
.include "bank0/actors/path_actors.s"
.include "bank0/physics/player_motion.s"
.include "bank0/video/pattern_schedule.s"
.include "bank0/chr_streams/beg_interm_scroll_chr.s"
.include "bank0/physics/beginner_forces.s"
.include "bank0/actors/actor_contacts.s"
.include "bank0/chr_streams/beginner_scroll_chr.s"
.include "bank0/physics/terrain_response.s"
.include "bank0/video/ultimate_rectangles.s"
.include "bank0/chr_streams/ultimate_scroll_chr.s"
.include "bank0/actors/special_actors.s"
.include "bank0/chr_streams/actor_and_aerial_chr.s"
.include "bank0/video/pattern_decode.s"
.include "bank0/menus/results.s"
.include "bank0/actors/projection_helpers.s"
.include "bank0/video/score_and_palette.s"
.include "bank0/boot/system_io.s"
.include "bank0/video/raster.s"
.segment "BANK0_TAIL"
    BANK_TRAMPOLINE 0

.segment "BANK1"
.include "bank1/exports.s"
.include "bank1/terrain/surface_probe.s"
.include "bank1/terrain/practice_terrain.s"
.include "bank1/visibility/beginner_visibility.s"
.include "bank1/terrain/beginner_terrain.s"
.include "bank1/terrain/terrain_setup.s"
.include "bank1/visibility/silly_visibility.s"
.include "bank1/terrain/silly_and_masks.s"
.include "bank1/terrain/ultimate_terrain.s"
.include "bank1/terrain/surface_controls.s"
.include "bank1/visibility/intermediate_visibility.s"
.include "bank1/terrain/intermediate_terrain.s"
.include "bank1/marble/marble_masking.s"
.include "bank1/terrain/checkpoints.s"
.include "bank1/visibility/visibility_shapes.s"
.include "bank1/marble/marble_patterns.s"
.include "bank1/visibility/aerial_visibility.s"
.include "bank1/terrain/aerial_terrain.s"
.segment "BANK1_MASKS"
.include "bank1/marble/mask_lookup.s"
.include "bank1/eu/score_defaults.s"
.segment "BANK1_TAIL"
    BANK_TRAMPOLINE 1

.segment "BANK2"
.include "bank2/exports.s"
.include "bank2/course_headers.s"
.include "bank2/silly_rows.s"
.include "bank2/scroll_decoder.s"
.include "bank2/ultimate_rows.s"
.include "bank2/practice_rows.s"
.include "bank2/aerial_groups.s"
.include "bank2/beginner_sprites.s"
.include "bank2/scroll_events.s"
.include "bank2/screens.s"
.include "bank2/chr_upload.s"
.include "bank2/beginner_rows.s"
.include "bank2/actor_sequences.s"
.include "bank2/intermediate_rows.s"
.include "bank2/aerial_rows.s"
.include "bank2/projection.s"
.include "bank2/drawings.s"
.include "bank2/draw_helpers.s"
.segment "BANK2_TAIL"
    BANK_TRAMPOLINE 2

.segment "BANK3"
.include "bank3/exports.s"
.include "bank3/music_sequences.s"
.include "bank3/ppu_blocks.s"
.include "bank3/wave_patches.s"
.include "bank3/animated_patterns.s"
.include "bank3/audio_engine.s"
.include "bank3/audio_tables.s"
.include "bank3/hud_digits.s"
.include "bank3/course_patterns_front.s"
.include "bank3/course_unpack.s"
.include "bank3/course_patterns_back.s"
.segment "BANK3_TAIL"
    BANK_TRAMPOLINE 3

; Hardware ABI invariants that must hold on both retail and shifted links:
; - Synchronized AxROM bus-conflict prefix tables stay pinned at $8000.
; - Cross-bank export tables stay on page $80xx (`zp_bank_target_hi = $80`).
.assert bank_bus_table = $8000, lderror, "bank 0 bus table pinned at $8000"
.ifdef VERSION_EU
    .assert bank_bus_table_1 = $8000, lderror, "bank 1 PAL bus table pinned at $8000"
    .assert bank_bus_table_2 = $8000, lderror, "bank 2 PAL bus table pinned at $8000"
    .assert bank_bus_table_3 = $8000, lderror, "bank 3 PAL bus table pinned at $8000"
    .assert >export_seed_high_scores = $80, lderror, "bank 1 EU exports must fit page $80xx"
.endif
.assert >export_probe_course_surface = $80 && >export_map_control_axes = $80, lderror, "bank 1 exports must fit page $80xx"
.assert >export_init_course_pointers = $80 && >export_draw_projected_actor = $80, lderror, "bank 2 exports must fit page $80xx"
.assert >export_upload_ppu_block = $80 && >export_convert_u8_digits = $80, lderror, "bank 3 exports must fit page $80xx"
; Bank 1 mask silhouettes and six shift lookup pages are indexed by selector*8
; and high-byte page arithmetic (`#>pattern_masks`, `#>(shift_right_two - 256)`),
; so page alignment must hold unconditionally on both retail and shifted links.
.assert <pattern_masks = 0, lderror, "pattern_masks must stay page-aligned"
.assert <shift_right_two = 0, lderror, "shift_right_two must stay page-aligned"

; Retail-link address sanity checks (the shiftability perturbation check
; deliberately displaces each unaligned bank body by +1).
.ifdef WITH_HEADER
    .assert wait_sprite_zero_split = $FCA0, lderror, "raster timing"
    .assert pattern_masks = $F700, lderror, "mask row alignment"
    .assert shift_right_two = $F900, lderror, "shift page alignment"
.endif

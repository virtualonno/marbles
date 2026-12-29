; Bank 1: Export jumps and copyright; US repeat counts and side limits.

.ifdef VERSION_EU
.segment "BANK1_HEAD"
bank_bus_table_1:
    PAL_BUS_PREFIX
.segment "BANK1"
.endif

; Bank 1 export trampoline to probe_course_surface (full or height-only terrain probe).
export_probe_course_surface:
    jmp probe_course_surface

; Bank 1 export trampoline to build_marble_patterns (scheduled player marble CHR build).
export_build_marble_patterns:
    jmp build_marble_patterns

; Bank 1 export trampoline to init_surface_lookup (RAM kernel copy and course start setup).
export_init_surface_lookup:
    jmp init_surface_lookup

; Bank 1 export trampoline to build_name_marble (name-entry cursor marble CHR build).
export_build_name_marble:
    jmp build_name_marble

; Bank 1 export trampoline to place_at_checkpoint (position actor at saved checkpoint).
export_place_at_checkpoint:
    jmp place_at_checkpoint

; Bank 1 export trampoline to remap_checkpoint (advance checkpoint via remap table and place).
export_remap_checkpoint:
    jmp remap_checkpoint

; Bank 1 export trampoline to probe_surface_zero_z_frac (height-only probe with ram_z_frac[X]=0).
export_probe_surface_zero_z_frac:
    jmp probe_surface_zero_z_frac

; Bank 1 export trampoline to upload_pattern_1840 (upload 64 aux CHR bytes to PPU $1840).
export_upload_pattern_1840:
    jmp upload_pattern_1840

; Bank 1 export trampoline to map_control_axes (rotate D-pad input to isometric axis mask).
export_map_control_axes:
    jmp map_control_axes
.ifdef VERSION_EU
; Bank 1 (EU) export trampoline to seed_high_scores (copy default high-score table to WRAM).
export_seed_high_scores:
    jmp seed_high_scores
.endif

bank1_copyright:
    RARE_COPYRIGHT

.ifdef VERSION_US
surface_repeat_counts:
.repeat 14, i
    .byte i + 3
.endrepeat

course_side_limits:
    COURSE_SIDE_LIMITS
.endif

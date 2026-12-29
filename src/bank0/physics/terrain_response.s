; Bank 0: Ultimate animation, contact slopes, drag, Aerial tilt and Ultimate phases.

; Stages Ultimate's animated CHR pattern copy via Bank 3 every 8th frame (frame & 7 == 7).
; In: zp_bank_shadow, zp_frame_counter, zp_bank_target_hi
; Out: A, Z, N
; Clobbers: Y, C, zp_bank_shadow, zp_bank_target_lo
stage_ultimate_pattern_frame:
    lda zp_frame_counter
    and #$07
    cmp #$07
    bne ignore_surface_contact
    lda #<export_copy_animated_pattern
    ldy #BANK_AUDIO
    jmp bank_call

; No-op surface contact handler (and skip exit for stage_ultimate_pattern_frame).
ignore_surface_contact:
    rts

; Applies strong +X slope to players when zp_aerial_phase bit 6 is set, else flat drag.
select_phase_slope_or_flat:
    cpx #FIRST_SPAWN_SLOT
    bcs @use_flat_drag
    lda zp_aerial_phase
    and #$40
    beq @use_flat_drag
    jmp slope_positive_x_strong
@use_flat_drag:
    jmp apply_flat_drag

; Dispatches the secondary surface contact handler code in zp_surface_secondary.
dispatch_secondary_contact:
    lda zp_surface_secondary
    jmp dispatch_contact_code

; Applies strong ($10) diagonal slope acceleration along +Y and -X.
slope_negative_x_positive_y_strong:
    lda #$10
    jsr slope_accelerate_positive_y
    lda #$10
    jmp slope_accelerate_negative_x

; Applies weak ($08) diagonal slope acceleration along +Y and -X.
slope_negative_x_positive_y_weak:
    lda #$08
    jsr slope_accelerate_positive_y
    lda #$08
    jmp slope_accelerate_negative_x

; Applies weak ($08) diagonal slope acceleration along +Y and +X.
slope_positive_xy_weak:
    lda #$08
    jsr slope_accelerate_positive_y
    lda #$08
    jmp slope_accelerate_positive_x

; Applies strong ($10) diagonal slope acceleration along +Y and +X.
slope_positive_xy_strong:
    lda #$10
    jsr slope_accelerate_positive_y
    lda #$10
    jmp slope_accelerate_positive_x

; Brakes X by 1 and applies strong ($10) -Y slope acceleration.
slope_negative_y_strong:
    jsr brake_x_one
    lda #$10
    jmp slope_accelerate_negative_y

; Brakes X by 1 and applies weak ($08) -Y slope acceleration.
slope_negative_y_weak:
    jsr brake_x_one
    lda #$08
    jmp slope_accelerate_negative_y

; Applies strong +Y slope ($10, or $40 on Aerial ice), braking X by 1 when not on ice.
slope_positive_y_strong:
    lda zp_player_phase,x
    beq @check_aerial_y_boost
    jsr brake_x_one
@apply_standard_y_slope:
    lda #$10
    jmp slope_accelerate_positive_y
@check_aerial_y_boost:
    lda zp_course
    cmp #COURSE_AERIAL
    bne @apply_standard_y_slope
    lda #$40
    jmp slope_accelerate_positive_y

; Brakes Y by 1 and applies strong ($10) -X slope acceleration.
slope_negative_x_strong:
    jsr brake_y_one
    lda #$10
    jmp slope_accelerate_negative_x

; Brakes Y by 1 and applies weak ($08) -X slope acceleration.
slope_negative_x_weak:
    jsr brake_y_one
    lda #$08
    jmp slope_accelerate_negative_x

; Applies strong +X slope ($10, or $40 on Aerial ice), braking Y by 1 when not on ice.
slope_positive_x_strong:
    lda zp_player_phase,x
    beq @check_aerial_x_boost
    jsr brake_y_one
@apply_standard_x_slope:
    lda #$10
    jmp slope_accelerate_positive_x
@check_aerial_x_boost:
    lda zp_course
    cmp #COURSE_AERIAL
    bne @apply_standard_x_slope
    lda #$40
    jmp slope_accelerate_positive_x

; Applies 2-unit flat X/Y drag (skipped for players on Aerial tilt offset or ice).
apply_flat_drag:
    cpx #FIRST_SPAWN_SLOT
    bcs @apply_two_unit_drag
    lda ram_aerial_z_offset,x
    bne slope_response_done
@apply_two_unit_drag:
    lda #$02
    tay

; Brakes actor X by A (X-axis) and Y (Y-axis), skipping both for players on ice (zp_player_phase=0).
apply_silly_or_normal_slope_accel:
    pha
    cpx #FIRST_SPAWN_SLOT
    bcs @brake_both_axes
    lda zp_player_phase,x
    beq @skip_ice_drag
@brake_both_axes:
    tya
    jsr brake_y
    pla
    jmp brake_x
@skip_ice_drag:
    pla

; Shared return exit when skipping drag on ice or shallow slopes for non-players.
slope_response_done:
    rts

; Applies shallow +Y slope ($04, or $10 on Aerial ice) to players only, braking X by 1 off ice.
slope_positive_y_shallow:
    cpx #FIRST_SPAWN_SLOT
    bcs slope_response_done
    lda zp_player_phase,x
    beq @check_aerial_y_boost
    jsr brake_x_one
@apply_shallow_y_slope:
    lda #$04
    jmp slope_accelerate_positive_y
@check_aerial_y_boost:
    lda zp_course
    cmp #COURSE_AERIAL
    bne @apply_shallow_y_slope
    lda #$10
    jmp slope_accelerate_positive_y

; Applies shallow +X slope ($04, or $10 on Aerial ice) to players only, braking Y by 1 off ice.
slope_positive_x_shallow:
    cpx #FIRST_SPAWN_SLOT
    bcs slope_response_done
    lda zp_player_phase,x
    beq @check_aerial_x_boost
    jsr brake_y_one
@apply_shallow_x_slope:
    lda #$04
    jmp slope_accelerate_positive_x
@check_aerial_x_boost:
    lda zp_course
    cmp #COURSE_AERIAL
    bne @apply_shallow_x_slope
    lda #$10
    jmp slope_accelerate_positive_x

; Applies unbraked $08 diagonal slope acceleration along +X and +Y.
slope_positive_xy_unbraked:
    lda #$08
    jsr slope_accelerate_positive_x
    lda #$08
    jmp slope_accelerate_positive_y

; Applies -X slope gravity of magnitude A (inverted to +X on COURSE_SILLY).
; In: A, X, zp_course, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
slope_accelerate_negative_x:
    ldy zp_course
    cpy #COURSE_SILLY
    beq apply_negative_x_slope

; Accelerates actor X in -X by A (quartered to A>>2 when already moving -X).
apply_positive_x_slope:
    ldy ram_x_subtract,x
    beq @apply_neg_x_accel
    lsr a
    lsr a
@apply_neg_x_accel:
    jmp accelerate_negative_x

; Applies +X slope gravity of magnitude A (inverted to -X on COURSE_SILLY).
; In: A, X, zp_course, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
slope_accelerate_positive_x:
    ldy zp_course
    cpy #COURSE_SILLY
    beq apply_positive_x_slope

; Accelerates actor X in +X by A (quartered to A>>2 when already moving +X).
apply_negative_x_slope:
    ldy ram_x_subtract,x
    bne @apply_pos_x_accel
    lsr a
    lsr a
@apply_pos_x_accel:
    jmp accelerate_positive_x

; Applies -Y slope gravity of magnitude A (inverted to +Y on COURSE_SILLY).
; In: A, X, zp_course, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
slope_accelerate_negative_y:
    ldy zp_course
    cpy #COURSE_SILLY
    beq apply_negative_y_slope

; Accelerates actor X in -Y by A (quartered to A>>2 when already moving -Y).
apply_positive_y_slope:
    ldy ram_y_subtract,x
    beq @apply_neg_y_accel
    lsr a
    lsr a
@apply_neg_y_accel:
    jmp accelerate_negative_y

; Applies +Y slope gravity of magnitude A (inverted to -Y on COURSE_SILLY).
; In: A, X, zp_course, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
slope_accelerate_positive_y:
    ldy zp_course
    cpy #COURSE_SILLY
    beq apply_positive_y_slope

; Accelerates actor X in +Y by A (quartered to A>>2 when already moving +Y).
apply_negative_y_slope:
    ldy ram_y_subtract,x
    bne @apply_pos_y_accel
    lsr a
    lsr a
@apply_pos_y_accel:
    jmp accelerate_positive_y

; Entry loading A=1 and falling through into brake_x to apply 1-unit X drag.
; In: X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
brake_x_one:
    lda #$01

; Reduces actor X's X speed magnitude by fractional drag A, clamping to zero without reversing.
; In: A, X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
brake_x:
    sta zp_arg0
    lda ram_vx_frac,x
    sec
    sbc zp_arg0
    sta ram_vx_frac,x
    lda ram_vx_int,x
    sbc #$00
    bpl @save_braked_vx
    lda #$00
    sta ram_vx_frac,x
@save_braked_vx:
    sta ram_vx_int,x
    rts

; Entry loading A=1 and falling through into brake_y to apply 1-unit Y drag.
; In: X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
brake_y_one:
    lda #$01

; Reduces actor X's Y speed magnitude by fractional drag A, clamping to zero without reversing.
; In: A, X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
brake_y:
    sta zp_arg0
    lda ram_vy_frac,x
    sec
    sbc zp_arg0
    sta ram_vy_frac,x
    lda ram_vy_int,x
    sbc #$00
    bpl @save_braked_vy
    lda #$00
    sta ram_vy_frac,x
@save_braked_vy:
    sta ram_vy_int,x
    rts

; Snapshots actor X's 24-bit X and Y coordinates into the 6-byte zp_rollback_snapshot buffer.
; In: X
; Out: A, Z, N, zp_saved_stack, zp_rollback_x_lo, zp_rollback_x_hi, zp_rollback_y_frac, zp_rollback_y_lo, zp_rollback_y_hi
; Clobbers: none
save_actor_xy:
    lda ram_x_frac,x
    sta zp_rollback_snapshot
    lda ram_x_lo,x
    sta zp_rollback_x_lo
    lda ram_x_hi,x
    sta zp_rollback_x_hi
    lda ram_y_frac,x
    sta zp_rollback_y_frac
    lda ram_y_lo,x
    sta zp_rollback_y_lo
    lda ram_y_hi,x
    sta zp_rollback_y_hi
    rts

; Updates Aerial tilt-ramp ram_aerial_z_offset and X/-Y pull for players in ($0298..$02B7, $0248..$0277).
; In: zp_local0+4, zp_name_key, zp_player_phase, zp_player_animation
; Out: A, X, C, Z, N, V
; Clobbers: Y, zp_arg0, zp_arg0+1, zp_cursor_x, zp_cursor_y
apply_aerial_surface_tilt:
    ldx #$01
@player_tilt_pass:
    lda ram_z_lo,x
    sta zp_local0 + 4,x
    sec
    sbc ram_aerial_z_offset,x
    sta ram_z_lo,x
    lda ram_z_hi,x
    sta zp_name_key,x
    sbc #$00
    sta ram_z_hi,x
    lda #$00
    sta ram_aerial_z_offset,x
    lda ram_actor_state,x
    cmp #STATE_PLAYER
    bne @advance_tilt_player
    lda ram_x_lo,x
    sec
    sbc #$98
    sta zp_cursor_x
    lda ram_x_hi,x
    sbc #$02
    bne @advance_tilt_player
    lda zp_cursor_x
    cmp #$20
    bcs @advance_tilt_player
    lda ram_y_lo,x
    sec
    sbc #$48
    sta zp_cursor_y
    lda ram_y_hi,x
    sbc #$02
    bne @advance_tilt_player
    lda zp_cursor_y
    cmp #$30
    bcs @advance_tilt_player
    lda #$00
    sta zp_arg0 + 1
    ldy zp_cursor_x
    lda tilt_height,y
    sta zp_arg0
    ldy zp_cursor_y
    beq @apply_tilt_offset
    clc
@accum_tilt_height:
    adc zp_arg0
    bcc @no_tilt_carry
    inc zp_arg0 + 1
    clc
@no_tilt_carry:
    dey
    bne @accum_tilt_height
@apply_tilt_offset:
    lda zp_arg0 + 1
    sta ram_aerial_z_offset,x
    lda zp_local0 + 4,x
    sta ram_z_lo,x
    lda zp_name_key,x
    sta ram_z_hi,x
    lda #$03
    jsr accelerate_negative_y
    ldy zp_cursor_x
    lda tilt_impulse,y
    bpl @push_tilt_pos_x
    and #$7F
    jsr accelerate_negative_x
    jmp @advance_tilt_player
@push_tilt_pos_x:
    jsr accelerate_positive_x
@advance_tilt_player:
    dex
    bmi @tilt_pass_done
    jmp @player_tilt_pass
@tilt_pass_done:
    rts

tilt_height:  .byte $55, $55, $5A, $5A, $60, $60, $65, $65, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A
    .byte $6A, $6A, $6A, $6A, $6A, $6A, $6A, $6A, $65, $65, $60, $60, $5A, $5A, $55, $55

tilt_impulse:  .byte $02, $02, $02, $02, $02, $02, $02, $02, $01, $01, $01, $01, $01, $01, $00, $00
    .byte $00, $00, $01, $01, $01, $01, $01, $01, $02, $02, $02, $02, $02, $02, $02, $02
; Extra RTS after signed profile
    rts

; Advances Ultimate's moving-floor phase at camera $0343, updating mask phase and queuing 1-2 rectangles.
cycle_ultimate_surface:
    lda zp_camera_lo
    cmp #$43
    bne @ultimate_cycle_done
    lda zp_camera_hi
    cmp #$03
    bne @ultimate_cycle_done
    ldy #$00
    lda zp_surface_phase
    cmp #$05
    beq @hold_mask_phase
    iny
    cmp #$0B
    beq @hold_mask_phase
    iny
    cmp #$10
    beq @hold_mask_phase
    iny
    cmp #$16
    bne @advance_surface_phase
@hold_mask_phase:
    sty ram_ultimate_mask_phase
    lda zp_frame_counter
    and #$1F
    bne @wrap_surface_phase
@advance_surface_phase:
    inc zp_surface_phase
@wrap_surface_phase:
    lda zp_surface_phase
    cmp #ULTIMATE_FLOOR_PHASES
    bcc @queue_surface_rects
    lda #$00
    sta zp_surface_phase
@queue_surface_rects:
    asl a
    clc
    adc #ULTIMATE_RECT_BASE
    pha
    tay
    jsr queue_clipped_rectangle
    pla
    clc
    adc #$01
    tay
    lda ultimate_second_rectangle - ULTIMATE_RECT_BASE,y
    bne @ultimate_cycle_done
    jmp queue_clipped_rectangle
@ultimate_cycle_done:
    rts

ultimate_second_rectangle:  .byte $00, $00, $00, $00, $00, $01, $00, $00, $00, $01, $00, $01, $00, $01, $00, $01
    .byte $00, $01, $00, $01, $00, $01, $00, $01, $00, $01, $00, $00, $00, $01, $00, $00
    .byte $00, $00, $00, $01, $00, $01, $00, $01, $00, $00, $00, $00, $00, $01

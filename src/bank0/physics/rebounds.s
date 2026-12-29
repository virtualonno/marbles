; Bank 0: Cell-edge reflection, position rollback, target quadrants, scroll participation.

; Requests SFX_AXIS_FLIP and falls through into reflect_at_cell_edge.
; In: zp_actor_index, zp_saved_stack, zp_rollback_x_lo, zp_rollback_x_hi, zp_rollback_y_frac, zp_rollback_y_lo, zp_rollback_y_hi
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_arg0+1, zp_sound_requests+1
; Clobbers: none
sound_and_reflect_at_cell_edge:
    lda #SFX_AXIS_FLIP
    sta zp_sound_requests + 1

; Reflects actor X's velocity across crossed 8x8 rollback-cell edges (3x3 sector) and restores X/Y.
; In: zp_actor_index, zp_saved_stack, zp_rollback_x_lo, zp_rollback_x_hi, zp_rollback_y_frac, zp_rollback_y_lo, zp_rollback_y_hi
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_arg0+1
; Clobbers: none
reflect_at_cell_edge:
    ldx zp_actor_index
    lda zp_rollback_x_lo
    and #$F8
    sta zp_arg0
    lda ram_x_frac,x
    sec
    sbc #$00
    lda ram_x_lo,x
    sbc zp_arg0
    tay
    lda ram_x_hi,x
    sbc zp_rollback_x_hi
    bmi @x_left_of_cell
    cpy #$08
    bcc @x_inside_cell
    lda #$02
    bne @save_x_sector
@x_inside_cell:
    lda #$01
    bne @save_x_sector
@x_left_of_cell:
    lda #$00
@save_x_sector:
    sta zp_arg0
    lda zp_rollback_y_lo
    and #$F8
    sta zp_arg0 + 1
    lda ram_y_frac,x
    sec
    sbc #$00
    lda ram_y_lo,x
    sbc zp_arg0 + 1
    tay
    lda ram_y_hi,x
    sbc zp_rollback_y_hi
    bmi @y_above_cell
    cpy #$08
    bcc @y_inside_cell
    lda #$06
    bne @lookup_reflection
@y_inside_cell:
    lda #$03
    bne @lookup_reflection
@y_above_cell:
    lda #$00
@lookup_reflection:
    clc
    adc zp_arg0
    tay
    lda reflection_axes,y
    beq flip_y_velocity_sign
    bpl @flip_x_velocity
    cmp #$FE
.ifdef VERSION_EU
    beq @flip_both_axes
.else
    beq flip_xy_velocity_signs
.endif
    lda ram_vx_frac,x
    sec
    sbc ram_vy_frac,x
    lda ram_vx_int,x
    sbc ram_vy_int,x
    bcs flip_y_velocity_sign
@flip_x_velocity:
    lda ram_x_subtract,x
    eor #$01
    sta ram_x_subtract,x
    jmp restore_actor_xy
.ifdef VERSION_EU
@flip_both_axes:
    lda ram_x_subtract,x
    eor #$01
    sta ram_x_subtract,x
.endif
; Flips actor X's Y velocity sign (ram_y_subtract) and falls through to restore_actor_xy.
flip_y_velocity_sign:
    lda ram_y_subtract,x
    eor #$01
    sta ram_y_subtract,x

; Restores actor X's 24-bit X and Y coordinates from the 6-byte zp_rollback_snapshot buffer.
; In: X, zp_saved_stack, zp_rollback_x_lo, zp_rollback_x_hi, zp_rollback_y_frac, zp_rollback_y_lo, zp_rollback_y_hi
; Out: A, Z, N
; Clobbers: none
restore_actor_xy:
    lda zp_rollback_snapshot
    sta ram_x_frac,x
    lda zp_rollback_x_lo
    sta ram_x_lo,x
    lda zp_rollback_x_hi
    sta ram_x_hi,x
    lda zp_rollback_y_frac
    sta ram_y_frac,x
    lda zp_rollback_y_lo
    sta ram_y_lo,x
    lda zp_rollback_y_hi
    sta ram_y_hi,x
    rts
.ifdef VERSION_US
; Flips both X and Y velocity signs for actor X and restores rollback X/Y.
flip_xy_velocity_signs:
    lda ram_x_subtract,x
    eor #$01
    sta ram_x_subtract,x
    jmp flip_y_velocity_sign
.endif
reflection_axes:  .byte $FF, $00, $FF, $01, $FE, $01, $FF, $00, $FF

; Rolls back X/Y, swaps and halves X/Y speeds, and flips the faster axis's velocity sign.
; In: X, zp_saved_stack, zp_rollback_x_lo, zp_rollback_x_hi, zp_rollback_y_frac, zp_rollback_y_lo, zp_rollback_y_hi
; Out: A, C, Z, N, V
; Clobbers: none
swap_and_halve_rebound_speeds:
    jsr restore_actor_xy
    lda ram_vx_frac,x
    sec
    sbc ram_vy_frac,x
    lda ram_vx_int,x
    sbc ram_vy_int,x
    php
    lda ram_vx_int,x
    lsr a
    pha
    lda ram_vx_frac,x
    ror a
    pha
    lda ram_vy_int,x
    lsr a
    sta ram_vx_int,x
    lda ram_vy_frac,x
    ror a
    sta ram_vx_frac,x
    pla
    sta ram_vy_frac,x
    pla
    sta ram_vy_int,x
    plp
    bmi @flip_y_sign
    lda ram_x_subtract,x
    eor #$01
    sta ram_x_subtract,x
    rts
@flip_y_sign:
    lda ram_y_subtract,x
    eor #$01
    sta ram_y_subtract,x
    rts

; Queues SFX_IMPACT_1 and SFX_IMPACT_2 into zp_sound_requests[0..1] and restores X.
; In: zp_actor_index
; Out: A, X, Z, N, zp_sound_requests, zp_sound_requests+1
; Clobbers: none
queue_impact_pair:
    lda #SFX_IMPACT_1
    sta zp_sound_requests
    lda #SFX_IMPACT_2
    sta zp_sound_requests + 1
    ldx zp_actor_index
    rts

; Returns 4-bit steering mask from actor X toward target_x/y[Y] (Y-only if ram_contact_handler == 2).
; In: X, Y
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
direction_to_course_target:
    lda ram_x_lo,x
    sec
    sbc target_x_lo,y
    lda ram_x_hi,x
    sbc target_x_hi,y
    bmi @target_east
    lda #AXIS_NEG_X
    bne @save_x_dir
@target_east:
    lda #AXIS_POS_X
@save_x_dir:
    sta zp_arg0
    lda ram_y_lo,x
    sec
    sbc target_y_lo,y
    lda ram_y_hi,x
    sbc target_y_hi,y
    bmi @target_south
    lda ram_contact_handler,x
    cmp #$02
    bne @combine_north
    lda #AXIS_NEG_Y
    rts
@combine_north:
    lda #AXIS_NEG_Y
    bne @combine_axes
@target_south:
    lda ram_contact_handler,x
    cmp #$02
    bne @combine_south
    lda #AXIS_POS_Y
    rts
@combine_south:
    lda #AXIS_POS_Y
@combine_axes:
    ora zp_arg0
    rts

target_x_lo:  .byte $DC, $08, $5C, $60

target_x_hi:  .byte $00, $02, $01, $02

target_y_lo:  .byte $94, $A8, $B8, $50

target_y_hi:  .byte $00, $01, $01, $02

; Sets Y=1 if player X is in-game, racing, grounded, and in a camera-tracked state; else Y=0.
; In: X, zp_player_grounded, zp_racing, zp_in_game
; Out: A, Y, Z, N
; Clobbers: C
test_scroll_participant:
    ldy #$01
    lda zp_in_game,x
    beq @not_participant
    lda zp_racing,x
    beq @not_participant
    lda zp_player_grounded,x
    beq @not_participant
    lda ram_actor_state,x
    cmp #STATE_PLAYER
    beq @participant_ready
    cmp #STATE_REENTRY_WAIT
    beq @participant_ready
    cmp #STATE_TRANSFER_START
    beq @participant_ready
    cmp #STATE_TRANSFER_FINISH
    beq @participant_ready
    cmp #STATE_REENTRY_SELECT
    beq @participant_ready
@not_participant:
    dey
@participant_ready:
    rts

; Steps player X along the Aerial phase-indexed launch track, releasing into airborne flight at stage 2.
update_player_on_ice_or_air:
    lda zp_aerial_phase
    lsr a
    lsr a
    lsr a
    tay
    lda aerial_reset_x,y
    sta ram_x_lo,x
    lda #$00
    sta ram_x_frac,x
    sta ram_y_frac,x
    sta ram_vy_frac,x
    sta ram_vy_int,x
    sta zp_player_grounded,x
    lda #$BF
    sta ram_y_lo,x
    lda #$80
    sta ram_z_hi,x
    sta ram_vx_frac,x
    sta ram_vz_frac,x
    lda aerial_reset_z,y
    sta ram_z_lo,x
    lda #$01
    sta ram_y_hi,x
    sta ram_x_hi,x
    sta ram_x_subtract,x
    sta ram_z_subtract,x
    sta ram_vx_int,x
    lda #$03
    sta ram_vz_int,x
    cpy #$02
    bne @draw_marble
    sta zp_player_offset,x
    lda #$03
    sta zp_player_contact,x
    lda #$0B
    sta zp_checkpoint,x
@draw_marble:
    jmp draw_player_marble

aerial_reset_x:  .byte $E8, $DF, $D4

aerial_reset_z:  .byte $6C, $60, $52

; Bank 0: Hazard/press helpers, Aerial groups, Silly movers, checkpoint selection, draw queue.

; Drives periodic 56-frame contact hazard cycle, testing origin (and Y-8 at peak) to stun players.
animate_contact_hazard:
    lda #$01
    sta ram_draw_param,x
    jsr set_xy_cell_midpoint_bits
    sec
    sbc #$E4
    lsr a
    lsr a
    lsr a
    lsr a
    ora ram_hazard_phase_base
    tay
    lda ram_actor_phase,x
    bne @advance_hazard_phase
    lda zp_frame_counter
    and #$7F
    cmp hazard_phase_tests,y
    bne @reset_hazard_phase
    lda zp_camera_lo
    cmp #$AF
    bcc @reset_hazard_phase
@advance_hazard_phase:
    inc ram_actor_phase,x
    lda ram_actor_phase,x
    cmp #$38
    bne @test_hazard_active
@reset_hazard_phase:
    lda #$00
    sta ram_actor_phase,x
@test_hazard_active:
    beq special_actor_done
    cmp #$14
    bcc @test_hazard_origin
    cmp #$24
    bcs @test_hazard_origin
    jsr subtract_eight_from_y
    jsr set_player_timer_on_contact
    jsr add_eight_to_y
@test_hazard_origin:
    jsr set_player_timer_on_contact
    lda ram_actor_phase,x
    lsr a
    lsr a
    tay
    lda hazard_draw_ids,y
    jmp queue_actor_draw

; Tests player contact (mode 1) and applies 30 dizzy ticks (zp_player_flags=$1E) on hit.
; In: X, zp_frame_counter, zp_local0+2, zp_local0+5, zp_actor_index, zp_player_phase, zp_player_animation
; Out: A, X, C, Z, N, zp_contact_mode
; Clobbers: Y, V, zp_arg0, zp_arg0+1, zp_local0+2, zp_local0+3, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte, zp_pad_shift_p1
set_player_timer_on_contact:
    lda #CONTACT_MODE_SEPARATE
    jsr test_player_contact
    bcc @restore_actor_index
    ldy zp_local0 + 5
    lda #HAZARD_DIZZY_DURATION
    sta a:zp_player_flags,y
@restore_actor_index:
    ldx zp_actor_index

; Shared return exit for inactive contact hazards and player-contact checks.
special_actor_done:
    rts

; Entry loading A = 8 and falling through into subtract_from_actor_y (see contract below).
; In: X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
subtract_eight_from_y:
    lda #$08

; Subtracts unsigned 8-bit A from actor X's 16-bit integer world Y coordinate.
; In: A, X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
subtract_from_actor_y:
    sta zp_arg0
    lda ram_y_lo,x
    sec
    sbc zp_arg0
    sta ram_y_lo,x
    lda ram_y_hi,x
    sbc #$00
    sta ram_y_hi,x
    rts

; Subtracts unsigned 8-bit A from actor X's 16-bit integer world X coordinate.
; In: A, X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
subtract_from_actor_x:
    sta zp_arg0
    lda ram_x_lo,x
    sec
    sbc zp_arg0
    sta ram_x_lo,x
    lda ram_x_hi,x
    sbc #$00
    sta ram_x_hi,x
    rts

; Entry loading A = 8 and falling through into add_to_actor_y (see contract below).
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
add_eight_to_y:
    lda #$08

; Adds unsigned 8-bit A to actor X's 16-bit integer world Y coordinate.
; In: A, X
; Out: A, C, Z, N, V
; Clobbers: none
add_to_actor_y:
    clc
    adc ram_y_lo,x
    sta ram_y_lo,x
    lda ram_y_hi,x
    adc #$00
    sta ram_y_hi,x
    rts

; Adds unsigned 8-bit A to actor X's 16-bit integer world X coordinate.
; In: A, X
; Out: A, C, Z, N, V
; Clobbers: none
add_to_actor_x:
    clc
    adc ram_x_lo,x
    sta ram_x_lo,x
    lda ram_x_hi,x
    adc #$00
    sta ram_x_hi,x
    rts

hazard_phase_tests:  .byte $00, $20, $40, $60, $00, $00, $40, $40, $00, $40, $00, $40, $40, $60, $20, $00

hazard_draw_ids:  .byte $5E, $5E, $5D, $5C, $5B, $5A, $59, $59, $5A, $5B, $5C, $5D, $5E, $5E

; Assigns Aerial platform group index 0..2 from ram_x_lo ($80/$C0/other) and enters STATE_GROUP_DRAW.
assign_aerial_group_by_x:
    ldy #$00
    lda ram_x_lo,x
    cmp #$80
    beq @bind_aerial_group
    iny
    cmp #$C0
    beq @bind_aerial_group
    iny
@bind_aerial_group:
    tya
    sta ram_actor_aux,x
    lda #$00
    sta ram_group_draw_id,y
    lda #STATE_GROUP_DRAW
    sta ram_actor_state,x
    rts

; Queues actor X to draw its Aerial platform group's current ram_group_draw_id.
draw_aerial_group_frame:
    ldy ram_actor_aux,x
    lda ram_group_draw_id,y
    jmp queue_actor_draw

; Resets actor X's phase, advances ram_actor_state, and enters animate_then_advance_or_clear.
advance_special_actor_state:
    lda #$00
    sta ram_actor_phase,x
    inc ram_actor_state,x
    jmp animate_then_advance_or_clear

; Flashes actor X between draw IDs $57/$58 for 32 frames before advancing to terminal animation.
flash_before_state_change:
    inc ram_actor_phase,x
    lda ram_actor_phase,x
    cmp #$20
    bcs advance_special_actor_state
    and #$04
    lsr a
    lsr a
    adc #$57
    jmp queue_actor_draw

; Moves sweeper actor left to reentry_x threshold, putting hit players into STATE_REENTRY_HIT.
move_left_and_trigger_reentry:
    lda #$01
    sta ram_draw_param,x
    sta ram_vx_int,x
    lda ram_actor_phase,x
    beq @step_left_position
    and #$1F
    bne @step_left_position
    ldy ram_actor_aux,x
    lda zp_rng_state + 1
    and reentry_masks,y
    bne @step_left_position
    lda ram_vx_frac,x
    eor #$F0
    sta ram_vx_frac,x
@step_left_position:
    jsr subtract_x_speed
    ldy ram_actor_aux,x
    lda ram_x_lo,x
    sec
    sbc reentry_x_lo,y
    lda ram_x_hi,x
    sbc reentry_x_hi,y
    bcs @check_broom_contact
    inc ram_actor_state,x
    lda #$00
    sta ram_actor_phase,x
    jmp flash_before_state_change
@check_broom_contact:
    lda ram_screen_y_hi,x
    bpl @deactivate_mover
    lda #CONTACT_MODE_LETHAL_HIT
    jsr test_player_contact
    bcc @draw_sweeping_frame
    ldy zp_local0 + 5
    lda #STATE_REENTRY_HIT
    sta ram_actor_state,y
    lda #$0D
    sta ram_respawn_timer_x,y
    lda #$15
    sta ram_respawn_timer_y,y
@draw_sweeping_frame:
    inc ram_actor_phase,x
    lda ram_actor_phase,x
    and #$08
    lsr a
    lsr a
    lsr a
    adc #$55
    jmp queue_actor_draw
@deactivate_mover:
    lda #STATE_INACTIVE
    sta ram_actor_state,x
    rts

reentry_masks:  .byte $03, $06, $0C, $18, $30, $60

reentry_x_lo:  .byte $04, $FC, $44, $44, $F0, $F0

reentry_x_hi:  .byte $01, $00, $01, $01, $00, $00

; Updates Silly directional mover (+3s bonus draw $45), movement, and 8-frame X/Y-synced roll sprite.
update_silly_directional_animation:
    ldy #$45
    jsr award_mover_contact_time
    jsr update_silly_mover_direction
    ldy ram_z_subtract,x
    cpy #$02
    bcc @sample_x_roll_frame
    lda ram_y_frac,x
    asl a
    lda ram_y_lo,x
    rol a
    tay
    lda #OAM_PAL_1
    jmp @queue_silly_dir_frame
@sample_x_roll_frame:
    lda ram_x_frac,x
    asl a
    lda ram_x_lo,x
    rol a
    tay
    lda #(OAM_FLIP_H | OAM_PAL_1)
@queue_silly_dir_frame:
    sta ram_draw_param,x
    tya
    and #$07
    tay
    lda silly_direction_frames,y
    jmp queue_actor_draw

silly_direction_frames:  .byte $4C, $4B, $4A, $49, $51, $50, $4F, $4E

; Updates Silly axis mover (+3s bonus draw $46), movement, and 4-frame axis-aligned animation.
update_silly_axis_animation:
    ldy #$46
    jsr award_mover_contact_time
    jsr update_silly_mover_direction
    lda ram_z_subtract,x
    cmp #$02
    bcc @sample_x_axis_coord
    lda #(OAM_FLIP_H | OAM_PAL_1)
    sta ram_draw_param,x
    lda ram_y_lo,x
    jmp @queue_silly_axis_frame
@sample_x_axis_coord:
    lda ram_x_lo,x
@queue_silly_axis_frame:
    and #$03
    tay
    lda silly_axis_frames,y
    jmp queue_actor_draw

silly_axis_frames:  .byte $53, $52, $54, $53

; Updates Silly fixed mover (+3s bonus draw $47), movement, and static draw ID $48.
update_silly_fixed_drawing:
    ldy #$47
    jsr award_mover_contact_time
    jsr update_silly_mover_direction
    lda #$48
    jmp queue_actor_draw

; Updates Silly mover chase/wander AI based on player Z band ($99..$A0) and probes its next step.
update_silly_mover_direction:
    lda zp_frame_counter
    lsr a
    bcc @mover_dir_done
    ldy #$00
    jsr test_player_height_band
    beq @chase_in_band
    iny
    jsr test_player_height_band
    bne @wander_idle
@chase_in_band:
    ldx zp_actor_index
    txa
    and #$01
    sta zp_arg0
    lda zp_frame_counter
    and #$01
    cmp zp_arg0
    bne @mover_dir_done
    lda zp_frame_counter
    and #$07
    cmp zp_actor_index
    bne @probe_mover_step
    jsr steer_to_indexed_target
    lda #$FF
    jsr measure_player_proximity
    lda zp_local0,x
    bne @probe_mover_step
    lda zp_arg0,x
    cmp #$18
    bcs @probe_mover_step
    ldx zp_actor_index
    lda zp_input_state
    sta ram_x_subtract,x
    lda zp_aux_byte
    sta ram_y_subtract,x
    lda #$80
    sta ram_vx_frac,x
    sta ram_vy_frac,x
    jsr derive_mover_heading
    jmp @probe_mover_step
@wander_idle:
    ldx zp_actor_index
    txa
    and #$03
    sta zp_arg0
    lda zp_frame_counter
    and #$03
    cmp zp_arg0
    bne @mover_dir_done
    lda zp_frame_counter
    and #$3F
    cmp zp_actor_index
    bne @probe_mover_step
    jsr choose_random_heading
@probe_mover_step:
    ldx zp_actor_index
    jmp probe_wander_step_clear_vel
@mover_dir_done:
    rts

; Returns A=0 if player Y is STATE_PLAYER with ram_z_lo in [$99,$A0] (Silly mover arena), else A=1.
; In: Y
; Out: A, C, Z, N
; Clobbers: none
test_player_height_band:
    lda ram_actor_state,y
    cmp #STATE_PLAYER
    bne @outside_height_band
    lda ram_z_lo,y
    cmp #$99
    bcc @outside_height_band
    cmp #$A1
    bcs @outside_height_band
    lda #$00
    rts
@outside_height_band:
    lda #$01
    rts

; Steers Silly mover X at 0.5 speed toward steering_target_x/y[aux] and updates its facing heading.
; In: X, zp_rng_state+1
; Out: A, Y, C, Z, N
; Clobbers: none
steer_to_indexed_target:
    lda #$00
    sta ram_x_subtract,x
    sta ram_vx_frac,x
    sta ram_y_subtract,x
    sta ram_vy_frac,x
    ldy ram_actor_aux,x
    lda ram_x_lo,x
    cmp steering_target_x,y
    beq @compare_target_y
    bcc @set_target_vx
    inc ram_x_subtract,x
@set_target_vx:
    lda #$80
    sta ram_vx_frac,x
@compare_target_y:
    lda ram_y_lo,x
    cmp steering_target_y,y
    beq check_special_actor_turn
    bcc @set_target_vy
    inc ram_y_subtract,x
@set_target_vy:
    lda #$80
    sta ram_vy_frac,x

; Resolves Silly mover facing heading in ram_z_subtract, breaking diagonal ties randomly.
; In: X, zp_rng_state+1
; Out: A, C, Z, N
; Clobbers: none
derive_mover_heading:
    lda ram_actor_state,x
    cmp #STATE_SILLY_FIXED
    beq special_actor_wander_done
    lda ram_vx_frac,x
    bmi randomize_special_actor_velocity

; Encodes Silly mover Y-axis facing (2 or 3) into ram_z_subtract[X] from ram_y_subtract[X].
flip_special_actor_z_dir:
    lda ram_y_subtract,x
    eor #$03
    sta ram_z_subtract,x

; Shared return exit after updating or skipping Silly mover heading.
special_actor_wander_done:
    rts

; Zeroes either X or Y velocity randomly on Silly movers to force cardinal movement and facing.
randomize_special_actor_velocity:
    lda zp_rng_state + 1
    bmi @zero_vy_keep_vx
    lda #$00
    sta ram_vx_frac,x
    beq flip_special_actor_z_dir
@zero_vy_keep_vx:
    lda #$00
    sta ram_vy_frac,x

; Encodes Silly mover X-axis facing (0 or 1) into ram_z_subtract[X] for non-fixed movers.
check_special_actor_turn:
    lda ram_actor_state,x
    cmp #STATE_SILLY_FIXED
    beq special_actor_wander_done
    lda ram_x_subtract,x
    eor #$01
    sta ram_z_subtract,x
    rts

steering_target_x:  .byte $D8, $D8, $B0, $D8, $80, $D0

steering_target_y:  .byte $D8, $88, $80, $A8, $78, $80

; Picks a non-reversing random cardinal heading, speed (halved for STATE_SILLY_DIR), and axis signs.
; In: X, C, zp_rng_state, zp_rng_state+1, zp_rng_state+2, zp_rng_mix_a, zp_rng_mix_b, zp_rng_mix_c, zp_frame_counter, zp_p1_held, zp_p1_pressed
; Out: A, Y, C, Z, N, V, zp_rng_state, zp_rng_state+1, zp_rng_state+2
; Clobbers: none
choose_random_heading:
    jsr next_random
    and #$03
    tay
    lda ram_z_subtract,x
    cmp heading_values,y
    bne @apply_chosen_heading
    tay
@apply_chosen_heading:
    tya
    sta ram_z_subtract,x
    lda heading_speed_x,y
    sta ram_vx_frac,x
    lda heading_speed_y,y
    sta ram_vy_frac,x
    lda ram_actor_state,x
    cmp #STATE_SILLY_DIR
    bne @store_heading_signs
    lsr ram_vx_frac,x
    lsr ram_vy_frac,x
@store_heading_signs:
    lda heading_sign_x,y
    sta ram_x_subtract,x
    lda heading_sign_y,y
    sta ram_y_subtract,x
    rts

heading_speed_x:  .byte $80, $80, $00, $00

heading_speed_y:  .byte $00, $00, $80, $80

heading_sign_x:  .byte $01, $00, $00, $00

heading_sign_y:  .byte $00, $00, $01, $00

heading_values:  .byte $01, $00, $03, $02

; Steps Silly mover X and Y independently at fractional speed, rolling back axes hitting blocked cells.
probe_wander_step_clear_vel:
    lda #$00
    sta ram_vx_int,x
    sta ram_vy_int,x
    lda ram_x_lo,x
    pha
    lda ram_x_frac,x
    pha
    lda ram_x_subtract,x
    beq @step_x_positive
    jsr subtract_x_speed
    jmp @test_x_occupancy
@step_x_positive:
    jsr add_x_speed
@test_x_occupancy:
    jsr test_mover_grid_bit
    bne @rollback_x_step
    pla
    pla
    jmp @probe_y_step
@rollback_x_step:
    pla
    sta ram_x_frac,x
    pla
    sta ram_x_lo,x
@probe_y_step:
    lda ram_y_lo,x
    pha
    lda ram_y_frac,x
    pha
    lda ram_y_subtract,x
    beq @step_y_positive
    jsr subtract_y_speed
    jmp @test_y_occupancy
@step_y_positive:
    jsr add_y_speed
@test_y_occupancy:
    jsr test_mover_grid_bit
    bne @rollback_y_step
    pla
    pla
    rts
@rollback_y_step:
    pla
    sta ram_y_frac,x
    pla
    sta ram_y_lo,x
    rts

; Tests actor X's (x_lo,y_lo) against the Silly mover_occupancy grid; nonzero A means blocked.
; In: X
; Out: A, Y, C, Z, N, V, zp_arg0
; Clobbers: none
test_mover_grid_bit:
    lda ram_x_lo,x
    sec
    sbc #$70
    lsr a
    lsr a
    and #$1E
    tay
    lda ram_y_lo,x
    sec
    sbc #$70
    lsr a
    lsr a
    lsr a
    cmp #$08
    bcc @test_occupancy_mask
    iny
@test_occupancy_mask:
    sta zp_arg0
    lda mover_occupancy,y
    ldy zp_arg0
    and mover_bit_masks,y
    rts

mover_bit_masks:
    .repeat 2
        .repeat 8, bit_index
            .byte 1 << bit_index
        .endrepeat
    .endrepeat

; 15x16 1-bit collision bitmap for Silly wandering movers (1 = blocked, 0 = open).
mover_occupancy:
    .byte %11111111, %11111111
    .byte %10011001, %11000011
    .byte %10011001, %11000011
    .byte %10000001, %11000011
    .byte %00000111, %11000000
    .byte %00000111, %11000000
    .byte %00000111, %11000011
    .byte %00000001, %11000011
    .byte %00110001, %11000000
    .byte %00110001, %11000000
    .byte %11110001, %11000011
    .byte %11110001, %11000011
    .byte %00000001, %11000000
    .byte %00000001, %11000000
    .byte %11111111, %11111111

; Checks Silly mover contact to latch a +3s bonus (event 8); once claimed, overrides draw with ID Y.
award_mover_contact_time:
    lda #$01
    sta ram_draw_param,x
    lda ram_actor_phase,x
    bmi @draw_awarded_mover
    lda zp_frame_counter
    lsr a
    lsr a
    and #$01
    sta zp_arg0
    txa
    and #$01
    cmp zp_arg0
    bne @contact_check_done
    tya
    pha
    lda #CONTACT_MODE_BONUS_HIT
    jsr test_player_contact
    bcs @award_contact_bonus
    pla
@contact_check_done:
    rts
@award_contact_bonus:
    lda #$FF
    sta ram_actor_phase,x
    ldx zp_local0 + 5
    ldy #EVENT_BONUS_3_SEC
    jsr apply_score_or_time_event
    ldx zp_actor_index
    pla
    tay
@draw_awarded_mover:
    pla
    pla
    tya
    jmp queue_actor_draw

; Applies the -5s offscreen time penalty (EVENT_PENALTY_5_SEC) and falls into enter_offscreen_delay_state.
award_actor_offscreen_event:
    ldy #EVENT_PENALTY_5_SEC
    jsr apply_score_or_time_event

; Initializes STATE_REENTRY_SELECT scan state for offscreen player X and queues hidden draw 0.
enter_offscreen_delay_state:
.ifdef VERSION_EU
    lda #STATE_REENTRY_SELECT
    sta ram_actor_state,x
    jsr count_split_delay_players
    bne @restore_actor_slot
    ldx #$96
    jsr delay_one_pass
@restore_actor_slot:
    ldx zp_actor_index
.endif
    lda #$00
    sta zp_reentry_tries,x
    sta zp_reentry_best_y,x
    lda #$FF
    sta zp_reentry_best_id,x
.ifdef VERSION_US
    lda #STATE_REENTRY_SELECT
    sta ram_actor_state,x
.endif
    lda #$00
    sta zp_orbit_phase,x
    jmp queue_actor_draw

; Scans up to 4 checkpoints to pick the best onscreen reentry spot ahead of opponent, then respawns.
select_reentry_checkpoint:
    lda ram_screen_y_hi,x
    jsr adjust_silly_screen_sign
    bpl @advance_reentry_try
    lda zp_reentry_best_id,x
    bmi @record_candidate
    lda zp_course
    cmp #COURSE_SILLY
    bne @compare_normal_y
    lda ram_screen_y,x
    cmp zp_reentry_best_y,x
    bcs @check_other_player
    bcc @record_candidate
@compare_normal_y:
    lda ram_screen_y,x
    cmp zp_reentry_best_y,x
    bcc @check_other_player
@record_candidate:
    lda ram_screen_y,x
    sta zp_reentry_best_y,x
    lda zp_checkpoint,x
    sta zp_reentry_best_id,x
@check_other_player:
    txa
    eor #$01
    tay
    lda a:zp_in_game,y
    beq @use_current_checkpoint
    jsr next_random
    and #$07
    cmp #$03
    beq @use_current_checkpoint
    lda zp_course
    cmp #COURSE_SILLY
    bne @compare_other_normal_y
    lda ram_screen_y,x
    cmp ram_screen_y,y
    bcs @advance_reentry_try
    bcc @accept_if_ahead
@use_current_checkpoint:
    jmp respawn_check_overlap
@compare_other_normal_y:
    lda ram_screen_y,x
    cmp ram_screen_y,y
    bcc @advance_reentry_try
@accept_if_ahead:
    bne @use_current_checkpoint
    jsr next_random
    and #$03
    beq @use_current_checkpoint
@advance_reentry_try:
    inc zp_reentry_tries,x
    lda zp_reentry_tries,x
    cmp #$04
    bcs @fallback_best_candidate
@remap_next_checkpoint:
    lda #<export_remap_checkpoint
    ldy #BANK_COLLISION
    jsr bank_call
.ifdef VERSION_EU
    jmp queue_actor_draw_hidden
.else
    lda #$00
    jmp queue_actor_draw
.endif
@fallback_best_candidate:
    lda zp_reentry_best_id,x
    bmi @remap_next_checkpoint
    sta zp_checkpoint,x
    lda #<export_place_at_checkpoint
    ldy #BANK_COLLISION
    jsr bank_call
    jmp respawn_check_overlap

; Holds captor until its captured player leaves STATE_CAPTURED, then resumes STATE_CAPTOR and draws.
wait_for_captured_player:
    ldy ram_captured_player,x
    lda ram_actor_state,y
    cmp #STATE_CAPTURED
    beq @draw_captor
    lda #STATE_CAPTOR
    sta ram_actor_state,x
@draw_captor:
    jmp draw_captor_alt_body
.ifdef VERSION_EU
; EU entry loading hidden draw ID $00 and falling through into queue_actor_draw.
queue_actor_draw_hidden:
    lda #$00
.endif

; Records draw ID A for actor X and appends slot X to the ram_draw_slots projection queue.
; In: A, X, zp_draw_last
; Out: A, Y, Z, N, zp_draw_last
; Clobbers: none
queue_actor_draw:
    sta ram_draw_id,x
    inc zp_draw_last
    ldy zp_draw_last
    txa
    sta ram_draw_slots,y
    rts

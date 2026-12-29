; Bank 0: Fixed drawings, path follower, capture, reentry and sequence stepping.

; State handler queueing static Practice sprite drawing $42 via draw_path_actor_sprite.
queue_practice_fixed_a_sprite:
    ldy #$42
    bne draw_path_actor_sprite

; State handler queueing static Practice sprite drawing $43 via draw_path_actor_sprite.
queue_practice_fixed_b_sprite:
    ldy #$43

; Sets ram_draw_param[X] = 1 and queues actor X to draw metasprite ID Y.
draw_path_actor_sprite:
    lda #$01
    sta ram_draw_param,x
    tya
    jmp queue_actor_draw
; RTS after tail jump
    rts

; Updates animated prop draw_param from zp_course_phase/frame and cycles drawing IDs $39..$3C.
cycle_drawings_39_to_3c:
    ldy zp_course
    lda zp_course_phase
    bpl @store_cycle_param
    lda zp_frame_counter
    lsr a
    lsr a
    lsr a
    and #$03
@store_cycle_param:
    sta ram_draw_param,x
    lda zp_frame_counter
    lsr a
    and #$03
    clc
    adc #$39
    jmp queue_actor_draw

; Plays path-mover turnaround oscillation (phase 0->6->0), returning to STATE_PATH_MOVER at 0.
reverse_path_animation:
    jsr immobilize_player_on_path_hit
    lda zp_frame_counter
    and #$01
    bne @draw_reversing_frame
    lda ram_actor_phase,x
    clc
    adc ram_x_subtract,x
    sta ram_actor_phase,x
    beq @flip_reverse_step
    cmp #$06
    bne @draw_reversing_frame
@flip_reverse_step:
    lda ram_x_subtract,x
    eor #$FF
    clc
    adc #$01
    sta ram_x_subtract,x
    bmi @draw_reversing_frame
    lda #STATE_PATH_MOVER
    sta ram_actor_state,x
    lda #$00
    sta ram_x_subtract,x
    sta ram_actor_phase,x
@draw_reversing_frame:
    lda #$26
    jmp select_path_animation_tile

; Plays 23-frame path-mover landing sequence, then enters STATE_PATH_MOVER or STATE_PATH_REVERSING.
advance_path_landing_animation:
    jsr immobilize_player_on_path_hit
    inc ram_actor_phase,x
    lda ram_actor_phase,x
    cmp #$17
    bne @draw_landing_frame
    lda ram_actor_aux,x
    php
    lda #$FF
    sta ram_actor_aux,x
    plp
    bmi @enter_reverse_state
    lda #STATE_PATH_MOVER
    sta ram_actor_state,x
    lda #$00
    sta ram_x_subtract,x
    sta ram_actor_phase,x
    lda #$17
    bne @draw_landing_frame
@enter_reverse_state:
    lda #STATE_PATH_REVERSING
    sta ram_actor_state,x
    lda #$00
    sta ram_actor_phase,x
    lda #$01
    sta ram_x_subtract,x
    lda #$17
@draw_landing_frame:
    lsr a
    lsr a
    lsr a
    clc
    adc #$29
    jmp select_path_animation_tile

; Probes terrain height at actor X; returns A=0 iff height matches saved floor and surface is valid.
test_saved_surface_height:
    lda #<export_probe_surface_zero_z_frac
    ldy #BANK_COLLISION
    jsr bank_call
    ldx zp_actor_index
    lda zp_arg0
    cmp zp_spawn_z_lo
    bne @height_test_done
    lda zp_arg0 + 1
    cmp zp_path_contact
    bne @height_test_done
    lda zp_name_key
    bmi @height_test_done
    lda #$00
@height_test_done:
    rts

; Decelerates path mover X/Y by 5, clamping to the saved floor height, and draws braking frame $17.
integrate_path_mover:
    lda #$05
    jsr brake_x
    lda #$05
    jsr brake_y
    jsr save_actor_xy
    jsr integrate_xy
    jsr test_saved_surface_height
    beq @draw_braking_frame
    jsr restore_actor_xy
    lda #$00
    sta ram_vx_frac,x
    sta ram_vy_frac,x
    sta ram_vx_int,x
    sta ram_vy_int,x
@draw_braking_frame:
    lda #$17
    jmp select_path_animation_tile

; Brakes path mover to a halt before transitioning to STATE_PATH_AIRBORNE and launching its jump.
wait_for_path_mover_stop:
    lda ram_vx_frac,x
    ora ram_vx_int,x
    ora ram_vy_frac,x
    ora ram_vy_int,x
    bne integrate_path_mover
    .assert STATE_PATH_AIRBORNE + 1 = STATE_PATH_LANDING, error, "airborne->landing state order"
    lda #STATE_PATH_AIRBORNE
    sta ram_actor_state,x

; Runs path-mover jump windup, homing parabolic arc, descent hit check, and landing transition.
update_airborne_path_mover:
    lda ram_actor_phase,x
    cmp #$18
    bcc @windup_jump_arc
    ldy ram_actor_aux,x
    bmi @integrate_vertical_only
    jsr steer_toward_actor
    jsr save_actor_xy
    jsr integrate_xyz
    txa
    and #$01
    sta zp_arg0
    lda zp_frame_counter
    and #$01
    cmp zp_arg0
    bne @apply_jump_gravity
    jsr test_saved_surface_height
    beq @apply_jump_gravity
    jsr restore_actor_xy
    jmp @apply_jump_gravity
@integrate_vertical_only:
    jsr integrate_z
@apply_jump_gravity:
    lda #$20
    jsr accelerate_positive_z
    lda ram_z_subtract,x
    bne @select_rising_frame
    jsr respawn_player_on_landing_hit
    lda zp_spawn_z_lo
    sec
    sbc ram_z_lo,x
    lda zp_path_contact
    sbc ram_z_hi,x
    bcc @land_on_surface
    lda ram_vz_int,x
    cmp #$02
    bcs @draw_fast_fall_frame
    lda #$38
    jmp select_path_animation_tile
@draw_fast_fall_frame:
    lda #$29
    jmp select_path_animation_tile
@draw_steep_rise_frame:
    lda #$37
    jmp select_path_animation_tile
@land_on_surface:
    lda zp_spawn_z_lo
    sta ram_z_lo,x
    lda zp_path_contact
    sta ram_z_hi,x
    lda #$00
    sta ram_z_frac,x
    sta ram_actor_phase,x
    inc ram_actor_state,x
    jmp advance_path_landing_animation
@select_rising_frame:
    lda ram_vz_int,x
    cmp #$02
    bcs @draw_steep_rise_frame
    lda #$28
    jmp select_path_animation_tile
@windup_jump_arc:
    inc ram_actor_phase,x
    lda #$17
    ldy ram_actor_phase,x
    cpy #$10
    bcc @draw_windup_frame
    lda #$27
    cpy #$18
    bcc @draw_windup_frame
    lda #$37
@draw_windup_frame:
    jmp select_path_animation_tile

; Checks player contact; on hit, stuns and stops player Y, unwinds caller, and starts a jump arc.
immobilize_player_on_path_hit:
    lda #CONTACT_MODE_SEPARATE
    jsr test_player_contact
    bcs @stun_and_leap
    rts
@stun_and_leap:
    pla
    pla
    ldy zp_local0 + 5
    lda #$00
    sta ram_vx_frac,y
    sta ram_vx_int,y
    sta ram_vy_frac,y
    sta ram_vy_int,y
    lda #$78
    sta a:zp_player_flags,y
    tya

; Arms path-mover leap toward target A (vz = -4.0), sets STATE_WAIT_PATH_STOP, and starts windup.
start_path_jump_arc:
    sta ram_actor_aux,x
    lda #$00
    sta ram_actor_phase,x
    sta ram_vz_frac,x
    lda #$04
    sta ram_vz_int,x
    lda #$01
    sta ram_z_subtract,x
    lda #STATE_WAIT_PATH_STOP
    sta ram_actor_state,x
    jmp update_airborne_path_mover

; Branch-extension jump into deactivate_actor for path actors disabled in 2-player mode.
branch_deactivate_path_actor:
    jmp deactivate_actor

; Queues hidden draw ID 0 when a path follower is outside the visible screen page.
draw_path_hidden_frame:
.ifdef VERSION_EU
    jmp queue_actor_draw_hidden
.else
    lda #$00
    jmp queue_actor_draw
.endif

; Updates path mover walk steps, player contact stun, RNG-gated lunge jump, and directional walk frame.
update_path_follower:
    lda ram_contact_handler,x
    cmp #$02
    bne @clear_mover_speed
    lda zp_two_player
    bne branch_deactivate_path_actor
@clear_mover_speed:
    lda #$00
    sta ram_vx_int,x
    sta ram_vy_int,x
    lda ram_screen_y_hi,x
    bpl draw_path_hidden_frame
    cmp #$80
    bne draw_path_hidden_frame
    jsr immobilize_player_on_path_hit
    lda zp_frame_counter
    and #$03
    cmp ram_contact_handler,x
    bne @select_walk_frame
    lda ram_actor_aux,x
    bpl @check_lunge_range
    lda zp_rng_state + 2
    and #$30
    bne @advance_path_step
@check_lunge_range:
    lda #$01
    jsr measure_player_proximity
    lda zp_local0,x
    bne @restore_slot_index
    lda zp_arg0,x
    cmp #$24
    bcs @restore_slot_index
    lda zp_rng_state + 1
    and #$30
    bne @restore_slot_index
    txa
    ldx zp_actor_index
    jmp start_path_jump_arc
@restore_slot_index:
    ldx zp_actor_index
@advance_path_step:
    lda #$08
    jsr step_actor_path
@select_walk_frame:
    ldy ram_x_subtract,x
    beq @use_forward_phase
    cpy #PATH_POS_Y
    bcc @use_forward_phase
    lda #$07
    sec
    sbc ram_actor_phase,x
    beq @add_base_walk_tile
    jmp @check_alt_walk_bank
@use_forward_phase:
    lda ram_actor_phase,x
@check_alt_walk_bank:
    beq @add_base_walk_tile
    ldy ram_x_subtract,x
    cpy #PATH_NEG_X
    beq @add_alt_walk_tile
    cpy #PATH_POS_X
    beq @add_alt_walk_tile
@add_base_walk_tile:
    clc
    adc #$17
    jmp select_path_animation_tile
@add_alt_walk_tile:
    clc
    adc #$1E

; Sets path-mover draw_param and queues new draw ID A on its 4-frame slot, else reuses ram_draw_id.
select_path_animation_tile:
    pha
    lda zp_course
    asl a
    asl a
    clc
    adc ram_contact_handler,x
    tay
    lda path_frame_bases,y
    sta ram_draw_param,x
    lda zp_frame_counter
    and #$03
    cmp ram_contact_handler,x
    bne @reuse_cached_tile
    pla
    stx ram_pattern_actor
    jmp queue_actor_draw
@reuse_cached_tile:
    pla
    lda ram_draw_id,x
    jmp queue_actor_draw

path_frame_bases:  .byte $00, $00, $00, $00, $20, $25, $2A, $00, $10, $15, $00, $00

; Displays bonus banner Y for 25 ticks and applies score (0..5), -5s (6), +3s (8), or +10s time delta.
; In: X, Y, zp_p1_time, zp_in_game
; Out: A, C, Z, N
; Clobbers: Y, V, zp_arg0, zp_arg0+1
; Preserves: X
apply_score_or_time_event:
    sty zp_bonus_banner_id,x
    lda #$19
    sta zp_bonus_banner_ticks,x
    cpy #EVENT_PENALTY_5_SEC
    bcc @award_event_score
    beq @deduct_five_seconds
    cpy #EVENT_BONUS_3_SEC
    beq @award_three_seconds
    lda #$0A
    jmp add_capped_race_time
@award_three_seconds:
    lda #$03
    jmp add_capped_race_time
@deduct_five_seconds:
    lda zp_p1_time,x
    sec
    sbc #$05
    bcs @store_clamped_time
    lda #$00
@store_clamped_time:
    sta zp_p1_time,x
    rts
@award_event_score:
    lda event_scores,y
    tay
    lda #$01
    jmp add_player_score

event_scores:  .byte $0A, $14, $1E, $28, $32, $3C

; Pulls captured player X toward captor target every 4 frames, animating 40 ticks before respawning.
move_captured_player:
    lda zp_frame_counter
    and #$03
    bne @advance_capture_phase
    lda ram_x_lo,x
    sec
    sbc ram_capture_target_x_lo,x
    sta zp_arg0
    lda ram_x_hi,x
    sbc ram_capture_target_x_hi,x
    ora zp_arg0
    beq @align_capture_y
    bcs @step_x_negative
    inc ram_x_lo,x
    bne @align_capture_y
    inc ram_x_hi,x
    bne @align_capture_y
@step_x_negative:
    lda ram_x_lo,x
    bne @dec_x_lo
    dec ram_x_hi,x
@dec_x_lo:
    dec ram_x_lo,x
@align_capture_y:
    lda ram_y_lo,x
    sec
    sbc ram_capture_target_y_lo,x
    sta zp_arg0
    lda ram_y_hi,x
    sbc ram_capture_target_y_hi,x
    ora zp_arg0
    beq @advance_capture_phase
    bcs @step_y_negative
    inc ram_y_lo,x
    bne @advance_capture_phase
    inc ram_y_hi,x
    bne @advance_capture_phase
@step_y_negative:
    lda ram_y_lo,x
    bne @dec_y_lo
    dec ram_y_hi,x
@dec_y_lo:
    dec ram_y_lo,x
@advance_capture_phase:
    inc ram_actor_phase,x
    txa
    ora #$02
    sta ram_draw_param,x
    lda ram_actor_phase,x
    cmp #$28
    bcc @draw_captured_marble
    jmp enter_respawn_state
@draw_captured_marble:
    lsr a
    lsr a
    lsr a
    tay
    lda capture_frames,y
    clc
    adc zp_actor_index
    jmp queue_actor_draw

capture_frames:  .byte $08, $08, $08, $01, $01

; Ticks reentry-wait and reentry-hit timers, deferring on player overlap and queuing reentry orb $30.
update_player_reentry_countdowns:
    lda ram_screen_y_hi,x
    jsr adjust_silly_screen_sign
    bmi @check_reentry_mode
    jmp enter_offscreen_delay_state
@check_reentry_mode:
    lda ram_actor_state,x
    cmp #STATE_REENTRY_HIT
    beq @tick_reentry_hit
    dec ram_y_subtract,x
    dec ram_x_subtract,x
    lda ram_x_subtract,x
    cmp #$0C
    bcs @check_early_overlap
    jsr test_other_player_overlap
    bcc @release_reentry_player
@defer_reentry_overlap:
    jmp enter_offscreen_delay_state
@tick_reentry_hit:
    inc ram_y_subtract,x
    inc ram_x_subtract,x
    lda ram_x_subtract,x
    cmp #$30
    bcc @draw_reentry_orb
    cmp #$50
    bcs @enter_hit_respawn
    lda zp_rng_state + 1
    and #$07
    bne @draw_reentry_orb
@enter_hit_respawn:
    lda #STATE_RESPAWN
    sta ram_actor_state,x
    rts
@release_reentry_player:
    jmp reset_player_actor_state
@check_early_overlap:
    lda ram_x_subtract,x
    cmp #$14
    bcs @draw_reentry_orb
    jsr test_other_player_overlap
    bcs @defer_reentry_overlap
@draw_reentry_orb:
    lda #DRAW_REENTRY_ORBIT
    jmp queue_actor_draw

captor_motion:  .byte $07, $06, $04, $03, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    .byte $00, $00, $00, $01, $03, $04, $06, $07, $80, $00, $80, $00, $80, $00, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $80, $00, $80, $00, $80
    .byte $00, $00, $00, $00, $00, $00, $07, $06, $04, $03, $01, $00, $00, $01, $03, $04
    .byte $06, $07, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $80, $00
    .byte $80, $00, $80, $00, $00, $80, $00, $80, $00, $80, $00, $00, $00, $00, $00, $00

; Branch-extension jump to draw_captor_body on even frames when skipping captor hit-box testing.
branch_draw_captor_body:
    jmp draw_captor_body

; Tests odd-frame offset captor hitbox against players (capturing on hit), then steps and draws captor.
update_moving_captor:
    lda zp_two_player
    beq @check_captor_frame
    lda ram_contact_handler,x
    beq @check_captor_frame
    jmp deactivate_actor
@check_captor_frame:
    lda zp_frame_counter
    lsr a
    bcc branch_draw_captor_body
    jsr save_actor_xy
    lda ram_x_subtract,x
    asl a
    sta zp_arg0
    asl a
    adc zp_arg0
    adc ram_actor_phase,x
    tay
    lda ram_x_frac,x
    clc
    adc captor_motion + 18,y
    sta ram_x_frac,x
    lda ram_x_lo,x
    adc captor_motion - 6,y
    sta ram_x_lo,x
    lda ram_x_hi,x
    adc #$00
    sta ram_x_hi,x
    lda ram_y_frac,x
    clc
    adc captor_motion + 66,y
    sta ram_y_frac,x
    lda ram_y_lo,x
    adc captor_motion + 42,y
    sta ram_y_lo,x
    lda ram_y_hi,x
    adc #$00
    sta ram_y_hi,x
    lda #CONTACT_MODE_SEPARATE
    jsr test_player_contact
    bcc @restore_captor_xy
    ldy zp_local0 + 5
    tya
    sta ram_captured_player,x
    lda #$00
    sta ram_actor_phase,y
    sta a:zp_player_flags,y
    lda #STATE_CAPTURED
    sta ram_actor_state,y
    lda #STATE_CAPTOR_HOLDING
    sta ram_actor_state,x
    lda ram_x_lo,x
    sta ram_capture_target_x_lo,y
    lda ram_x_hi,x
    sta ram_capture_target_x_hi,y
    lda ram_y_lo,x
    sta ram_capture_target_y_lo,y
    lda ram_y_hi,x
    sta ram_capture_target_y_hi,y
    lda #SFX_CAPTURE
    sta zp_sound_requests + 3
    jsr restore_actor_xy
    jmp draw_captor_alt_body
@restore_captor_xy:
    jsr restore_actor_xy

; Advances captor path by 6-step legs on its frame cadence, then falls into draw_captor_alt_body.
draw_captor_body:
    lda #$01
    ldy ram_x_subtract,x
    beq @test_captor_step_cadence
    cpy #PATH_POS_Y
    bcs @test_captor_step_cadence
    lda #$03
@test_captor_step_cadence:
    sta zp_arg0 + 1
    lda zp_frame_counter
    and zp_arg0 + 1
    sta zp_arg0
    txa
    and zp_arg0 + 1
    cmp zp_arg0
    bne draw_captor_alt_body
    lda #$06
    jsr step_actor_path

; Selects forward or reversed captor sprite frame from leg direction and phase and queues actor draw.
draw_captor_alt_body:
    lda #$01
    sta ram_draw_param,x
    ldy ram_x_subtract,x
    beq @use_direct_phase
    cpy #PATH_POS_Y
    bcs @use_direct_phase
    lda #$05
    sec
    sbc ram_actor_phase,x
    jmp @pick_captor_sprite
@use_direct_phase:
    lda ram_actor_phase,x
@pick_captor_sprite:
    tay
    lda ram_x_subtract,x
    cmp #PATH_NEG_Y
    beq @draw_reverse_captor
    cmp #PATH_POS_Y
    beq @draw_reverse_captor
    lda path_forward_frames,y
    jmp queue_actor_draw
@draw_reverse_captor:
    lda path_reverse_frames,y
    jmp queue_actor_draw

path_forward_frames:  .byte $13, $14, $15, $16, $33, $34

path_reverse_frames:  .byte $2C, $2D, $2E, $2F, $35, $36

; Steps actor X along an A-frame path leg, applying 8-unit cell shifts and reading the next sequence leg.
; In: A, X, zp_rng_state+1
; Out: A, Y, C, Z, N, zp_arg0
; Clobbers: V, zp_bank_shadow, zp_bank_target_lo, zp_arg0+1
step_actor_path:
    sta zp_arg0
    lda #$01
    sta ram_draw_param,x
    lda #$00
    sta ram_vx_frac,x
    sta ram_vy_frac,x
    lda #$08
    sta ram_vx_int,x
    sta ram_vy_int,x
    ldy ram_x_subtract,x
    beq @fetch_next_leg
    inc ram_actor_phase,x
    lda ram_actor_state,x
    cmp #STATE_PATH_MOVER
    bne @check_leg_complete
    lda ram_actor_aux,x
    cmp #$FF
    bne @check_leg_complete
    inc ram_actor_phase,x
@check_leg_complete:
    lda ram_actor_phase,x
    cmp zp_arg0
    bcc @step_path_done
    lda #$00
    sta ram_actor_phase,x
    lda ram_actor_state,x
    cmp #STATE_CAPTOR
    beq @finish_captor_leg
    cpy #PATH_NEG_X
    beq @step_mover_neg_x
    cpy #PATH_NEG_Y
    beq @step_mover_neg_y
    jmp @fetch_next_leg
@step_mover_neg_y:
    jsr subtract_y_speed
    jmp @fetch_next_leg
@step_mover_neg_x:
    jsr subtract_x_speed
    jmp @fetch_next_leg
@finish_captor_leg:
    dey
    beq @fetch_next_leg
    dey
    beq @fetch_next_leg
    dey
    beq @step_captor_pos_y
    jsr add_x_speed
    jmp @fetch_next_leg
@step_captor_pos_y:
    jsr add_y_speed
@fetch_next_leg:
    lda #<export_read_actor_sequence
    ldy #BANK_COURSE
    jsr bank_call
    lda zp_arg0
    sta ram_x_subtract,x
    ldy ram_actor_state,x
    cpy #STATE_CAPTOR
    beq @start_captor_leg
    cmp #PATH_POS_X
    beq @start_mover_pos_x
    cmp #PATH_POS_Y
    beq @start_mover_pos_y
    rts
@start_mover_pos_y:
    jmp add_y_speed
@start_mover_pos_x:
    jmp add_x_speed
@start_captor_leg:
    cmp #PATH_NEG_X
    beq @start_captor_neg_x
    cmp #PATH_NEG_Y
    bne @step_path_done
    jmp subtract_y_speed
@start_captor_neg_x:
    jmp subtract_x_speed
@step_path_done:
    rts

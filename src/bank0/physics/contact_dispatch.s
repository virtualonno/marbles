; Bank 0: Surface response words, bonuses, finish, action zones.

; Tests landing overlap (mode $FE); on hit, forces player into STATE_RESPAWN and flags actor aux $FF.
; In: X, zp_frame_counter, zp_local0+2, zp_local0+5, zp_actor_index, zp_player_phase, zp_player_animation
; Out: A, C, Z, N, zp_contact_mode
; Clobbers: X, Y, V, zp_arg0, zp_arg0+1, zp_local0+2, zp_local0+3, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte, zp_pad_shift_p1
respawn_player_on_landing_hit:
    lda #CONTACT_MODE_LETHAL_HIT
    jsr test_player_contact
    bcc @no_landing_hit
    ldy zp_local0 + 5
    lda #STATE_RESPAWN
    sta ram_actor_state,y
    lda #$FF
    sta ram_actor_aux,x
@no_landing_hit:
    rts

; Reflects actor at a wall cell edge if ungated, lowering grounded Z by 4 (A=0) or returning A=1 airborne.
reflect_on_zero_height_wall:
    lda zp_wall_response_gate
    bne @wall_gated_out
    jsr sound_and_reflect_at_cell_edge
    cpx #FIRST_SPAWN_SLOT
    bcs @lower_wall_z
    lda zp_player_grounded,x
    beq @airborne_wall_hit
@lower_wall_z:
    lda ram_z_lo,x
    sec
    sbc #$04
    sta ram_z_lo,x
    lda ram_z_hi,x
    sbc #$00
    sta ram_z_hi,x
    lda #$00
    rts
@airborne_wall_hit:
    lda #$01
    rts
@wall_gated_out:
    rts

; Probes Bank 1 course terrain in full mode, dispatching surface contact (A=0) or wall reflection.
probe_and_dispatch_contact:
    lda #PROBE_MODE_FULL_CONTACT
    sta ram_contact_handler,x
    sta zp_probe_mode
    lda #<export_probe_course_surface
    ldy #BANK_COLLISION
    jsr bank_call
    lda zp_surface_result
    bne reflect_on_zero_height_wall
    jsr dispatch_contact
    lda #$00
    rts

; Dispatches actor X's non-negative ram_contact_handler through contact_handlers, skipping if < 0.
; In: X
; Out: none
; Clobbers: A, Y, C, Z, N, zp_dispatch_lo, zp_dispatch_hi
dispatch_contact:
    ldy ram_contact_handler,x
    bmi contact_dispatch_done
    tya

; Jumps indirectly to contact_handlers[A] for surface contact response code A.
dispatch_contact_code:
    asl a
    tay
    lda contact_handlers,y
    sta zp_dispatch_lo
    lda contact_handlers + 1,y
    sta zp_dispatch_hi
    jmp (zp_dispatch_lo)

; Early return exit for dispatch_contact when ram_contact_handler is negative.
contact_dispatch_done:
    rts

contact_handlers:  .word slope_positive_xy_unbraked, slope_positive_x_shallow, slope_positive_y_shallow, apply_flat_drag
    .word slope_positive_x_strong, slope_negative_x_weak, slope_negative_x_strong, slope_positive_y_strong
    .word slope_negative_y_weak, slope_negative_y_strong, slope_positive_xy_strong, slope_positive_xy_weak
    .word slope_negative_x_positive_y_weak, slope_negative_x_positive_y_strong, dispatch_secondary_contact
    .word dispatch_secondary_contact, apply_flat_drag, select_phase_slope_or_flat, select_phase_slope_or_flat
    .word apply_flat_drag, apply_flat_drag, slope_positive_x_shallow, ignore_surface_contact
    .word dispatch_secondary_contact, dispatch_secondary_contact, dispatch_secondary_contact
    .word finish_positive_x_steep, finish_positive_x_shallow, finish_flat, finish_negative_x_shallow
    .word finish_negative_x_steep, slope_positive_x_strong, slope_positive_y_strong, slope_positive_y_strong
    .word slope_positive_y_shallow, slope_positive_y_strong, slope_positive_y_strong, slope_positive_y_strong
    .word contact_push_negative_y_brake_x, contact_push_negative_x_brake_y, contact_use_flat_drag
    .word slope_positive_x_strong, slope_positive_x_strong, slope_positive_y_strong, slope_positive_x_strong
    .word slope_positive_x_strong, slope_positive_x_strong, slope_positive_x_strong, slope_positive_x_shallow
    .word slope_positive_x_strong, award_surface_bonus_3000, award_surface_bonus_4000, award_surface_bonus_5000
    .word award_surface_bonus_6000, apply_flat_drag, apply_flat_drag, slope_negative_y_weak
    .word slope_positive_y_strong, slope_positive_x_strong, apply_flat_drag, apply_four_unit_drag
    .word apply_profile_drag, start_stationary_axes, slope_positive_y_shallow, slope_positive_x_shallow
    .word slope_negative_x_strong, slope_positive_y_shallow, apply_flat_drag, apply_flat_drag
    .word slope_negative_y_weak, slope_negative_y_strong, apply_flat_drag, apply_flat_drag
    .word ignore_surface_contact, ignore_surface_contact, ignore_surface_contact, ignore_surface_contact
    .word ignore_surface_contact, ignore_surface_contact, ignore_surface_contact, ignore_surface_contact

; Nudges any zero-velocity X or Y axis of actor X by $08 fractional speed (anti-stall surface).
start_stationary_axes:
    lda ram_vx_frac,x
    ora ram_vx_int,x
    bne @check_y_stopped
    lda #$08
    jsr increase_x_speed
@check_y_stopped:
    lda ram_vy_frac,x
    ora ram_vy_int,x
    bne @y_already_moving
    lda #$08
    jmp increase_y_speed
@y_already_moving:
    rts

; Sets zp_player_timer from sub-cell Y ripple table and brakes actor X by 2 (X) and 4 (Y) unless on ice.
apply_profile_drag:
    lda ram_y_lo,x
    and #$07
    tay
    lda drag_y_offsets,y
    sta zp_player_timer,x
    lda #$02
    ldy #$04
    jmp apply_silly_or_normal_slope_accel

drag_y_offsets:  .byte $00, $01, $02, $03, $00, $00, $01, $02

; Applies 4-unit X and Y surface drag via apply_silly_or_normal_slope_accel (skipped on ice).
apply_four_unit_drag:
    lda #$04
    tay
    jmp apply_silly_or_normal_slope_accel

; Surface contact handler awarding one-shot airborne bonus EVENT_SCORE_3000 via latch_airborne_surface_bonus.
award_surface_bonus_3000:
    ldy #EVENT_SCORE_3000
    bne latch_airborne_surface_bonus

; Surface contact handler awarding one-shot airborne bonus EVENT_SCORE_4000 via latch_airborne_surface_bonus.
award_surface_bonus_4000:
    ldy #EVENT_SCORE_4000
    bne latch_airborne_surface_bonus

; Surface contact handler awarding one-shot airborne bonus EVENT_SCORE_5000 via latch_airborne_surface_bonus.
award_surface_bonus_5000:
    ldy #EVENT_SCORE_5000
    bne latch_airborne_surface_bonus

; Surface contact handler awarding one-shot airborne bonus EVENT_SCORE_6000, falling into latch_airborne_surface_bonus.
award_surface_bonus_6000:
    ldy #EVENT_SCORE_6000

; Latches one-shot landing bonus event Y if airborne (clearing airborne ticks), then applies flat drag.
latch_airborne_surface_bonus:
    lda zp_player_grounded,x
    bne @apply_zone_drag
    lda zp_surface_bonus_latched,x
    bne @apply_zone_drag
    sta zp_airborne_ticks,x
    inc zp_surface_bonus_latched,x
    jsr apply_score_or_time_event
@apply_zone_drag:
    jmp apply_flat_drag

; Contact-table trampoline forwarding directly to apply_flat_drag.
contact_use_flat_drag:
    jmp apply_flat_drag

; Applies $08 negative-X slope acceleration and $08 Y braking to actor X.
contact_push_negative_x_brake_y:
    lda #$08
    jsr slope_accelerate_negative_x
    lda #$08
    jmp brake_y

; Applies $08 negative-Y slope acceleration and $08 X braking to actor X.
contact_push_negative_y_brake_x:
    lda #$08
    jsr slope_accelerate_negative_y
    lda #$08
    jmp brake_x

; Finish-line handler applying -$08 X push, finish braking/completion, and strong negative-X slope.
finish_negative_x_steep:
    lda #$08
    jsr accelerate_negative_x
    jsr brake_y_and_finish
    jmp slope_negative_x_strong

; Finish-line handler applying -$04 X push, finish braking/completion, and weak negative-X slope.
finish_negative_x_shallow:
    lda #$04
    jsr accelerate_negative_x
    jsr brake_y_and_finish
    jmp slope_negative_x_weak

; Flat finish-zone handler braking cross-axis speed, completing player finish, and applying flat drag.
finish_flat:
    lda zp_course
    beq @practice_finish_flat
    lda #$06
    jsr brake_y
    jsr align_finish_direction
    jmp apply_flat_drag
@practice_finish_flat:
    lda #$02
    jsr brake_x
    jmp brake_y_and_finish

; Finish-line handler applying +$04 X push, finish braking/completion, and shallow positive-X slope.
finish_positive_x_shallow:
    lda #$04
    jsr accelerate_positive_x
    jsr brake_y_and_finish
    jmp slope_positive_x_shallow

; Finish-line handler applying +$08 X push, finish braking/completion, and strong positive-X slope.
finish_positive_x_steep:
    lda #$08
    jsr accelerate_positive_x
    jsr brake_y_and_finish
    jmp slope_positive_x_strong

; Brakes actor X's Y speed by $08 before falling into align_finish_direction.
; In: X, zp_course, zp_actor_index, zp_p1_time, zp_racing, zp_in_game
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: X, Y, zp_arg0+1, zp_course_phase, zp_sound_requests+2, zp_race_flag
brake_y_and_finish:
    lda #$08
    jsr brake_y

; Aligns finish-chute motion to +Y (Practice) or +X (other courses), brakes by $03, and finishes player.
; In: X, zp_course, zp_actor_index, zp_p1_time, zp_racing, zp_in_game
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: X, Y, zp_arg0+1, zp_course_phase, zp_sound_requests+2, zp_race_flag
align_finish_direction:
    lda zp_course
    bne @align_course_x
    lda ram_y_subtract,x
    beq @brake_practice_y
    dec ram_y_subtract,x
@brake_practice_y:
    lda #$03
    jsr brake_y
    jmp finish_player
@align_course_x:
    lda ram_x_subtract,x
    beq @brake_course_x
    dec ram_x_subtract,x
@brake_course_x:
    lda #$03
    jsr brake_x

; Marks player X finished, sets chute coast speed and SFX, and awards course bonus or 2P winner flag.
finish_player:
    lda zp_racing,x
    beq @already_finished
    dec zp_racing,x
    lda zp_course
    beq @set_practice_coast
    lda #$01
    sta ram_vx_int,x
    lda #$40
    sta ram_vx_frac,x
    jmp @trigger_finish_sfx
@set_practice_coast:
    lda #$01
    sta ram_vy_int,x
    bne @trigger_finish_sfx
    lda #$40
    sta ram_vy_frac,x
@trigger_finish_sfx:
    .assert (SFX_FINISH_P1 | 2) = SFX_FINISH_P2, error, "P2 finish SFX bit-trick"
    txa
    asl a
    ora #SFX_FINISH_P1
    sta zp_sound_requests + 2
    ldx zp_actor_index
    txa
    eor #$01
    tay
    lda a:zp_in_game,y
    beq @award_first_finisher
    lda a:zp_racing,y
    beq @queue_winner_bonus
@award_first_finisher:
    .assert EVENT_SCORE_1000 = COURSE_PRACTICE && EVENT_SCORE_6000 = COURSE_ULTIMATE, error, "course finish bonus IDs must match COURSE_*"
    ldy zp_course
    jsr apply_score_or_time_event
    txa
    ora #$02
    sta zp_course_phase
@already_finished:
    rts
@queue_winner_bonus:
    tya
    ora #OVERLAY_EXTRA_TIME_L
    sta zp_race_flag
    rts

; Mirrors screen-Y page byte A across $80 on COURSE_SILLY so bit 7 consistently reflects onscreen side.
; In: A, zp_course
; Out: A, C, Z, N
; Clobbers: none
adjust_silly_screen_sign:
    pha
    lda zp_course
    cmp #COURSE_SILLY
    bne @keep_normal_page
    pla
    bpl @mirror_to_below
    cmp #$80
    beq @keep_onscreen_page
    lda #$7F
    rts
@mirror_to_below:
    lda #$81
    rts
@keep_onscreen_page:
    lda #$80
    rts
@keep_normal_page:
    pla
    rts

; Tests Aerial jump-boost gates on page (2,2) and speed >= 0.5; returns Carry clear when triggered.
; In: X
; Out: A, C, Z, N
; Clobbers: none
test_aerial_action_zone:
    lda ram_x_hi,x
    cmp #$02
    bne action_zone_miss
    cmp ram_y_hi,x
    bne action_zone_miss
    lda ram_x_lo,x
    cmp #$30
    bcc action_zone_miss
    cmp #$34
    bcc @test_first_aerial_gate
    cmp #$A0
    bcc action_zone_miss
    cmp #$B0
    bcs action_zone_miss
    lda ram_vy_int,x
    bne action_zone_triggered
    lda ram_vy_frac,x
    bpl action_zone_miss
    lda ram_y_lo,x
    cmp #$78
    bcc action_zone_miss
    cmp #$7C
    bcs action_zone_miss
    bcc action_zone_triggered
@test_first_aerial_gate:
    lda ram_y_lo,x
    cmp #$20
    bcc action_zone_miss
    cmp #$38
    bcs action_zone_miss
    lda ram_vx_int,x
    bne action_zone_triggered
    lda ram_vx_frac,x
    bpl action_zone_miss

; Returns Carry clear to indicate an active course action-zone jump trigger.
action_zone_triggered:
    clc
    rts

; Returns Carry set to indicate no course action-zone jump trigger.
action_zone_miss:
    sec
    rts

; Clamps speed in Practice chute/lip zones (page 1,1) and returns Carry clear at the [$F0,$F4) jump gate.
; In: X
; Out: A, C, Z, N
; Clobbers: none
test_practice_action_zone:
    lda ram_x_hi,x
    cmp #$01
    bne action_zone_miss
    cmp ram_y_hi,x
    bne action_zone_miss
    lda ram_x_lo,x
    cmp #$98
    bcc action_zone_miss
    cmp #$A4
    bcc @test_upper_chute
    cmp #$D0
    bcc action_zone_miss
    cmp #$F0
    bcc @test_lower_lip
    cmp #$F4
    bcs action_zone_miss
    lda ram_y_lo,x
    cmp #$A8
    bcc action_zone_miss
    cmp #$C0
    bcs action_zone_miss
    lda ram_vx_int,x
    bne action_zone_triggered
    lda ram_vy_frac,x
    bpl action_zone_miss
    bmi action_zone_triggered
@test_upper_chute:
    lda ram_y_lo,x
    cmp #$38
    bcc action_zone_miss
    cmp #$5C
    bcs action_zone_miss
    lda ram_vx_int,x
    bne @cap_chute_vx
    lda ram_vx_frac,x
    cmp #$40
    bcc @check_chute_vy
@cap_chute_vx:
    lda #$00
    sta ram_vx_int,x
    lda #$3F
    sta ram_vx_frac,x
    jmp @check_chute_vy
@test_lower_lip:
    lda ram_y_lo,x
    cmp #$A8
    bcs action_zone_miss
    cmp #$A4
    bcc action_zone_miss
@check_chute_vy:
    lda ram_vy_int,x
    bne @cap_chute_vy
    lda ram_vy_frac,x
    bpl action_zone_miss
@cap_chute_vy:
    lda #$00
    sta ram_vy_int,x
    lda #$7F
    sta ram_vy_frac,x
    sec
    rts

; Tests Ultimate jump gate (page 0,0, X $A8..$AB, Y $88..$97, Z < $18); returns Carry clear on hit.
; In: X
; Out: A, C, Z, N
; Clobbers: none
test_ultimate_action_zone:
    lda ram_x_hi,x
    bne @ultimate_zone_miss
    lda ram_x_lo,x
    cmp #$A8
    bcc @ultimate_zone_miss
    cmp #$AC
    bcs @ultimate_zone_miss
    lda ram_y_hi,x
    bne @ultimate_zone_miss
    lda ram_y_lo,x
    cmp #$88
    bcc @ultimate_zone_miss
    cmp #$98
    bcs @ultimate_zone_miss
    lda ram_z_lo,x
    cmp #$18
    bcs @ultimate_zone_miss
    clc
    rts
@ultimate_zone_miss:
    sec
    rts

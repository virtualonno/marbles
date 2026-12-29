; Bank 0: Respawn, damage, finish, player and marble mover control, press tests.

; Places active player X at its checkpoint (capping respawn count at RESULTS_BONUS_BASE) and begins reentry wait.
respawn_player:
    lda zp_in_game,x
    beq check_players_remaining
    lda ram_respawn_count,x
    cmp #RESULTS_BONUS_BASE ; Cap deaths at 20 so results bonus (20 - respawns + time) never underflows
    beq @place_at_checkpoint
    inc ram_respawn_count,x
@place_at_checkpoint:
    lda #<export_place_at_checkpoint
    ldy #BANK_COLLISION
    jsr bank_call

; Starts STATE_REENTRY_WAIT with randomized timers if clear, or defers to offscreen reentry on overlap.
respawn_check_overlap:
    jsr test_other_player_overlap
    bcc @begin_reentry_wait
    jmp enter_offscreen_delay_state
@begin_reentry_wait:
    lda #STATE_REENTRY_WAIT
    sta ram_actor_state,x
    jsr next_random
    and #$1F
    clc
    adc #$30
    sta ram_respawn_timer_x,x
    clc
    adc #$08
    sta ram_respawn_timer_y,x

; Returns after arming player reentry wait or confirming another player remains in game.
respawn_done:
    rts

; Returns to show_title_screen if no active players remain in game, else exits via respawn_done.
check_players_remaining:
    lda zp_two_player
    bne @check_either_player
    jmp show_title_screen
@check_either_player:
    lda zp_in_game
    ora zp_in_game + 1
    bne respawn_done
    jmp show_title_screen

; Steps shatter-debris animation every 4 frames up to phase $1B, then transitions to STATE_RESPAWN.
update_shatter_debris:
    txa
    ora #$02
    sta zp_oam_attr
    inc ram_actor_aux,x
    lda zp_frame_counter
    and #$03
    tay
    txa
    cmp phase_player_order,y
    beq @advance_debris_phase
    lda ram_actor_phase,x
    jmp draw_shatter_debris_frame
@advance_debris_phase:
    inc ram_actor_phase,x
    lda ram_actor_phase,x
    cmp #SHATTER_DEBRIS_END
    bne draw_shatter_debris_frame

; Switches actor X to STATE_RESPAWN (adding a brief PAL delay pass on EU builds).
enter_respawn_state:
    lda #STATE_RESPAWN
    sta ram_actor_state,x
.ifdef VERSION_EU
    ldx #$C8
    ldy #$03
    jmp delay_xy_passes
.else
    rts
.endif
; Queues shatter-debris drawing from phase_draw_ids[A>>2], offset by 2*slot for P1/P2 when nonzero.
draw_shatter_debris_frame:
    lsr a
    lsr a
    tay
    lda phase_draw_ids,y
    beq @queue_debris_draw
    clc
    adc zp_actor_index
    adc zp_actor_index
@queue_debris_draw:
    jmp queue_actor_draw

phase_draw_ids:  .byte $0F, $10, $10, $10, $10, $00, $00, $00, $00

; Animates 10-phase shatter fall, probing terrain for respawn clamp before entering STATE_SHATTER_DEBRIS.
update_shatter_fall:
    lda zp_frame_counter
    and #$03
    tay
    txa
    cmp phase_player_order,y
    bne @select_shatter_frame
    inc ram_actor_phase,x
@select_shatter_frame:
    txa
    ora #$02
    sta zp_oam_attr
    sec
    sbc #$01
    ldy ram_actor_phase,x
    cpy #$08
    bcc @check_shatter_end
    clc
    adc #$07
@check_shatter_end:
    cpy #$0A
    bne @draw_and_probe_fall
    inc ram_actor_state,x
    lda #$00
    sta ram_actor_phase,x
    sta ram_actor_aux,x
    jmp draw_shatter_debris_frame
@draw_and_probe_fall:
    jsr queue_actor_draw
    jsr probe_and_dispatch_contact
    lda ram_probe_continue_fall
    bne @keep_falling
    lda #STATE_RESPAWN
    sta ram_actor_state,x
@keep_falling:
    rts

phase_player_order:  .byte $00, $FF, $01, $FF

; Unreachable routine (no callers): subtracts A from actor slot Y's 16-bit Z height and resets ram_actor_phase[Y].
; In: A, Y
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
unused_subtract_slot_height:
    sta zp_arg0
    lda ram_z_lo,y
    sec
    sbc zp_arg0
    sta ram_z_lo,y
    lda ram_z_hi,y
    sbc #$00
    sta ram_z_hi,y
    lda #$00
    sta ram_actor_phase,y
    rts

; Plays 24-frame $0A/$0B transition animation, then advances to STATE_MOVING_REENTRY/$0E or deactivates.
animate_then_advance_or_clear:
    lda #$03
    bne @store_draw_param
    txa
@store_draw_param:
    sta ram_draw_param,x
    inc ram_actor_phase,x
    lda ram_actor_phase,x
    cmp #$18
    bcc @draw_transition_frame
    lda #$00
    sta ram_actor_phase,x
    inc ram_actor_state,x
    ldy ram_actor_state,x
    cpy #$0E
    beq @state_transition_done
    cpy #STATE_MOVING_REENTRY
    beq @state_transition_done
    lda #STATE_INACTIVE
    sta ram_actor_state,x
@state_transition_done:
    rts
@draw_transition_frame:
    lsr a
    lsr a
    lsr a
    and #$01
    ora #$0A
    jmp queue_actor_draw

; Updates finish-line sprite Z (on Silly), palette flash when course finished, and 4-frame cycle $04..$07.
update_finish_sprite:
    lda zp_course
    cmp #COURSE_SILLY
    bne @select_finish_palette
    lda #$FC
    sta ram_z_lo,x
    lda #$7F
    sta ram_z_hi,x
@select_finish_palette:
    lda zp_course_phase
    bpl @store_finish_param
    lda zp_frame_counter
    and #$01
    ora #$02
@store_finish_param:
    sta ram_draw_param,x
    lda zp_frame_counter
    lsr a
    lsr a
    lsr a
    and #$03
    ora #$04
    jmp queue_actor_draw

; Bypasses controller axis input and jumps straight into integrate_marble_physics.
player_skip_input_to_physics:
.ifdef VERSION_US
    lda #$01
    lda #$01

; US branch trampoline directly to integrate_marble_physics.
player_branch_physics:
.endif
    jmp integrate_marble_physics
; RTS after tail jump
    rts

; Branch-extension jump to start_marble_shatter when player is out of game.
player_branch_shatter:
    jmp start_marble_shatter

; Branch-extension jump to draw_player_marble while the magic-wand timer freezes play.
player_branch_draw:
    jmp draw_player_marble

; Runs player marble gates (wand freeze, offscreen, ice/air, stun) before pad control and physics.
update_player_marble:
    lda ram_wand_timer
    bne player_branch_draw
    lda #$09
    sta zp_axis_accel
    lda zp_in_game,x
    beq player_branch_shatter
    txa
    asl a
    tay
    lda a:zp_p1_held,y
    sta zp_input_state
    lda ram_screen_y_hi,x
    jsr adjust_silly_screen_sign
    bmi @check_surface_traction
    jmp award_actor_offscreen_event
@check_surface_traction:
    lda zp_player_offset,x
    bne @check_control_gates
    jmp update_player_on_ice_or_air
@check_control_gates:
    lda zp_player_grounded,x
    beq player_skip_input_to_physics
    lda zp_racing,x
.ifdef VERSION_EU
    beq player_skip_input_to_physics
.else
    beq player_branch_physics
.endif
    lda zp_intro_scroll
.ifdef VERSION_EU
    bne player_skip_input_to_physics
.else
    bne player_branch_physics
.endif
    lda zp_player_flags,x
    cmp #$50
.ifdef VERSION_EU
    bcs player_skip_input_to_physics
.else
    bcs player_branch_physics
.endif
    lda zp_player_phase,x
.ifdef VERSION_EU
    beq player_skip_input_to_physics
.else
    beq player_branch_physics
.endif
    jmp apply_player_pad_axes

; Deactivates actor X and clears its ram_event_flags entry to $00 so it can respawn.
deactivate_actor_clear_flag:
    lda #$00
    beq deactivate_actor_with_flag

; Deactivates actor X and marks its ram_event_flags entry $FF (permanently consumed).
deactivate_actor:
    lda #$FF

; Stores A into actor X's ram_event_flags slot and sets ram_actor_state[X] = STATE_INACTIVE.
deactivate_actor_with_flag:
    ldy ram_actor_event_index,x
    sta ram_event_flags,y
    lda #STATE_INACTIVE
    sta ram_actor_state,x
    rts

; Updates enemy marble mover bounds, delay timer, 8-frame player/target steering, and acceleration.
update_marble_mover:
    lda ram_screen_y_hi,x
    bpl deactivate_actor
    ldy ram_actor_aux,x
    beq @tick_mover_delay
    cmp #$80
    bne deactivate_actor_clear_flag
@tick_mover_delay:
    lda ram_actor_delay,x
    beq @compute_mover_accel
    dec ram_actor_delay,x
@compute_mover_accel:
    lda #$0C
    clc
    adc zp_course
    sta zp_axis_accel
    lda zp_frame_counter
    and #$07
    bne @reuse_mover_heading
    ldy ram_actor_aux,x
    jsr direction_to_nearby_player
    bpl @save_mover_heading
    ldy ram_actor_aux,x
    jsr direction_to_course_target
@save_mover_heading:
    sta ram_actor_phase,x
    jmp accelerate_actor_axes
@reuse_mover_heading:
    lda ram_actor_phase,x
    jmp accelerate_actor_axes

; Maps player X's held D-pad bits via Bank 1 control layout and falls into accelerate_actor_axes.
apply_player_pad_axes:
    lda #<export_map_control_axes
    ldy #BANK_COLLISION
    jsr bank_call
    lda zp_arg0

; Applies zp_axis_accel along each axis set in mask A (+Y/+X/-Y/-X bits 0..3), then runs physics.
accelerate_actor_axes:
    lsr a
    pha
    bcc @test_positive_x_bit
    lda zp_axis_accel
    jsr accelerate_positive_y
@test_positive_x_bit:
    pla
    lsr a
    pha
    bcc @test_negative_y_bit
    lda zp_axis_accel
    jsr accelerate_positive_x
@test_negative_y_bit:
    pla
    lsr a
    pha
    bcc @test_negative_x_bit
    lda zp_axis_accel
    jsr accelerate_negative_y
@test_negative_x_bit:
    pla
    lsr a
    bcc integrate_marble_physics
    lda zp_axis_accel
    jsr accelerate_negative_x

; Steps marble gravity, XYZ integration, diagonal rebound, terrain probe, jump zones, tubes, and landings.
integrate_marble_physics:
    cpx #FIRST_SPAWN_SLOT
    bcs @use_grounded_gravity
    lda zp_player_grounded,x
    bne @use_grounded_gravity
    lda ram_z_subtract,x
    beq @apply_air_fall_gravity
    lda #$19
    jsr accelerate_positive_z
    lda ram_z_subtract,x
    bne @set_air_gravity_bias
    lda #$F0
    sta ram_vz_frac,x
    bne @set_air_gravity_bias
@apply_air_fall_gravity:
    lda #$0A
    jsr accelerate_positive_z
@set_air_gravity_bias:
    lda #$FD
    sta zp_floor_gap_min
    jmp @save_and_integrate
@use_grounded_gravity:
    lda #$04
    sta ram_vz_int,x
    lda #$00
    sta ram_vz_frac,x
    sta ram_z_subtract,x
    lda #$F8
    sta zp_floor_gap_min
@save_and_integrate:
    jsr save_actor_xy
    jsr integrate_xyz
    cpx #FIRST_SPAWN_SLOT
    bcc @check_player_boost_step
    lda zp_frame_counter
    and #$03
    bne @check_diagonal_rebound
    jsr integrate_xy
    jmp @check_diagonal_rebound
@check_player_boost_step:
    lda zp_input_state
    bpl @check_diagonal_rebound
    lda zp_player_phase,x
    beq @check_diagonal_rebound
    lda ram_action_step_timer,x
    bne @maybe_extra_xy_step
    lda zp_player_grounded,x
    beq @check_diagonal_rebound
@maybe_extra_xy_step:
    lda zp_frame_counter
    and #$01
    bne @check_diagonal_rebound
    jsr integrate_xy
@check_diagonal_rebound:
    lda ram_x_frac,x
    sec
    sbc ram_y_frac,x
    lda ram_x_lo,x
    sbc ram_y_lo,x
    sec
    sbc #$80
    cmp #$08
    bcc @rebound_and_probe
    cmp #$F9
    bcc @probe_surface_contact
    jsr swap_and_halve_rebound_speeds
    jmp @probe_surface_contact
@on_solid_landing:
    jmp @handle_surface_landing
@rebound_and_probe:
    jsr swap_and_halve_rebound_speeds
@probe_surface_contact:
    jsr probe_and_dispatch_contact
    beq @on_solid_landing
    cpx #FIRST_SPAWN_SLOT
    bcs @handle_no_surface_contact
    lda zp_player_grounded,x
    bne @handle_no_surface_contact
    jmp @continue_airborne_fall
@handle_no_surface_contact:
    cpx #FIRST_SPAWN_SLOT
    bcc @check_course_action_zone
    lda ram_actor_delay,x
    bne @default_fall_step
    lda ram_z_lo,x
    sec
    sbc #$04
    sta ram_z_lo,x
    lda ram_z_hi,x
    sbc #$00
    sta ram_z_hi,x
    jsr reflect_at_cell_edge
    jsr restore_actor_xy
    jmp draw_mover_marble
@check_course_action_zone:
    lda zp_course
    beq @test_practice_zone
    cmp #COURSE_AERIAL
    beq @test_aerial_zone
    cmp #COURSE_ULTIMATE
    beq @test_ultimate_zone
    bne @default_fall_step
@test_practice_zone:
    jsr test_practice_action_zone
    jmp @check_zone_result
@test_ultimate_zone:
    jsr test_ultimate_action_zone
    jmp @check_zone_result
@test_aerial_zone:
    jsr test_aerial_action_zone
@check_zone_result:
    bcs @default_fall_step
    txa
    asl a
    tay
    lda a:zp_p1_held,y
    bpl @default_fall_step
    lda #$20
    sta ram_action_step_timer,x
    lda #$01
    sta ram_z_subtract,x
    lda zp_course
    cmp #COURSE_ULTIMATE
    beq @set_zone_jump_step
    lda #$83
    sta zp_player_contact,x
@set_zone_jump_step:
    ldy #$80
    lda #$04
    bne @apply_drop_step
@default_fall_step:
    lda #$03
    ldy #$80
@apply_drop_step:
    sta zp_arg0
    sty zp_arg0 + 1
    lda ram_z_lo,x
    sec
    sbc zp_arg0
    sta ram_z_lo,x
    lda ram_z_hi,x
    sbc #$00
    sta ram_z_hi,x
    lda zp_arg0 + 1
    sta ram_vz_frac,x
    lda #$00
    sta ram_vz_int,x
    cpx #FIRST_SPAWN_SLOT
    bcs @mover_fell_off
    sta zp_airborne_ticks,x
    sta zp_player_grounded,x
@check_transfer_tube:
    lda #$00
    ldy ram_contact_handler,x
    cpy #$A8
    beq @enter_transfer_tube
    lda #$08
    cpy #$B6
    beq @enter_transfer_tube
    cpy #$B7
    bne @finish_physics
    lda #$10
@enter_transfer_tube:
    ldy zp_course
    cpy #COURSE_SILLY
    bcc @add_transfer_offset
    txa
    asl a
    asl a
    asl a
@add_transfer_offset:
    clc
    adc transfer_offsets,y
    sta zp_transfer_offset,x
    lda #$01
    sta zp_transfer_delay,x
    lda #STATE_TRANSFER_START
    sta ram_actor_state,x
    inc zp_player_grounded,x
    lda #SFX_TRANSFER
    sta zp_sound_requests + 2
    jmp finish_marble_update
@mover_fell_off:
    jsr queue_impact_pair
    lda #STATE_FALLOUT_A
    sta ram_actor_state,x
    lda #$00
    sta ram_actor_phase,x
    ldy #EVENT_SCORE_1000
    ldx #$00
    lda zp_in_game
    beq @score_p2
    jsr apply_score_or_time_event
@score_p2:
    ldy #EVENT_SCORE_1000
    inx
    lda zp_in_game + 1
    beq @score_done
    jsr apply_score_or_time_event
@score_done:
    ldx zp_actor_index
@finish_physics:
    jmp finish_marble_update
@continue_airborne_fall:
    cpx #FIRST_SPAWN_SLOT
    bcs @check_ultimate_tube
    inc zp_airborne_ticks,x
    bne @check_fall_impact_sfx
    dec zp_airborne_ticks,x
@check_fall_impact_sfx:
    lda zp_airborne_ticks,x
    cmp #$08
    bne @check_ultimate_tube
    jsr queue_impact_pair
@check_ultimate_tube:
    lda zp_course
    cmp #COURSE_ULTIMATE
    beq @recheck_ultimate_tube
    jmp finish_marble_update
@recheck_ultimate_tube:
    jmp @check_transfer_tube
@handle_surface_landing:
    cpx #FIRST_SPAWN_SLOT
    bcs check_aerial_catapult
    lda zp_player_grounded,x
    bne check_aerial_catapult
    lda #$01
    sta zp_player_grounded,x
    lda zp_airborne_ticks,x
    cmp #SHATTER_FALL_TICKS
    bcc apply_landing_dizzy
    lda zp_player_contact,x
    and #$7F
    cmp #$03
    beq handle_hard_landing_launch

; Transitions player X to STATE_SHATTER_FALL (clearing phase and dizzy flags) and queues draw.
start_marble_shatter:
    lda #$00
    sta ram_actor_phase,x
    sta zp_player_flags,x
    lda #STATE_SHATTER_FALL
    sta ram_actor_state,x
.ifdef VERSION_EU
    txa
    pha
    ldx #$96
    jsr delay_one_pass
    pla
    tax
.endif
    jmp finish_marble_update

; Resolves special hard landing (shattering if high Z, else launching on page 0 with +$19 dizzy stun).
handle_hard_landing_launch:
    lda zp_player_contact,x
    bpl @apply_launch_impulse
    lda ram_z_lo,x
    cmp #$80
    beq @apply_launch_impulse
    cmp #$54
    bcc @apply_launch_impulse
    cmp #$75
    bcs start_marble_shatter
@apply_launch_impulse:
    inc zp_player_contact,x
    lda ram_x_hi,x
    bne @set_hard_landing_dizzy
    lda #$00
    sta ram_vx_frac,x
    sta ram_vy_frac,x
    lda launch_velocity_x,x
    sta ram_vx_int,x
    lda launch_velocity_y,x
    sta ram_vy_int,x
@set_hard_landing_dizzy:
    lda #HARD_LANDING_DIZZY_BONUS

; Applies A+LANDING_DIZZY_BASE dizzy stun ticks and SFX_BOUNCE on player landing, falling into check_aerial_catapult.
apply_landing_dizzy:
    clc
    adc #LANDING_DIZZY_BASE
    sta zp_player_flags,x
    lda #SFX_BOUNCE
    sta zp_sound_requests + 3

; Launches player X upward (vz=-3.25) with sub-cell X/Y kick when standing on a firing Aerial catapult.
check_aerial_catapult:
    cpx #FIRST_SPAWN_SLOT
    bcs finish_marble_update
    ldy zp_surface_control,x
    bmi finish_marble_update
    lda ram_aerial_cell_phase,y
    cmp #$01
    bne finish_marble_update
    lda #$01
    sta ram_z_subtract,x
    lda #$03
    sta ram_vz_int,x
    lda #$40
    sta ram_vz_frac,x
    lda #$00
    sta zp_player_grounded,x
    sta ram_vx_int,x
    sta ram_vy_int,x
    lda ram_x_lo,x
    and #$07
    tay
    lda impulse_speeds,y
    sta ram_vx_frac,x
    lda impulse_directions,y
    sta ram_x_subtract,x
    lda ram_y_lo,x
    and #$07
    tay
    lda impulse_speeds,y
    sta ram_vy_frac,x
    lda impulse_directions,y
    sta ram_y_subtract,x
    lda #$83
    sta zp_player_contact,x

; Routes marble draw finalization to draw_mover_marble (X>=2) or draw_player_marble (X<2).
finish_marble_update:
    cpx #FIRST_SPAWN_SLOT
    bcs draw_mover_marble

; Queues normal or dizzy player marble drawing and ticks down zp_player_flags synced to contact cadence.
draw_player_marble:
    txa
    ora #$02
    sta ram_draw_param,x
    txa
    clc
    adc #$01
    ldy zp_player_flags,x
    bne @draw_dizzy_marble
    jmp queue_actor_draw
@draw_dizzy_marble:
    clc
    adc #$07
    jsr queue_actor_draw
    dec zp_player_flags,x
    bne @player_draw_done
    lda zp_frame_counter
    and #$03
    tay
    txa
    cmp contact_player_schedule,y
    beq @player_draw_done
    inc zp_player_flags,x
@player_draw_done:
    rts

; Tests mover-vs-player collision (setting delay and SFX), sets pattern $32, and queues mover draw $44.
draw_mover_marble:
    lda #$01
    sta ram_draw_param,x
    lda #CONTACT_MODE_BOUNCE_DOUBLE
    jsr test_player_contact
    bcc @queue_mover_draw
    lda #$10
    sta ram_actor_delay,x
    lda #SFX_COLLISION
    sta zp_sound_requests + 3
@queue_mover_draw:
    lda #$32
    sta ram_pattern_1840_index
    lda #$44
    jmp queue_actor_draw

; Probes 3 cells of a moving press footprint, crushing centered mid-cell hits or applying $50 edge pushes.
; In: X, V, zp_frame_counter, zp_arg0, zp_arg0+1, zp_local0+2, zp_local0+5, zp_actor_index, zp_player_phase, zp_player_animation
; Out: A, C, Z, N, V, zp_arg0, zp_contact_mode
; Clobbers: X, Y, zp_arg0+1, zp_local0+2, zp_local0+3, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte, zp_pad_shift_p1, zp_sound_requests+1
test_press_footprint:
    jsr test_scaled_player_contact
    bcc @probe_mid_cell
    lda #$00
@apply_press_push:
    php
    lda ram_actor_aux,x
    cmp #$04
    bcc @apply_y_press_push
    ldx zp_local0 + 5
    jsr apply_press_y_impulse
    lda #$50
    plp
    beq @push_x_press_neg
    bmi @push_x_press_pos
    jmp increase_x_speed
@push_x_press_neg:
    jmp accelerate_negative_x
@push_x_press_pos:
    jmp accelerate_positive_x
@apply_y_press_push:
    ldx zp_local0 + 5
    jsr apply_press_x_impulse
    lda #$50
    plp
    beq @push_y_press_neg
    bmi @push_y_press_pos
    jmp increase_y_speed
@push_y_press_neg:
    jmp accelerate_negative_y
@push_y_press_pos:
    jmp accelerate_positive_y
@probe_mid_cell:
    jsr shift_press_probe_back
    jsr test_scaled_player_contact
    bcc @probe_rear_cell
    lda ram_actor_aux,x
    cmp #$04
    bcc @check_y_press_crush
    ldx zp_local0 + 5
    ldy #(OAM_FLIP_H | OAM_PAL_2)
    lda zp_arg0 + 1
    cmp #$04
    bcc @crush_player
@push_mid_edge:
    lda #$01
    bne @apply_press_push
@check_y_press_crush:
    ldx zp_local0 + 5
    ldy #OAM_PAL_2
    lda zp_arg0
    cmp #$04
    bcs @push_mid_edge
@crush_player:
    tya
    sta ram_actor_aux,x
    .assert STATE_MOVING_PRESS + 1 = STATE_CRUSHED, error, "moving press->crushed state order"
    lda #STATE_CRUSHED
    sta ram_actor_state,x
    lda #$05
    sta ram_actor_phase,x
    lda #$00
    sta ram_x_subtract,x
.ifdef VERSION_EU
@press_probe_done:
.endif
    rts
@probe_rear_cell:
    jsr shift_press_probe_back
    jsr test_scaled_player_contact
    bcc @press_probe_done
    lda #$FF
    jmp @apply_press_push
.ifdef VERSION_US
@press_probe_done:
    rts
.endif

; Shifts moving-press probe position back 8 units along X (aux>=4) or Y (aux<4).
; In: X
; Out: A, C, Z, N, V, zp_arg0
; Clobbers: none
shift_press_probe_back:
    lda ram_actor_aux,x
    cmp #$04
    bcc @shift_probe_y
    lda #$08
    jmp subtract_from_actor_x
@shift_probe_y:
    lda #$08
    jmp subtract_from_actor_y

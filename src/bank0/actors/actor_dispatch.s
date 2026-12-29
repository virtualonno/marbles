; Bank 0: Slot loop, projection, state words, press/crush and transfer handlers.

; Runs all 8 actor state handlers, odd-frame PvP collision, camera scrolling, and actor projection.
update_actor_slots:
    lda #$FF
    sta zp_draw_last
    sta zp_deferred_draw_slot
    ldx #OBJECT_SLOT_COUNT - 1
@slot_loop:
    lda ram_actor_state,x
    beq @next_slot
    stx zp_actor_index
    asl a
    tay
    lda actor_handlers - 2,y
    sta zp_dispatch_lo
    lda actor_handlers - 1,y
    jsr dispatch_via_scratch
    ldx zp_actor_index
@next_slot:
    dex
    bpl @slot_loop
    lda ram_wand_timer
    beq @check_pvp_collision
.ifdef VERSION_EU
    jmp @save_screen_y_coords
.else
    jmp @project_actors
.endif
@check_pvp_collision:
    lda zp_frame_counter
    and #$01
    beq @save_screen_y_coords
    lda ram_actor_state
    cmp #STATE_PLAYER
    bne @save_screen_y_coords
    lda ram_actor_state + 1
    cmp #STATE_PLAYER
    bne @save_screen_y_coords
    ldx #$00
    ldy #$01
    jsr collide_actor_pair
    bcc @save_screen_y_coords
    lda #SFX_COLLISION
    sta zp_sound_requests + 3
@save_screen_y_coords:
    lda ram_screen_y
    pha
    lda ram_screen_y_hi
    pha
    lda ram_screen_y + 1
    pha
    lda ram_screen_y_hi + 1
    pha
    lda zp_course
    cmp #COURSE_SILLY
    bne @check_intro_camera
    ldx #$01
@invert_silly_screen_y:
    lda ram_screen_y_hi,x
    cmp #$80
    bcc @negate_silly_y
    beq @mirror_silly_onscreen_y
    lda ram_screen_y,x
    eor #$FF
    clc
    adc #$01
    sta ram_screen_y,x
    lda ram_screen_y_hi,x
    eor #$FF
    adc #$01
    sta ram_screen_y_hi,x
    jmp @next_silly_player
@mirror_silly_onscreen_y:
    lda #$FF
    sec
    sbc ram_screen_y,x
    sta ram_screen_y,x
    jmp @next_silly_player
@negate_silly_y:
    lda ram_screen_y,x
    eor #$FF
    clc
    adc #$01
    sta ram_screen_y,x
    lda ram_screen_y_hi,x
    eor #$FF
    adc #$01
    sta ram_screen_y_hi,x
@next_silly_player:
    dex
    bpl @invert_silly_screen_y
@check_intro_camera:
    lda zp_intro_scroll
    beq @check_ultimate_autoscroll
    jmp @finish_camera_step
@check_ultimate_autoscroll:
    lda zp_course
    cmp #COURSE_ULTIMATE
    bne @check_player_scroll
    lda zp_camera_hi
    cmp #$02
    bcc @check_player_scroll
    bne @force_ultimate_scroll
    lda zp_camera_lo
    cmp #$D6
    bcc @check_player_scroll
@force_ultimate_scroll:
    jsr scroll_forward
    jmp @finish_camera_step
@check_player_scroll:
    ldx #$01
    jsr test_scroll_participant
    sty zp_arg0
    dex
    jsr test_scroll_participant
    cpy #$01
    beq @check_p2_scroll
    lda zp_arg0
    beq @finish_camera_step
    ldx #$01
    jmp @test_target_page
@compare_both_players_page:
    lda ram_screen_y_hi
    cmp #$80
    beq @p1_onscreen_check_p2
    bcs @scroll_down
    ldx #$01
    lda ram_screen_y_hi + 1
    cmp #$80
    beq @test_target_page
    bcs @scroll_down
    bcc @scroll_up
@p1_onscreen_check_p2:
    lda ram_screen_y_hi + 1
    cmp #$80
    beq @pick_lower_player
    bcc @follow_p1_camera
    jmp @scroll_down
@follow_p1_camera:
    ldx #$00
    jmp @test_target_page
@pick_lower_player:
    ldx #$00
    lda ram_screen_y
    cmp ram_screen_y + 1
    bcs @check_scroll_band
    inx
    jmp @check_scroll_band
@check_p2_scroll:
    lda zp_arg0
    bne @compare_both_players_page
    ldx #$00
@test_target_page:
    lda ram_screen_y_hi,x
    cmp #$80
    beq @check_scroll_band
    bcs @scroll_down
    bcc @scroll_up
@check_scroll_band:
    lda ram_screen_y,x
    cmp #$40
    bcc @scroll_up
    cmp #$90
    bcc @finish_camera_step
@scroll_down:
    lda zp_course
    cmp #COURSE_SILLY
    beq @do_scroll_backward
@do_scroll_forward:
    jsr scroll_forward
    jmp @finish_camera_step
@scroll_up:
    lda zp_course
    cmp #COURSE_SILLY
    beq @do_scroll_forward
@do_scroll_backward:
    jsr scroll_backward
@finish_camera_step:
    jsr update_row_addresses_on_odd_frame
    pla
    sta ram_screen_y_hi + 1
    pla
    sta ram_screen_y + 1
    pla
    sta ram_screen_y_hi
    pla
    sta ram_screen_y
.ifdef VERSION_US
@project_actors:
.endif
    lda #<export_project_visible_actors
    ldy #BANK_COURSE
    jmp bank_call

; Recomputes scroll nametable/attribute PPU addresses on odd frames.
; In: zp_frame_counter, zp_scroll_y, zp_row_camera_offset
; Out: A, C, Z, N
; Clobbers: Y, V, zp_attr_dest, zp_row_index, zp_row_dest_lo, zp_row_dest_hi
update_row_addresses_on_odd_frame:
    lda zp_frame_counter
    lsr a
    bcc @even_frame
    jmp compute_row_addresses
@even_frame:
    rts

; Sets zp_dispatch_hi = A and jumps indirectly through (zp_dispatch_lo).
; In: A, zp_dispatch_lo
; Out: none
; Clobbers: zp_dispatch_hi
dispatch_via_scratch:
    sta zp_dispatch_hi
    jmp (zp_dispatch_lo)

actor_handlers:  .word update_player_marble, 0, update_finish_sprite, 0
    .word 0, 0, update_shatter_fall, update_shatter_debris
    .word respawn_player, update_moving_captor, update_player_reentry_countdowns, move_captured_player
    .word 0, 0, 0, update_path_follower
    .word update_airborne_path_mover, advance_path_landing_animation, reverse_path_animation
    .word cycle_drawings_39_to_3c, 0, queue_practice_fixed_a_sprite, queue_practice_fixed_b_sprite
    .word update_marble_mover, 0, wait_for_path_mover_stop, start_timed_player_transfer
    .word finish_timed_player_transfer, wait_for_captured_player, select_reentry_checkpoint
    .word update_silly_fixed_drawing, update_silly_axis_animation, update_silly_directional_animation
    .word animate_then_advance_or_clear, move_left_and_trigger_reentry, flash_before_state_change
    .word animate_then_advance_or_clear, update_player_reentry_countdowns, draw_aerial_group_frame
    .word animate_contact_hazard, update_moving_press, animate_crushed_player, animate_pattern_1840_sequence
    .word animate_pattern_1840_sequence, assign_aerial_group_by_x
    .assert (* - actor_handlers) / 2 = STATE_GROUP_ASSIGN, error, "actor_handlers word count"
    .assert STATE_SHATTER_DEBRIS = STATE_SHATTER_FALL + 1, error, "INC fall->shatter"
    .assert STATE_FLASH = STATE_MOVING_REENTRY + 1, error, "INC moving_reentry->flash"
    .assert STATE_TERMINAL_ANIM = STATE_FLASH + 1, error, "INC flash->terminal_anim"
    .assert STATE_FALLOUT_B = STATE_FALLOUT_A + 1, error, "INC fallout_a->fallout_b"

; Advances fallout sequence phases, sets ram_pattern_1840_index and draw ID, then hides and deactivates.
animate_pattern_1840_sequence:
    inc ram_actor_aux,x
    lda zp_frame_counter
    and #$0F
    cmp #$01
    bne @select_sequence_frame
    inc ram_actor_phase,x
    lda ram_actor_phase,x
    cmp #$05
    bne @select_sequence_frame
    inc ram_actor_state,x
    lda #$00
    sta ram_actor_aux,x
@select_sequence_frame:
    lda ram_actor_phase,x
    cmp #$0A
    bcs @hold_hidden_tail
    tay
    asl a
    sta ram_pattern_1840_index
    lda sequence_draw_ids,y
    jmp queue_actor_draw
@hold_hidden_tail:
    lda #$00
    ldy ram_actor_aux,x
    cpy #$70
    bcs @finish_sequence_actor
    jmp queue_actor_draw
@finish_sequence_actor:
    jmp deactivate_actor

sequence_draw_ids:  .byte $69, $69, $69, $69, $6A, $6B, $6C, $6C, $6C, $6C

; Builds dynamic crushed-marble metasprite in page-one RAM, stepping phases down to STATE_RESPAWN.
animate_crushed_player:
    txa
    ora ram_actor_aux,x
    sta ram_draw_param,x
    lda ram_actor_phase,x
    asl a
    asl a
    clc
    adc #$06
    sta zp_arg0
    ldy ram_x_subtract,x
    sty zp_arg0 + 1
    lda #$1F
    sec
    sbc zp_arg0 + 1
    sta zp_local0
    lda crush_frame_shift,y
    sta zp_local0 + 1
    ldy crush_ram_offsets,x
    ldx #$00
@copy_template_byte:
    lda crush_template,x
    sta ram_crush_p1,y
    iny
    inx
    dec zp_arg0
    bne @copy_template_byte
    lda zp_local0
    cmp ram_crush_p1 - 2,y
    bcs @adjust_tail_x_shift
    sta ram_crush_p1 - 2,y
    lda zp_local0 + 1
    sta ram_crush_p1 - 3,y
@adjust_tail_x_shift:
    lda ram_crush_p1 - 3,y
    beq @use_positive_shift
    lda #$08
    sec
    sbc zp_local0 + 1
    bpl @write_tail_x_shift
@use_positive_shift:
    lda zp_local0 + 1
@write_tail_x_shift:
    sta ram_crush_p1 - 3,y
    lda #$00
    sta ram_crush_p1,y
    ldx zp_actor_index
    inc ram_x_subtract,x
    lda ram_x_subtract,x
    cmp #$10
    bcc @queue_crush_draw
    lda #$00
    sta ram_x_subtract,x
    dec ram_actor_phase,x
    bpl @queue_crush_draw
    lda #STATE_RESPAWN
    sta ram_actor_state,x
@queue_crush_draw:
    txa
    clc
    adc #DRAW_ID_PAGE_ONE_A
    jmp queue_actor_draw

crush_ram_offsets:  .byte $00, $20

crush_template:  .byte $20, $08, $31, $00, $18, $00, $2F, $08, $18, $00, $2D, $08, $1C, $00, $32, $00
    .byte $20, $00, $2E, $00, $1C, $00, $30, $08, $20, $00

crush_frame_shift:  .byte $00, $00, $01, $01, $02, $03, $04, $04, $04, $04, $05, $05, $05, $05, $04, $04

; Rebounds player X along +Y (0.5 speed + SFX if |dy|<3) and applies a -$18 Y impulse from a press.
; In: X, zp_arg0+1, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V, zp_arg0
; Clobbers: zp_sound_requests+1
apply_press_y_impulse:
    lda zp_arg0 + 1
    cmp #$03
    bcs @push_negative_y
    lda ram_y_subtract,x
    beq @set_rebound_vy
    lda #SFX_AXIS_FLIP
    sta zp_sound_requests + 1
@set_rebound_vy:
    lda #$00
    sta ram_y_subtract,x
    sta ram_vy_int,x
    lda #$80
    sta ram_vy_frac,x
@push_negative_y:
    lda #$18
    jmp accelerate_negative_y

; Rebounds player X along +X (0.5 speed + SFX if |dx|<4) and applies a -$18 X impulse from a press.
; In: X, zp_arg0, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V, zp_arg0
; Clobbers: zp_sound_requests+1
apply_press_x_impulse:
    lda zp_arg0
    cmp #$04
    bcs @push_negative_x
    lda ram_x_subtract,x
    beq @set_rebound_vx
    lda #SFX_AXIS_FLIP
    sta zp_sound_requests + 1
@set_rebound_vx:
    lda #$00
    sta ram_x_subtract,x
    sta ram_vx_int,x
    lda #$80
    sta ram_vx_frac,x
@push_negative_x:
    lda #$18
    jmp accelerate_negative_x

; Checks every 4 frames if a grounded player is within Manhattan distance $1C, returning Carry set.
; In: X, Y, zp_frame_counter, zp_input_state, zp_aux_byte, zp_actor_index, zp_player_grounded
; Out: A, X, C, Z, N, zp_arg0
; Clobbers: Y, V, zp_arg0+1, zp_local0, zp_local0+1, zp_local0+2, zp_local0+3, zp_local0+4, zp_local0+5, zp_name_key, zp_input_state, zp_aux_byte
test_phased_player_proximity:
    lda zp_frame_counter
    and #$03
    sta zp_arg0
    lda ram_actor_aux,x
    and #$03
    cmp zp_arg0
    bne @player_out_of_range
    lda #$01
    jsr measure_player_proximity
    lda zp_local0,x
    bne @player_out_of_range
    lda zp_arg0,x
    sta zp_input_state
    stx zp_aux_byte
    cmp #$1C
    bcs @player_out_of_range
    ldx zp_actor_index
    sec
    rts
@player_out_of_range:
    ldx zp_actor_index
    clc
    rts

press_flags:  .byte OAM_PAL_1, OAM_PAL_1, OAM_PAL_1, OAM_PAL_1, OAM_FLIP_H | OAM_PAL_1, OAM_FLIP_H | OAM_PAL_1

; Starts a resting press's extension phase if a player is within range, then restores actor X/Y.
advance_phased_actor_on_contact:
    jsr test_phased_player_proximity
    bcc @restore_press_origin
    inc ram_actor_phase,x
@restore_press_origin:
    jmp restore_actor_xy

; Updates moving press cycle (idle/extend/active/retract), testing crush footprint and pulling players.
update_moving_press:
    jsr set_xy_cell_midpoint_bits
    jsr save_actor_xy
    ldy ram_actor_aux,x
    lda press_flags,y
    sta ram_draw_param,x
    cpy #$04
    bcc @offset_press_x
    lda #$10
    jsr add_to_actor_y
    jmp @dispatch_press_phase
@offset_press_x:
    lda #$10
    jsr add_to_actor_x
@dispatch_press_phase:
    lda ram_actor_phase,x
    beq advance_phased_actor_on_contact
    cmp #$14
    bcc @extend_press
    cmp #$1C
    bcc @cycle_active_press
    clc
    adc #$01
    cmp #$30
    bcc @save_retract_phase
    lda #$00
@save_retract_phase:
    sta ram_actor_phase,x
    jmp @draw_press_frame
@cycle_active_press:
    clc
    adc #$01
    and #$07
    clc
    adc #$14
    sta ram_actor_phase,x
    jsr test_press_footprint
    ldx zp_actor_index
    jsr test_phased_player_proximity
    bcs @pull_nearby_player
    inc ram_y_subtract,x
    lda ram_y_subtract,x
    cmp #$10
    bcc @draw_press_frame
    lda #$1C
    sta ram_actor_phase,x
    bne @draw_press_frame
@extend_press:
    clc
    adc #$01
    sta ram_actor_phase,x
@reset_idle_ticks:
    lda #$00
    sta ram_y_subtract,x
@draw_press_frame:
    jsr restore_actor_xy
    lda ram_actor_phase,x
    lsr a
    lsr a
    tay
    lda press_draw_ids,y
    jmp queue_actor_draw
@pull_nearby_player:
    lda zp_input_state
    cmp #$10
    bcs @reset_idle_ticks
    ldy ram_actor_aux,x
    lda press_impulse_x,y
    sta zp_arg0
    lda press_impulse_y,y
    sta zp_arg0 + 1
    ldy zp_actor_index
    ldx zp_aux_byte
    lda ram_y_lo,y
    sec
    sbc ram_y_lo,x
    lda ram_y_hi,y
    sbc ram_y_hi,x
    bcs @pull_positive_y
    lda zp_arg0
    jsr accelerate_negative_y
    jmp @pull_axis_x
@pull_positive_y:
    lda zp_arg0
    jsr accelerate_positive_y
@pull_axis_x:
    lda ram_x_lo,y
    sec
    sbc ram_x_lo,x
    lda ram_x_hi,y
    sbc ram_x_hi,x
    bcs @pull_positive_x
    lda zp_arg0
    jsr accelerate_negative_x
    jmp @finish_player_pull
@pull_positive_x:
    lda zp_arg0
    jsr accelerate_positive_x
@finish_player_pull:
    ldx zp_actor_index
    jmp @reset_idle_ticks

press_impulse_x:  .byte $02, $02, $02, $02, $08, $08

press_impulse_y:  .byte $08, $08, $08, $08, $02, $02

press_draw_ids:  .byte $62, $63, $64, $65, $66, $60, $61, $66, $65, $64, $63, $62

; Sets bit 2 ($04) on actor X's ram_x_lo and ram_y_lo to align coordinates to the cell midpoint.
; In: X
; Out: A, Z, N
; Clobbers: none
set_xy_cell_midpoint_bits:
    lda ram_y_lo,x
    ora #$04
    sta ram_y_lo,x
    lda ram_x_lo,x
    ora #$04
    sta ram_x_lo,x
    rts

; Counts down transfer-tube delay, restoring STATE_PLAYER, checkpoint, and exit event on expiry.
finish_timed_player_transfer:
    dec zp_transfer_delay,x
    beq @complete_transfer
.ifdef VERSION_EU
    jmp queue_actor_draw_hidden
.else
    lda #$00
    jmp queue_actor_draw
.endif
@complete_transfer:
    lda #STATE_PLAYER
    sta ram_actor_state,x
    ldy zp_transfer_offset,x
    lda transfer_records + 7,y
    sta zp_checkpoint,x
    lda transfer_records + 6,y
    tay
    jsr apply_score_or_time_event
.ifdef VERSION_EU
    jmp queue_actor_draw_hidden
.else
    lda #$00
    jmp queue_actor_draw
.endif

; Unpacks transfer_records exit position, velocity, and delay for player X, advancing to transfer wait.
start_timed_player_transfer:
    inc ram_actor_state,x
    lda #$00
    sta zp_arg0
    sta zp_arg0 + 1
    sta zp_local0
    sta ram_x_frac,x
    sta ram_y_frac,x
    sta ram_z_frac,x
    sta ram_vx_int,x
    sta ram_vy_int,x
    ldy zp_transfer_offset,x
    lda transfer_records,y
    asl a
    rol zp_arg0
    asl a
    rol zp_arg0
    asl a
    rol zp_arg0
    ora #$04
    sta ram_x_lo,x
    lda zp_arg0
    sta ram_x_hi,x
    lda transfer_records + 1,y
    asl a
    rol zp_arg0 + 1
    asl a
    rol zp_arg0 + 1
    asl a
    rol zp_arg0 + 1
    ora #$04
    sta ram_y_lo,x
    lda zp_arg0 + 1
    sta ram_y_hi,x
    lda transfer_records + 2,y
    asl a
    rol zp_local0
    asl a
    rol zp_local0
    sta ram_z_lo,x
    lda zp_local0
    ora #$80
    sta ram_z_hi,x
    lda transfer_records + 3,y
    sta ram_vx_frac,x
    lda transfer_records + 4,y
    sta ram_vy_frac,x
    lda #$01
    sta ram_x_subtract,x
    lda #$00
    cpy #$18
    bcs @clear_exit_y_sign
    sta ram_x_subtract,x
@clear_exit_y_sign:
    sta ram_y_subtract,x
    lda transfer_records + 5,y
    sta zp_transfer_delay,x
.ifdef VERSION_EU
    jmp queue_actor_draw_hidden
.else
    lda #$00
    jmp queue_actor_draw
.endif

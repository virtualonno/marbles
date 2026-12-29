; Bank 0: Proximity, collision impulses and axis response flags.

; Returns 4-bit steering mask toward closest player within target distance $30 and Z delta [-8,0], or $FF.
direction_to_nearby_player:
    lda #$00
    jsr measure_player_proximity
    lda zp_local0,x
    bne @no_nearby_player
    lda zp_arg0,x
    cmp #$30
    bcs @no_nearby_player
    ldy zp_actor_index
    lda ram_z_lo,y
    sec
    sbc ram_z_lo,x
    sta zp_arg0
    lda ram_z_hi,y
    sbc ram_z_hi,x
    bcc @check_z_below
    ora zp_arg0
    bne @no_nearby_player
    beq @compute_x_dir
@check_z_below:
    cmp #$FF
    bne @no_nearby_player
    lda zp_arg0
    cmp #$F8
    bcc @no_nearby_player
@compute_x_dir:
    lda ram_x_lo,y
    sec
    sbc ram_x_lo,x
    lda ram_x_hi,y
    sbc ram_x_hi,x
    bmi @steer_positive_x
    lda #AXIS_NEG_X
    bne @save_x_dir
@steer_positive_x:
    lda #AXIS_POS_X
@save_x_dir:
    sta zp_arg0
    lda ram_y_lo,y
    sec
    sbc ram_y_lo,x
    lda ram_y_hi,y
    sbc ram_y_hi,x
    bmi @steer_positive_y
    lda ram_contact_handler,y
    cmp #$02
    bne @use_negative_y
    ldx zp_actor_index
    lda #AXIS_NEG_Y
    rts
@use_negative_y:
    lda #AXIS_NEG_Y
    bne @combine_xy_dir
@steer_positive_y:
    lda ram_contact_handler,y
    cmp #$02
    bne @use_positive_y
    ldx zp_actor_index
    lda #AXIS_POS_Y
    rts
@use_positive_y:
    lda #AXIS_POS_Y
@combine_xy_dir:
    ldx zp_actor_index
    ora zp_arg0
    rts
@no_nearby_player:
    ldx zp_actor_index
    lda #$FF
    rts

contact_player_schedule:  .byte $FF, $00, $FF, $01

; Branch-extension jump into next_actor_contact_slot when skipping an inactive player slot.
branch_next_actor_contact:
    jmp next_actor_contact_slot

; Computes Manhattan distances to grounded players from actor (A!=0) or target[Y] (A=0), returning closer X.
measure_player_proximity:
    sta zp_name_key
    lda #$FF
    sta zp_arg0
    sta zp_arg0 + 1
    sta zp_local0
    sta zp_local0 + 1
    ldx #$01

; Measures 16-bit Manhattan distance and axis signs to grounded player X, saturating high byte at $FF.
update_actor_contact_slot:
    lda ram_wand_timer
    bne branch_next_actor_contact
    lda ram_actor_state,x
    cmp #STATE_CRUSHED
    beq @player_active
    cmp #STATE_PLAYER
    bne branch_next_actor_contact
@player_active:
    lda zp_player_grounded,x
    beq branch_next_actor_contact
    lda zp_name_key
    beq @use_target_x
    lda #$00
    sta zp_input_state
    sta zp_aux_byte
    ldy zp_actor_index
    lda ram_x_lo,y
    sec
    sbc ram_x_lo,x
    sta zp_local0 + 2
    lda ram_x_hi,y
    sbc ram_x_hi,x
    sta zp_local0 + 3
    jmp @abs_dx
@use_target_x:
    lda target_x_lo,y
    sec
    sbc ram_x_lo,x
    sta zp_local0 + 2
    lda target_x_hi,y
    sbc ram_x_hi,x
    sta zp_local0 + 3
@abs_dx:
    bcs @measure_dy
    inc zp_input_state
    lda zp_local0 + 2
    eor #$FF
    clc
    adc #$01
    sta zp_local0 + 2
    lda zp_local0 + 3
    eor #$FF
    adc #$00
    sta zp_local0 + 3
@measure_dy:
    lda zp_name_key
    beq @use_target_y
    lda ram_y_lo,y
    sec
    sbc ram_y_lo,x
    sta zp_local0 + 4
    lda ram_y_hi,y
    sbc ram_y_hi,x
    sta zp_local0 + 5
    jmp @abs_dy
@use_target_y:
    lda target_y_lo,y
    sec
    sbc ram_y_lo,x
    sta zp_local0 + 4
    lda target_y_hi,y
    sbc ram_y_hi,x
    sta zp_local0 + 5
@abs_dy:
    bcs @sum_manhattan
    inc zp_aux_byte
    lda zp_local0 + 4
    eor #$FF
    clc
    adc #$01
    sta zp_local0 + 4
    lda zp_local0 + 5
    eor #$FF
    adc #$00
    sta zp_local0 + 5
@sum_manhattan:
    lda zp_local0 + 2
    clc
    adc zp_local0 + 4
    sta zp_arg0,x
    lda zp_local0 + 3
    adc zp_local0 + 5
    bcc @store_distance_hi
    lda #$FF
@store_distance_hi:
    sta zp_local0,x

; Steps player proximity loop from slot 1 to 0, then selects the closer player index in X.
next_actor_contact_slot:
    dex
    bmi @select_closer_player
    jmp update_actor_contact_slot
@select_closer_player:
    inx
    lda zp_arg0
    sec
    sbc zp_arg0 + 1
    lda zp_local0
    sbc zp_local0 + 1
    bcc @closest_selected
    inx
@closest_selected:
    rts

; Returns Carry clear to signal no actor-player contact or collision.
player_proximity_miss:
    clc
    rts

; Entry loading contact mode $80 (unscaled Y gap, no push) and falling into test_player_contact.
; In: X, zp_frame_counter, zp_local0+2, zp_actor_index, zp_player_phase, zp_player_animation
; Out: A, C, Z, N, zp_contact_mode
; Clobbers: X, Y, V, zp_arg0, zp_arg0+1, zp_local0+2, zp_local0+3, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte, zp_pad_shift_p1
test_scaled_player_contact:
    lda #CONTACT_MODE_UNSCALED_HIT

; Tests actor X vs frame-scheduled player (mode A), separating on hit unless A<0 or STATE_CAPTOR.
; In: A, X, zp_frame_counter, zp_local0+2, zp_actor_index, zp_player_phase, zp_player_animation
; Out: A, C, Z, N, zp_contact_mode
; Clobbers: X, Y, V, zp_arg0, zp_arg0+1, zp_local0+2, zp_local0+3, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte, zp_pad_shift_p1
test_player_contact:
    sta zp_contact_mode
    lda ram_wand_timer
    bne player_proximity_miss
    lda zp_frame_counter
    and #$03
    tay
    lda contact_player_schedule,y
    bmi player_proximity_miss
    tay
    lda ram_actor_state,y
    cmp #STATE_PLAYER
    bne player_proximity_miss
    jsr test_actor_overlap
    bcc @no_contact
    ldx zp_actor_index
    lda zp_contact_mode
    bmi @contact_hit
    lda ram_actor_state,x
    cmp #STATE_CAPTOR
    beq @contact_hit
    jsr apply_separation_impulses
    ldx zp_actor_index
@contact_hit:
    sec
    rts
@no_contact:
    ldx zp_actor_index
    clc
    rts

; Tests overlap between actors X and Y and applies symmetric separation impulses on hit (Carry set).
; In: X, Y, zp_local0+2, zp_contact_mode, zp_player_phase, zp_player_animation
; Out: A, C, Z, N, V, zp_arg0, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte
; Clobbers: X, Y, zp_arg0+1, zp_local0+2, zp_local0+3, zp_pad_shift_p1
collide_actor_pair:
    jsr test_actor_overlap
    bcc player_proximity_miss
    jsr apply_separation_impulses
    sec
    rts

; Scales overlap ratio into complementary X/Y impulses and pushes both actors apart by quadrant.
; In: zp_local0+2, zp_local0+4, zp_local0+5, zp_input_state, zp_contact_mode, zp_player_phase, zp_player_animation
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_local0+2, zp_local0+3
; Clobbers: none
apply_separation_impulses:
    lda zp_input_state
    cmp #$02
    beq @mirror_quadrant_ratio
    cmp #$01
    bne @scale_impulse_pair
@mirror_quadrant_ratio:
    lda #$3F
    sec
    sbc zp_local0 + 2
    sta zp_local0 + 2
@scale_impulse_pair:
    lda zp_local0 + 2
    asl a
    asl a
    clc
    adc #$03
    sta zp_local0 + 2
    lda #$FF
    sec
    sbc zp_local0 + 2
    sta zp_local0 + 3
    ldx zp_local0 + 4
    ldy zp_input_state
    beq @push_quadrant_pos_x_pos_y
    dey
    beq @push_quadrant_neg_x_pos_y
    dey
    beq @push_quadrant_pos_x_neg_y
    lda zp_local0 + 2
    jsr push_actor_negative_x
    lda zp_local0 + 3
    jsr push_actor_negative_y
    ldx zp_local0 + 5
    lda zp_local0 + 2
    jsr push_actor_positive_x
    lda zp_local0 + 3
    jmp push_actor_positive_y
@push_quadrant_pos_x_neg_y:
    lda zp_local0 + 3
    jsr push_actor_positive_x
    lda zp_local0 + 2
    jsr push_actor_negative_y
    ldx zp_local0 + 5
    lda zp_local0 + 3
    jsr push_actor_negative_x
    lda zp_local0 + 2
    jmp push_actor_positive_y
@push_quadrant_neg_x_pos_y:
    lda zp_local0 + 3
    jsr push_actor_negative_x
    lda zp_local0 + 2
    jsr push_actor_positive_y
    ldx zp_local0 + 5
    lda zp_local0 + 3
    jsr push_actor_positive_x
    lda zp_local0 + 2
    jmp push_actor_negative_y
@push_quadrant_pos_x_pos_y:
    lda zp_local0 + 2
    jsr push_actor_positive_x
    lda zp_local0 + 3
    jsr push_actor_positive_y
    ldx zp_local0 + 5
    lda zp_local0 + 2
    jsr push_actor_negative_x
    lda zp_local0 + 3
    jmp push_actor_negative_y

; Accelerates actor X in -X by A (doubled for players when zp_contact_mode=0) and sets -X sign.
; In: A, X, zp_contact_mode, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V, zp_arg0
; Clobbers: none
push_actor_negative_x:
    pha
    jsr accelerate_negative_x
    pla
    cpx #FIRST_SPAWN_SLOT
    bcs @set_neg_x_dir
    ldy zp_contact_mode
    bne @set_neg_x_dir
    jsr accelerate_negative_x
@set_neg_x_dir:
    lda #$01
    sta ram_x_subtract,x
    rts

; Accelerates actor X in +X by A (doubled for players when zp_contact_mode=0) and sets +X sign.
; In: A, X, zp_contact_mode, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
push_actor_positive_x:
    pha
    jsr accelerate_positive_x
    pla
    cpx #FIRST_SPAWN_SLOT
    bcs @set_pos_x_dir
    ldy zp_contact_mode
    bne @set_pos_x_dir
    jsr accelerate_positive_x
@set_pos_x_dir:
    lda #$00
    sta ram_x_subtract,x
    rts

; Accelerates actor X in -Y by A (doubled for players when zp_contact_mode=0) and sets -Y sign.
; In: A, X, zp_contact_mode, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V, zp_arg0
; Clobbers: none
push_actor_negative_y:
    pha
    jsr accelerate_negative_y
    pla
    cpx #FIRST_SPAWN_SLOT
    bcs @set_neg_y_dir
    ldy zp_contact_mode
    bne @set_neg_y_dir
    jsr accelerate_negative_y
@set_neg_y_dir:
    lda #$01
    sta ram_y_subtract,x
    rts

; Accelerates actor X in +Y by A (doubled for players when zp_contact_mode=0) and sets +Y sign.
; In: A, X, zp_contact_mode, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
push_actor_positive_y:
    pha
    jsr accelerate_positive_y
    pla
    cpx #FIRST_SPAWN_SLOT
    bcs @set_pos_y_dir
    ldy zp_contact_mode
    bne @set_pos_y_dir
    jsr accelerate_positive_y
@set_pos_y_dir:
    lda #$00
    sta ram_y_subtract,x
    rts

launch_velocity_x:  .byte $00, $01

launch_velocity_y:  .byte $01, $00

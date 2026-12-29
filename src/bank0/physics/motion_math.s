; Bank 0: Actor overlap, pursuit, axis integrators and acceleration.

.ifdef VERSION_US
; Returns Carry clear when test_actor_overlap rejects an actor pair on Z separation.
motion_math_entry:
    clc
    rts
.endif

; Tests 3D overlap between actors X and Y (|dz|<12, |dx|<8, scaled |dy|<8), returning ratio and Carry set.
; In: X, Y, zp_contact_mode
; Out: A, C, Z, N, V, zp_arg0, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte
; Clobbers: X, zp_arg0+1, zp_local0+2, zp_pad_shift_p1
test_actor_overlap:
    stx zp_local0 + 4
    sty zp_local0 + 5
    lda #$00
    sta zp_input_state
    sta zp_aux_byte
    lda ram_z_lo,x
    sec
    sbc ram_z_lo,y
    sta zp_arg0
    lda ram_z_hi,x
    sbc ram_z_hi,y
    bcs @test_z_gap
    pha
    lda zp_arg0
    eor #$FF
    clc
    adc #$01
    sta zp_arg0
    pla
    eor #$FF
    adc #$00
@test_z_gap:
.ifdef VERSION_EU
    bne @no_overlap
.else
    bne motion_math_entry
.endif
    lda zp_arg0
    cmp #$0C
.ifdef VERSION_EU
    bcs @no_overlap
.else
    bcs motion_math_entry
.endif
    lda ram_x_lo,x
    sec
    sbc ram_x_lo,y
    sta zp_arg0
    lda ram_x_hi,x
    sbc ram_x_hi,y
    beq @measure_y_gap
    bcs @no_overlap
    sta zp_pad_shift_p1
    lda zp_arg0
    eor #$FF
    clc
    adc #$01
    sta zp_arg0
    lda zp_pad_shift_p1
    eor #$FF
    adc #$00
    bne @no_overlap
    inc zp_input_state
@measure_y_gap:
    lda ram_y_lo,x
    sec
    sbc ram_y_lo,y
    sta zp_arg0 + 1
    lda ram_y_hi,x
    sbc ram_y_hi,y
    beq @select_y_scale
    bcs @no_overlap
    sta zp_pad_shift_p1
    lda zp_arg0 + 1
    eor #$FF
    clc
    adc #$01
    sta zp_arg0 + 1
    lda zp_pad_shift_p1
    eor #$FF
    adc #$00
    bne @no_overlap
    inc zp_input_state
    inc zp_input_state
@select_y_scale:
    lda zp_contact_mode
    bpl @double_y_gap
    cmp #CONTACT_MODE_UNSCALED_HIT
    beq @bound_xy
    cmp #CONTACT_MODE_BONUS_HIT
    bne @double_y_gap
@double_y_gap:
    asl zp_arg0 + 1
    bcs @no_overlap
@bound_xy:
    ldx zp_arg0
    cpx #$08
    bcs @no_overlap
    lda axis_contributions,x
    ldx zp_arg0 + 1
    cpx #$08
    bcs @no_overlap
    clc
    adc axis_contributions,x
    bcc @lookup_impulse
@no_overlap:
    clc
    rts
@lookup_impulse:
    lda zp_arg0 + 1
    asl a
    asl a
    asl a
    ora zp_arg0
    tax
    lda overlap_impulses,x
    sta zp_local0 + 2
    sec
    rts

overlap_impulses:  .byte $1F, $3E, $3E, $3E, $3E, $3E, $3E, $3E, $00, $1F, $2B, $31, $34, $36, $37, $38
    .byte $00, $12, $1F, $26, $2B, $2F, $31, $33, $00, $0C, $17, $1F, $24, $28, $2B, $2E
    .byte $00, $09, $12, $19, $1F, $23, $26, $29, $00, $07, $0F, $15, $1A, $1F, $22, $25
    .byte $00, $06, $0C, $12, $17, $1B, $1F, $22, $00, $05, $0A, $0F, $14, $18, $1C, $1F

axis_contributions:
    .repeat 8, i
        .byte i * i
    .endrepeat

; Sets actor X's X/Y velocity signs and magnitudes to (pos[Y] - pos[X]) / 32 to home in on actor Y.
; In: X, Y
; Out: A, C, Z, N, V, zp_local0, zp_local0+1
; Clobbers: none
steer_toward_actor:
    lda #$01
    sta ram_x_subtract,x
    lda ram_x_frac,x
    sec
    sbc ram_x_frac,y
    sta zp_local0
    lda ram_x_lo,x
    sec
    sbc ram_x_lo,y
    sta zp_local0 + 1
    lda ram_x_hi,x
    sbc ram_x_hi,y
    bpl @scale_x_velocity
    dec ram_x_subtract,x
    lda zp_local0
    eor #$FF
    clc
    adc #$01
    sta zp_local0
    lda zp_local0 + 1
    eor #$FF
    adc #$00
    sta zp_local0 + 1
@scale_x_velocity:
    lda zp_local0
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    sta ram_vx_frac,x
    lda zp_local0 + 1
    sta ram_vx_int,x
    lda #$01
    sta ram_y_subtract,x
    lda ram_y_frac,x
    sec
    sbc ram_y_frac,y
    sta zp_local0
    lda ram_y_lo,x
    sec
    sbc ram_y_lo,y
    sta zp_local0 + 1
    lda ram_y_hi,x
    sbc ram_y_hi,y
    bpl @scale_y_velocity
    dec ram_y_subtract,x
    lda zp_local0
    eor #$FF
    clc
    adc #$01
    sta zp_local0
    lda zp_local0 + 1
    eor #$FF
    adc #$00
    sta zp_local0 + 1
@scale_y_velocity:
    lda zp_local0
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    lsr zp_local0 + 1
    ror a
    sta ram_vy_frac,x
    lda zp_local0 + 1
    sta ram_vy_int,x
    rts

; Subtracts 16-bit X velocity from actor X's 24-bit X position, clamping negative underflow to zero.
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
subtract_x_speed:
    lda ram_x_frac,x
    sec
    sbc ram_vx_frac,x
    sta ram_x_frac,x
    lda ram_x_lo,x
    sbc ram_vx_int,x
    sta ram_x_lo,x
    lda ram_x_hi,x
    sbc #$00
    bpl @save_x_hi
    lda #$00
    sta ram_x_frac,x
    sta ram_x_lo,x
@save_x_hi:
    sta ram_x_hi,x
    rts

; Adds 16-bit X velocity (ram_vx_int:ram_vx_frac) to actor X's 24-bit world X position.
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
add_x_speed:
    lda ram_x_frac,x
    clc
    adc ram_vx_frac,x
    sta ram_x_frac,x
    lda ram_x_lo,x
    adc ram_vx_int,x
    sta ram_x_lo,x
    lda ram_x_hi,x
    adc #$00
    sta ram_x_hi,x
    rts

; Subtracts 16-bit Y velocity from actor X's 24-bit Y position, clamping negative underflow to zero.
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
subtract_y_speed:
    lda ram_y_frac,x
    sec
    sbc ram_vy_frac,x
    sta ram_y_frac,x
    lda ram_y_lo,x
    sbc ram_vy_int,x
    sta ram_y_lo,x
    lda ram_y_hi,x
    sbc #$00
    bpl @save_y_hi
    lda #$00
    sta ram_y_frac,x
    sta ram_y_lo,x
@save_y_hi:
    sta ram_y_hi,x
    rts

; Adds 16-bit Y velocity (ram_vy_int:ram_vy_frac) to actor X's 24-bit world Y position.
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
add_y_speed:
    lda ram_y_frac,x
    clc
    adc ram_vy_frac,x
    sta ram_y_frac,x
    lda ram_y_lo,x
    adc ram_vy_int,x
    sta ram_y_lo,x
    lda ram_y_hi,x
    adc #$00
    sta ram_y_hi,x
    rts

; Integrates actor X's 24-bit Z position by +/-16-bit Z velocity according to ram_z_subtract[X].
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
integrate_z:
    lda ram_z_subtract,x
    beq @add_z_speed
    lda ram_z_frac,x
    sec
    sbc ram_vz_frac,x
    sta ram_z_frac,x
    lda ram_z_lo,x
    sbc ram_vz_int,x
    sta ram_z_lo,x
    lda ram_z_hi,x
    sbc #$00
    sta ram_z_hi,x
    rts
@add_z_speed:
    lda ram_z_frac,x
    clc
    adc ram_vz_frac,x
    sta ram_z_frac,x
    lda ram_z_lo,x
    adc ram_vz_int,x
    sta ram_z_lo,x
    lda ram_z_hi,x
    adc #$00
    sta ram_z_hi,x
    rts

; Integrates actor X's Z position, then falls through to integrate_xy for X and Y.
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
integrate_xyz:
    jsr integrate_z

; Integrates actor X's X and Y positions using ram_x_subtract and ram_y_subtract direction flags.
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
integrate_xy:
    lda ram_x_subtract,x
    beq @step_x_positive
    jsr subtract_x_speed
    jmp @step_y_axis
@step_x_positive:
    jsr add_x_speed
@step_y_axis:
    lda ram_y_subtract,x
    beq @step_y_positive
    jmp subtract_y_speed
@step_y_positive:
    jmp add_y_speed

; Accelerates actor X in -Y by fractional delta A, increasing -Y speed or decelerating +Y motion.
; In: A, X, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V, zp_arg0
; Clobbers: none
accelerate_negative_y:
    sta zp_arg0
    ldy ram_y_subtract,x
    bne increase_y_speed

; Subtracts zp_arg0 from actor X's Y speed, flipping ram_y_subtract and zeroing speed on underflow.
decelerate_y_speed:
    lda ram_vy_frac,x
    sec
    sbc zp_arg0
    sta ram_vy_frac,x
    lda ram_vy_int,x
    sbc #$00
    bcs @save_vy_int
    lda ram_y_subtract,x
    eor #$01
    sta ram_y_subtract,x
    lda #$00
    sta ram_vy_frac,x
@save_vy_int:
    sta ram_vy_int,x
    rts

; Accelerates actor X in +Y by fractional delta A, increasing +Y speed or decelerating -Y motion.
; In: A, X, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
accelerate_positive_y:
    ldy ram_y_subtract,x
    beq increase_y_speed
    sta zp_arg0
    jmp decelerate_y_speed

; Adds fractional delta A to actor X's Y speed, clamping at 1.0 (or 1.5 for ice/boosted players).
increase_y_speed:
    clc
    adc ram_vy_frac,x
    sta ram_vy_frac,x
    lda ram_vy_int,x
    adc #$00
    sta ram_vy_int,x
    beq @vy_within_cap
    cpx #FIRST_SPAWN_SLOT
    bcc @check_player_vy_cap
@clamp_vy_unit:
    lda #$00
    sta ram_vy_frac,x
@vy_within_cap:
    rts
@check_player_vy_cap:
    lda zp_player_phase,x
    beq @clamp_vy_half
    lda zp_player_animation,x
    beq @clamp_vy_unit
@clamp_vy_half:
    lda ram_vy_frac,x
    bpl @vy_within_cap
    lda #$7F
    sta ram_vy_frac,x
    rts

; Accelerates actor X in -X by fractional delta A, increasing -X speed or decelerating +X motion.
; In: A, X, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V, zp_arg0
; Clobbers: none
accelerate_negative_x:
    sta zp_arg0
    ldy ram_x_subtract,x
    bne increase_x_speed

; Subtracts zp_arg0 from actor X's X speed, flipping ram_x_subtract and zeroing speed on underflow.
decelerate_x_speed:
    lda ram_vx_frac,x
    sec
    sbc zp_arg0
    sta ram_vx_frac,x
    lda ram_vx_int,x
    sbc #$00
    bcs @save_vx_int
    lda ram_x_subtract,x
    eor #$01
    sta ram_x_subtract,x
    lda #$00
    sta ram_vx_frac,x
@save_vx_int:
    sta ram_vx_int,x
    rts

; Accelerates actor X in +X by fractional delta A, increasing +X speed or decelerating -X motion.
; In: A, X, zp_player_phase, zp_player_animation
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
accelerate_positive_x:
    ldy ram_x_subtract,x
    beq increase_x_speed
    sta zp_arg0
    jmp decelerate_x_speed

; Adds fractional delta A to actor X's X speed, clamping at 1.0 (or 1.5 for ice/boosted players).
; In: A, X, zp_player_phase, zp_player_animation
; Out: A, C, Z, N, V
; Clobbers: none
increase_x_speed:
    clc
    adc ram_vx_frac,x
    sta ram_vx_frac,x
    lda ram_vx_int,x
    adc #$00
    sta ram_vx_int,x
    beq @vx_within_cap
    cpx #FIRST_SPAWN_SLOT
    bcc @check_player_vx_cap
@clamp_vx_unit:
    lda #$00
    sta ram_vx_frac,x
@vx_within_cap:
    rts
@check_player_vx_cap:
    lda zp_player_phase,x
    beq @clamp_vx_half
    lda zp_player_animation,x
    beq @clamp_vx_unit
@clamp_vx_half:
    lda ram_vx_frac,x
    bpl @vx_within_cap
    lda #$7F
    sta ram_vx_frac,x
    rts

; Applies downward Z gravity delta A to actor X, capping fall speed at 3.0 or reversing rise at zero.
; In: A, X
; Out: A, Y, C, Z, N, V
; Clobbers: zp_arg0
accelerate_positive_z:
    ldy ram_z_subtract,x
    beq @increase_fall_speed
    sta zp_arg0
    jmp @decelerate_rise_speed
@increase_fall_speed:
    clc
    adc ram_vz_frac,x
    sta ram_vz_frac,x
    lda ram_vz_int,x
    adc #$00
    sta ram_vz_int,x
    cmp #$03
    bcc @vz_under_cap
    lda #$00
    sta ram_vz_frac,x
@vz_under_cap:
    rts
@decelerate_rise_speed:
    lda ram_vz_frac,x
    sec
    sbc zp_arg0
    sta ram_vz_frac,x
    lda ram_vz_int,x
    sbc #$00
    bcs @save_vz_int
    lda ram_z_subtract,x
    eor #$01
    sta ram_z_subtract,x
    lda #$00
    sta ram_vz_frac,x
@save_vz_int:
    sta ram_vz_int,x
    rts

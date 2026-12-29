; Bank 0: Quadrant and phase forces, group 5 continuation.

; Computes Beginner force-zone octant elevation (ram_beginner_y_delta) and X/Y pull for both players.
; In: zp_rng_state+1, zp_player_phase, zp_player_animation
; Out: A, X, C, Z, N
; Clobbers: Y, V, zp_arg0, zp_local0, zp_local0+1, zp_cursor_x, zp_cursor_y
apply_beginner_surface_forces:
    ldx #$01
@test_player_zone:
    lda #$00
    sta ram_beginner_y_delta,x
    lda ram_x_hi,x
    cmp #$03
    bne @outside_force_zone
    cmp ram_y_hi,x
    bne @outside_force_zone
    lda ram_y_lo,x
    cmp #$48
    bcc @outside_force_zone
    cmp #$70
    bcc @upper_quadrants
    cmp #$98
    bcc @lower_quadrants
@outside_force_zone:
    jmp @next_player
@lower_quadrants:
    ldy #$02
    lda ram_x_lo,x
    cmp #$58
    bcc @outside_force_zone
    cmp #$80
    bcc @enter_quadrant
    cmp #$A8
    bcs @outside_force_zone
    iny
@enter_quadrant:
    jmp @compute_octant
@upper_quadrants:
    ldy #$00
    lda ram_x_lo,x
    cmp #$58
    bcc @outside_force_zone
    cmp #$80
    bcc @compute_octant
    cmp #$A8
    bcs @outside_force_zone
    iny
@compute_octant:
    lda ram_y_lo,x
    sec
    sbc force_origin_y,y
    sta zp_cursor_y
    lda ram_x_lo,x
    sec
    sbc force_origin_x,y
    sta zp_cursor_x
    cmp zp_cursor_y
    php
    tya
    asl a
    plp
    adc #$00
    sta zp_local0
    tay
    cpy #$04
    beq @next_player
    cpy #$03
    beq @next_player
    lda force_distance_y,y
    php
    lda force_distance_x,y
    beq @measure_dx
    bpl @measure_dy
    lda zp_cursor_y
    sec
    sbc zp_cursor_x
    bcs @apply_profile_flip
    eor #$FF
    clc
    adc #$01
    jmp @apply_profile_flip
@measure_dy:
    lda zp_cursor_y
    jmp @apply_profile_flip
@measure_dx:
    lda zp_cursor_x
@apply_profile_flip:
    tay
    plp
    bne @apply_elevation_and_force
    sty zp_arg0
    lda #$27
    sec
    sbc zp_arg0
    tay
@apply_elevation_and_force:
    lda force_profile_x,y
    sta ram_beginner_y_delta,x
    lda zp_rng_state + 1
    and #$03
    sta zp_local0 + 1
    lda force_profile_y,y
    asl a
    ora zp_local0 + 1
    sta zp_local0 + 1
    ldy zp_local0
    lda force_axis_x,y
    bmi @apply_y_force
    beq @accel_pos_x
    lda zp_local0 + 1
    jsr accelerate_negative_x
    jmp @apply_y_force
@accel_pos_x:
    lda zp_local0 + 1
    jsr accelerate_positive_x
@apply_y_force:
    ldy zp_local0
    lda force_axis_y,y
    bmi @next_player
    beq @accel_pos_y
    lda zp_local0 + 1
    jsr accelerate_negative_y
    jmp @next_player
@accel_pos_y:
    lda zp_local0 + 1
    jsr accelerate_positive_y
@next_player:
    dex
    bmi @forces_done
    jmp @test_player_zone
@forces_done:
    rts

force_origin_x:  .byte $58, $80, $58, $80

force_origin_y:  .byte $48, $48, $70, $70

force_distance_x:  .byte $00, $01, $FF, $00, $00, $FF, $01, $00

force_distance_y:  .byte $01, $01, $01, $01, $01, $01, $00, $00

force_axis_x:  .byte $00, $FF, $01, $FF, $FF, $00, $FF, $01

force_axis_y:  .byte $FF, $00, $00, $FF, $FF, $01, $01, $00

force_profile_x:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $01, $02, $02, $03, $03
    .byte $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0C, $0D, $0D, $0E, $0E, $0F, $0F
    .byte $10, $10, $10, $10, $10, $10, $10, $10

force_profile_y:  .byte $01, $01, $01, $01, $01, $01, $01, $01, $02, $02, $02, $02, $02, $02, $02, $02
    .byte $03, $03, $03, $03, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02, $02, $02
    .byte $01, $01, $01, $01, $01, $01, $01, $01

pattern_run_170:
    chr_zero 5
    chr_lit $03, $0F, $1F, $C0, $78, $1E, $0F, $07, $01, $03, $0F, $1F, $7F, $FD, $FE
    chr_ones 1
    chr_lit $9F, $06
    chr_zero 1
    chr_lit $C0, $8F, $61, $96, $EF, $8F, $06
    chr_zero 2
    chr_lit $C0, $E0, $60, $30, $10
    chr_zero 4
    chr_lit $E0, $60, $30, $10
    chr_zero 2
    chr_lit $3F, $3C, $78, $70, $20, $20, $20
    chr_zero 1
    chr_lit $1F, $1C, $38, $30
    chr_zero 4

pattern_run_171:
    chr_zero 3
    chr_lit $80, $80, $C0, $C0, $E0
    chr_zero 4
    chr_lit $40, $78, $5E, $6F, $0C, $0E, $0E, $0F, $1F, $1F, $3F, $3E
    chr_zero 1
    chr_lit $06, $06, $0F, $0F, $1F, $3F, $FE, $F8, $7E, $7F, $3F, $1F
    chr_zero 3
    chr_lit $7F, $3E, $3F, $3F, $1F
    chr_zero 3
    chr_lit $7C, $FC, $FE
    chr_ones 1
    chr_lit $9F, $06
    chr_zero 2
    chr_lit $8C, $60, $96, $EF, $8F, $06
    chr_zero 2

pattern_run_172:
    chr_lit $18, $1C, $1F, $1F, $0F, $07, $01
    chr_zero 1
    chr_lit $08, $0C, $2C, $2E, $07, $06
    chr_zero 3
    chr_lit $70, $FC, $FE, $E2, $F0, $F0, $60
    chr_zero 2
    chr_lit $F0, $3E, $62, $F0, $F0, $60
    chr_zero 13
    chr_lit $01, $03, $03
    chr_zero 2
    chr_lit $0C, $0E, $0F, $1F, $7F, $FE
    chr_zero 3
    chr_lit $06, $07, $8F, $8F, $42

pattern_run_173:
    chr_zero 3
    chr_lit $01, $01, $01
    chr_zero 10
    chr_lit $FE
    chr_ones 2
    chr_lit $F6, $F0, $E0, $E0, $20, $36, $8F, $6F, $F6, $F0, $E0, $60, $20

pattern_run_174:
    chr_lit $0F, $14, $28, $04

; Bank 2: Timed overlay, orbit projection, group sort tests, no-op export target.

; Emits wand-timer overlay (offset $1C) if ram_wand_timer is active, else falls through to actor aux draw.
draw_timed_actor_overlay:
    ldy #$1C
    lda ram_wand_timer
    bne queue_aux_draw_with_param

; Loads actor X's ram_actor_aux with base table offset $00 and falls through to queue_aux_draw_with_param.
queue_aux_draw_zero_param:
    lda ram_actor_aux,x
    ldy #$00

; Resolves timed overlay metasprite and X/Y offsets for (A >> 2) + Y, sets ram_draw_id=$FF, and emits OAM.
queue_aux_draw_with_param:
    sty zp_arg0
    lsr a
    lsr a
    clc
    adc zp_arg0
    tay
    lda #$FF
    sta ram_draw_id,x
    lda zp_oam_cursor
    beq @oam_full
    cpy #$1C
    bcc @lookup_x_offset
    lda #$00
    cpy #$2A
    bcc @apply_x_offset
    cpy #$32
    bcs @apply_x_offset
    lda #$FC
    bne @apply_x_offset
@lookup_x_offset:
    lda timed_x_offsets,y
@apply_x_offset:
    clc
    adc zp_cursor_x
    sta zp_cursor_x
    lda timed_draw_ids,y
    tax
    asl a
    tay
    lda drawing_sources,y
    sec
    sbc zp_oam_cursor
    php
    clc
    adc #$02
    sta zp_src_lo
    lda drawing_sources + 1,y
    adc #$00
    plp
    sbc #$00
    sta zp_src_hi
    lda zp_arg0
    beq @apply_y_offset
    cpx #$0C
    bcc @bias_wand_y_index
    ldx #$0C
@bias_wand_y_index:
    inx
    inx
    inx
    inx
    inx
@apply_y_offset:
    lda zp_cursor_y
    sec
    sbc timed_y_offsets,x
    sta zp_cursor_y
    ldy zp_oam_cursor
    jmp emit_actor_oam_sprite
@oam_full:
    jmp emit_next_visible_actor

timed_draw_ids:  .byte $0A, $0A, $0B, $0B, $0A, $0A, $0C, $0D, $0E, $0D, $0C, $0D, $0E, $0D, $0C, $0D
    .byte $0E, $0D, $0C, $0D, $0E, $0D, $0A, $0A, $0B, $0B, $0A, $0A, $0A, $0A, $0B, $0B
    .byte $0A, $0A, $31, $31, $31, $31, $31, $31, $31, $31, $32, $32, $32, $32, $32, $32
    .byte $32, $32

timed_y_offsets:  .byte $31, $31, $31, $31, $0A, $0A, $0B, $0B, $0A, $0A, $08, $08, $02, $02, $02, $0E
    .byte $0E, $10

timed_x_offsets:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $02, $06, $0A
    .byte $0A, $0A, $0A, $0A, $0A, $0A, $06, $06, $06, $06, $06, $06
; Repeated final X correction; Y must remain below the signed row limit.
    .byte $06

; Steps orbit phase and projects 8 isometric orbit points for actor X into ram_orbit_x/y.
project_orbit_points:
    lda ram_x_subtract,x
    sta zp_local0 + 1
    lda zp_cursor_x
    sec
    sbc #$04
    sta zp_cursor_x
    lda ram_y_subtract,x
    lsr a
    sta zp_arg0 + 1
    lda zp_cursor_y
    clc
    adc #$10
    sta zp_cursor_y
    lda ram_actor_phase,x
    sec
    sbc #$03
    sta ram_actor_phase,x
    tay
    lda orbit_staging_offsets,x
    tax
    lda #$07
    sta zp_arg0
@project_point:
    sty zp_local0 + 2
    cpy #$40
    bcc @y_quadrant_0
    cpy #$80
    bcc @y_quadrant_1
    cpy #$C0
    bcc @y_quadrant_2
    tya
    and #$3F
    tay
    jmp @subtract_orbit_y
@y_quadrant_2:
    tya
    eor #$3F
    tay
    lda orbit_quarter_wave - 128,y
    lsr a
    lsr a
    jsr multiply_orbit_scale_high
    asl a
    clc
    adc zp_cursor_y
    bcc @sub_y_q2_no_carry
    sbc zp_arg0 + 1
    bcs @hide_q2_point
    bcc @store_orbit_y
@sub_y_q2_no_carry:
    sec
    sbc zp_arg0 + 1
    bcs @store_orbit_y
@hide_q2_point:
    jmp @hide_point
@y_quadrant_1:
    tya
    and #$3F
    tay
    lda orbit_quarter_wave,y
    lsr a
    lsr a
    jsr multiply_orbit_scale_high
    asl a
    clc
    adc zp_cursor_y
    bcc @sub_y_q1_no_carry
    sbc zp_arg0 + 1
    bcs @hide_point
    bcc @store_orbit_y
@sub_y_q1_no_carry:
    sec
    sbc zp_arg0 + 1
    bcs @store_orbit_y
    bcc @hide_point
@y_quadrant_0:
    tya
    eor #$3F
    tay
@subtract_orbit_y:
    lda orbit_quarter_wave,y
    lsr a
    lsr a
    jsr multiply_orbit_scale_high
    asl a
    sta zp_local0
    lda zp_cursor_y
    sec
    sbc zp_local0
    bcc @hide_point
    sbc zp_arg0 + 1
    bcs @store_orbit_y
    bcc @hide_point
@store_orbit_y:
    sta ram_orbit_y,x
    ldy zp_local0 + 2
    cpy #$40
    bcc @add_orbit_x
    cpy #$80
    bcc @x_quadrant_1
    cpy #$C0
    bcc @sub_orbit_x
    tya
    eor #$7F
    tay
@sub_orbit_x:
    lda orbit_quarter_wave - 128,y
    lsr a
    jsr multiply_orbit_scale_high
    asl a
    sta zp_local0
    lda zp_cursor_x
    sec
    sbc zp_local0
    bcs @store_orbit_x
    lda #OAM_HIDE_Y
    sta ram_orbit_y,x
    bcc @store_orbit_x
@x_quadrant_1:
    tya
    eor #$7F
    tay
@add_orbit_x:
    lda orbit_quarter_wave,y
    lsr a
    jsr multiply_orbit_scale_high
    asl a
    clc
    adc zp_cursor_x
    bcc @store_orbit_x
@hide_point:
    lda #OAM_HIDE_Y
    sta ram_orbit_y,x
@store_orbit_x:
    sta ram_orbit_x,x
    inx
    lda zp_local0 + 2
    clc
    adc #$20
    tay
    dec zp_arg0
    bmi @orbit_done
    jmp @project_point
@orbit_done:
    rts

orbit_staging_offsets:  .byte $00, $10
; Two trailing orbit bytes are preserved as an unused staging tail.
    .byte $00, $E0

; Unrolled 8-bit shift-and-add multiply returning the scaled high byte of A * (zp_local0 + 1) in A.
; In: A, zp_local0+1
; Out: A, C, Z, N, zp_local0+4, zp_local0+5
; Clobbers: V
multiply_orbit_scale_high:
    sta zp_local0 + 4
    lda zp_local0 + 1
    sta zp_local0 + 5
    lda #$00
    lsr zp_local0 + 4
    bcc @shift_bit_0
    adc zp_local0 + 5
@shift_bit_0:
    lsr a
    lsr zp_local0 + 4
    bcc @shift_bit_1
    adc zp_local0 + 5
@shift_bit_1:
    lsr a
    lsr zp_local0 + 4
    bcc @shift_bit_2
    adc zp_local0 + 5
@shift_bit_2:
    lsr a
    lsr zp_local0 + 4
    bcc @shift_bit_3
    adc zp_local0 + 5
@shift_bit_3:
    lsr a
    lsr zp_local0 + 4
    bcc @shift_bit_4
    adc zp_local0 + 5
@shift_bit_4:
    lsr a
    lsr zp_local0 + 4
    bcc @shift_bit_5
    adc zp_local0 + 5
@shift_bit_5:
    lsr a
    lsr zp_local0 + 4
    bcc @shift_bit_6
    adc zp_local0 + 5
@shift_bit_6:
    lsr a
    lsr zp_local0 + 4
    bcc @shift_bit_7
    adc zp_local0 + 5
@shift_bit_7:
    lsr a
    rts

orbit_quarter_wave:  .byte $00, $06, $0C, $12, $19, $1F, $25, $2B, $31, $38, $3E, $44, $4A, $50, $56, $5C
    .byte $61, $67, $6D, $73, $78, $7E, $83, $88, $8E, $93, $98, $9D, $A2, $A7, $AB, $B0
    .byte $B5, $B9, $BD, $C1, $C5, $C9, $CD, $D1, $D4, $D8, $DB, $DE, $E1, $E4, $E7, $EA
    .byte $EC, $EE, $F1, $F3, $F4, $F6, $F8, $F9, $FB, $FC, $FD, $FE, $FE, $FF, $FF, $FF

; No-op Bank 2 return stub targeted by export_unused_return.
; In: none
; Out: none
; Clobbers: none
unused_return:
    rts

; Swaps adjacent visible slots if non-group actor Y lies before aerial group X's anchor in both X and Y.
; In: X, Y, zp_local0+4
; Out: A, X, C, Z, N, V
; Clobbers: Y
test_group_first_draw_swap:
    lda ram_actor_aux,x
    tax
    lda ram_x_lo,y
    sec
    sbc ram_group_x_lo,x
    lda ram_x_hi,y
    sbc ram_group_x_hi,x
    bcs visible_slot_swap_done
    lda ram_y_lo,y
    sec
    sbc ram_group_y_lo,x
    lda ram_y_hi,y
    sbc ram_group_y_hi,x
    bcs visible_slot_swap_done

; Swaps the adjacent visible actor slot pair at ram_visible_slots[zp_local0 + 4..+5].
swap_adjacent_visible_slots:
    ldy zp_local0 + 4
    ldx ram_visible_slots,y
    lda ram_visible_slots + 1,y
    sta ram_visible_slots,y
    txa
    sta ram_visible_slots + 1,y

; Shared return epilogue for aerial-group depth-sort slot swap tests.
visible_slot_swap_done:
    rts

; Swaps adjacent visible slots if non-group actor X is at or past aerial group Y's anchor in X or Y.
; In: X, Y, zp_local0+4
; Out: A, Y, C, Z, N, V
; Clobbers: X
test_group_second_draw_swap:
    lda ram_actor_aux,y
    tay
    lda ram_x_lo,x
    sec
    sbc ram_group_x_lo,y
    lda ram_x_hi,x
    sbc ram_group_x_hi,y
    bcs swap_adjacent_visible_slots
    lda ram_y_lo,x
    sec
    sbc ram_group_y_lo,y
    lda ram_y_hi,x
    sbc ram_group_y_hi,y
    bcs swap_adjacent_visible_slots
    rts

; Bank 1: Diagonal profiles, property pages and major-axis control readers.

; Sixteen 16-entry diagonal sub-cell height-drop curves (0..18 pixels).
diagonal_page_a:
    .byte  8,  8,  8,  8,  8,  8,  8,  8,  7,  6,  5,  4,  3,  2,  1,  0
    .byte 11, 10,  9,  8,  7,  6,  5,  4,  3,  3,  2,  2,  1,  1,  0,  0
    .byte  3,  3,  2,  2,  1,  1,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0
    .byte  3,  3,  2,  2,  1,  1,  0,  0,  0,  0,  1,  1,  2,  2,  3,  3
    .byte  0,  0,  1,  1,  2,  2,  3,  3,  4,  6,  7,  9, 10, 12, 13, 15
    .byte 15, 14, 13, 12, 11, 10,  9,  8,  7,  6,  5,  4,  3,  2,  1,  0
    .byte  0,  0,  0,  0,  0,  0,  0,  0,  0,  1,  2,  3,  4,  5,  6,  7
    .byte 14, 13, 12, 11, 10,  9,  8,  7,  7,  6,  5,  4,  3,  2,  1,  0
    .byte 12, 11, 11, 10,  9,  9,  8,  7,  6,  5,  4,  4,  3,  2,  1,  0
    .byte 18, 17, 16, 15, 15, 14, 13, 12, 11,  9,  8,  6,  5,  3,  2,  0
    .byte 12, 10,  9,  7,  6,  4,  3,  1,  0,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  1,  1,  2,  2,  3,  3
    .byte  0,  0,  1,  1,  2,  2,  3,  3,  4,  5,  6,  7,  8,  9, 10, 11
    .byte  4,  4,  4,  4,  4,  4,  4,  4,  3,  3,  2,  2,  1,  1,  0,  0
    .byte  0,  0,  1,  1,  2,  2,  3,  3,  4,  4,  5,  5,  6,  6,  7,  7
    .byte  0,  0,  0,  0,  0,  0,  0,  0,  8,  8,  8,  8,  8,  8,  8,  8
    .assert * - diagonal_page_a = 16 * 16, error, "diagonal_page_a size"

; Sixteen 16-byte diagonal surface-property rows (8 low-half bytes, then 8 high-half bytes).
.macro prop_halves lo_val, hi_val
    .repeat 8
        .byte lo_val
    .endrepeat
    .repeat 8
        .byte hi_val
    .endrepeat
.endmacro

diagonal_page_b:
    prop_halves $03, $04
    prop_halves $04, $01
    prop_halves $01, $03
    prop_halves $01, $02
    prop_halves $02, $07
    prop_halves $04, $04
    prop_halves $03, $07
    prop_halves $04, $04
    prop_halves $04, $04
    prop_halves $04, $04
    prop_halves $04, $03
    prop_halves $03, $02
    prop_halves $02, $07
    prop_halves $03, $02
    prop_halves $02, $02
    prop_halves $06, $06
    .assert * - diagonal_page_b = 16 * 16, error, "diagonal_page_b size"

diagonal_extension_a:
    .byte  8,  8,  8,  8,  8,  8,  8,  8,  0,  0,  0,  0,  0,  0,  0,  0
    .byte  7,  7,  6,  6,  5,  5,  4,  4,  3,  3,  2,  2,  1,  1,  0,  0
    .assert * - diagonal_extension_a = 32, error, "diagonal_extension_a size"

diagonal_extension_b:
    .repeat 32
        .byte $09
    .endrepeat

; Decodes Y-major terrain stream control opcodes ($40..$7F): drops, RLE repeats, flags, and checkpoints.
decode_y_major_control:
    cpx #TERRAIN_CTRL_SOLID_HI
    bcc surface_ctrl_subtract_drop
    beq surface_ctrl_force_solid_hi
    cpx #TERRAIN_CTRL_SOLID_LO
    beq surface_ctrl_force_solid_lo
    cpx #TERRAIN_CTRL_CHECKPOINT
    beq surface_ctrl_set_input_work
    cpx #TERRAIN_CTRL_CLEAR_CP
    beq surface_ctrl_clear_input_work
    cpx #TERRAIN_CTRL_REPEAT_BASE
    bcc surface_ctrl_subtract_drop
    cpx #TERRAIN_CTRL_PHASE_OFF
    bcc @repeat_y_cell
    bne @test_enable_phase
    jmp surface_ctrl_clear_probe_work
@test_enable_phase:
    cpx #TERRAIN_CTRL_PHASE_ON
    bne @test_raise_height
    jmp surface_ctrl_enable_probe_work
@test_raise_height:
    cpx #TERRAIN_CTRL_RAISE_1C
    bne @test_probe_slot
    jmp surface_ctrl_raise_height_1c
@test_probe_slot:
    cpx #TERRAIN_CTRL_NO_INTERVAL
    bcs @update_probe_slot
    iny
    rts
@update_probe_slot:
    jmp surface_ctrl_clear_probe_slot
@repeat_y_cell:
    lda surface_repeat_counts - TERRAIN_CTRL_REPEAT_BASE,x
    sta zp_name_key
    iny
    lda zp_surface_distance
    beq surface_ctrl_dispatch_current
    lda (zp_src_lo),y
    and #$7F
    tax
@step_repeat_y:
    jsr subtract_y_major_step
    dec zp_name_key
    beq @finish_repeat_y
    dey
    dec zp_surface_distance
    beq surface_ctrl_dispatch_current
    bne @step_repeat_y
@finish_repeat_y:
    dec zp_surface_distance
    bne @resume_y_walk
    pla
    pla
    jmp surface_read_column_control
@resume_y_walk:
    rts

; Drops control-decoder return address and dispatches the current stream cell byte directly.
surface_ctrl_dispatch_current:
    pla
    pla
    lda (zp_src_lo),y
    jmp surface_dispatch_cell_handler

; Subtracts 16-bit extended_drop[X - $40] from zp_surface_height and advances stream offset Y.
surface_ctrl_subtract_drop:
    lda zp_surface_height_lo
    sec
    sbc extended_drop_lo - TERRAIN_CTRL_BASE,x
    sta zp_surface_height_lo
    lda zp_surface_height_hi
    sbc extended_drop_hi - TERRAIN_CTRL_BASE,x
    sta zp_surface_height_hi
    iny
    rts

; Control TERRAIN_CTRL_SOLID_HI ($5A): pops control-decoder return and dispatches high-bit flat solid cell ($83).
surface_ctrl_force_solid_hi:
    pla
    pla
    lda #TERRAIN_CELL_FLAT_HI
    jmp surface_dispatch_cell_handler

; Control TERRAIN_CTRL_SOLID_LO ($5B): pops control-decoder return and dispatches low flat solid cell ($03).
surface_ctrl_force_solid_lo:
    pla
    pla
    lda #TERRAIN_CELL_FLAT_LO
    jmp surface_dispatch_cell_handler

; Control $5F: loads the next stream byte (checkpoint ID) into zp_input_state and advances Y by 2.
surface_ctrl_set_input_work:
    iny
    lda (zp_src_lo),y
    sta zp_input_state
    iny
    rts

; Control $60: clears pending checkpoint ID (zp_input_state = $FF) and advances Y.
surface_ctrl_clear_input_work:
    lda #$FF
    sta zp_input_state
    iny
    rts

; Subtracts 16-bit y_drop[X] from zp_surface_height and advances Y (by 2 for parameterized cell $3B).
; In: X, Y, zp_surface_height_lo, zp_surface_height_hi
; Out: A, Y, C, Z, N, V, zp_surface_height_lo, zp_surface_height_hi
; Clobbers: none
subtract_y_major_step:
    lda zp_surface_height_lo
    sec
    sbc y_drop_lo,x
    sta zp_surface_height_lo
    lda zp_surface_height_hi
    sbc y_drop_hi,x
    sta zp_surface_height_hi
    iny
    cpx #TERRAIN_CELL_MOVING
    bne @step_y_done
    iny
@step_y_done:
    rts

; Control $71: sets zp_pending_player_phase = 1 (normal surface phase) and advances Y.
surface_ctrl_enable_probe_work:
    lda #$01
    sta zp_pending_player_phase
    iny
    rts

; Control $70: clears zp_pending_player_phase = 0 (ice/boost surface phase) and advances Y.
surface_ctrl_clear_probe_work:
    lda #$00
    sta zp_pending_player_phase
    iny
    rts

; Decodes X-major terrain stream control opcodes ($40..$7F): drops, RLE repeats, flags, and checkpoints.
decode_x_major_control:
    cpx #TERRAIN_CTRL_SOLID_HI
    bcc surface_ctrl_subtract_drop
    beq surface_ctrl_force_solid_hi
    cpx #TERRAIN_CTRL_SOLID_LO
    beq surface_ctrl_force_solid_lo
    cpx #TERRAIN_CTRL_CHECKPOINT
    beq surface_ctrl_set_input_work
    cpx #TERRAIN_CTRL_CLEAR_CP
    beq surface_ctrl_clear_input_work
    cpx #TERRAIN_CTRL_REPEAT_BASE
    bcc surface_ctrl_subtract_drop
    cpx #TERRAIN_CTRL_PHASE_OFF
    bcc @repeat_x_cell
    beq surface_ctrl_clear_probe_work
    cpx #TERRAIN_CTRL_PHASE_ON
    beq surface_ctrl_enable_probe_work
    cpx #TERRAIN_CTRL_RAISE_1C
    bne @test_probe_slot
    jmp surface_ctrl_raise_height_1c
@test_probe_slot:
    cpx #TERRAIN_CTRL_NO_INTERVAL
    bcs @update_probe_slot
    iny
    rts
@update_probe_slot:
    jmp surface_ctrl_clear_probe_slot
@repeat_x_cell:
    lda surface_repeat_counts - TERRAIN_CTRL_REPEAT_BASE,x
    sta zp_name_key
    iny
    lda zp_surface_distance
    bne @begin_repeat_x
    jmp surface_ctrl_dispatch_current
@begin_repeat_x:
    lda (zp_src_lo),y
    and #$7F
    tax
@step_repeat_x:
    jsr subtract_x_major_step
    dec zp_name_key
    beq @finish_repeat_x
    dey
    dec zp_surface_distance
    bne @step_repeat_x
    jmp surface_ctrl_dispatch_current
@finish_repeat_x:
    dec zp_surface_distance
    bne @resume_x_walk
    pla
    pla
    jmp surface_check_cell_control
@resume_x_walk:
    rts

; Subtracts 16-bit x_drop[X] from zp_surface_height and advances Y (by 2 for parameterized cell $3B).
; In: X, Y, zp_surface_height_lo, zp_surface_height_hi
; Out: A, Y, C, Z, N, V, zp_surface_height_lo, zp_surface_height_hi
; Clobbers: none
subtract_x_major_step:
    lda zp_surface_height_lo
    sec
    sbc x_drop_lo,x
    sta zp_surface_height_lo
    lda zp_surface_height_hi
    sbc x_drop_hi,x
    sta zp_surface_height_hi
    iny
    cpx #TERRAIN_CELL_MOVING
    bne @step_x_done
    iny
@step_x_done:
    rts

; Control TERRAIN_CTRL_RAISE_1C ($73): adds $1C to 16-bit zp_surface_height and advances Y.
surface_ctrl_raise_height_1c:
    lda zp_surface_height_lo
    clc
    adc #$1C
    sta zp_surface_height_lo
    bcc @advance_stream
    inc zp_surface_height_hi
@advance_stream:
    iny
    rts

; Controls $7E/$7F: clears zp_probe_slot to $FF (Z=1, $7E) or loads next byte as phase-interval slot ($7F).
surface_ctrl_clear_probe_slot:
    .assert TERRAIN_CTRL_NO_INTERVAL + 1 = TERRAIN_CTRL_INTERVAL, error, "interval controls must be $7E/$7F"
    bne @load_probe_slot
    lda #$FF
    sta zp_probe_slot
    iny
    rts
@load_probe_slot:
    iny
    lda (zp_src_lo),y
    sta zp_probe_slot
    iny
    rts

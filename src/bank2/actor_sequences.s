; Bank 2: Return to origin and path reader.

; Snaps actor X to cell center, picks step toward saved origin in zp_arg0, or resumes STATE_PATH_MOVER.
steer_to_saved_origin:
    lda ram_x_lo,x
    and #$F8
    ora #$04
    sta ram_x_lo,x
    lda ram_y_lo,x
    and #$F8
    ora #$04
    sta ram_y_lo,x
    lda #$00
    sta ram_x_frac,x
    sta ram_y_frac,x
    ldy #$00
    lda ram_x_lo,x
    sec
    sbc ram_origin_x_lo,x
    sta zp_arg0
    lda ram_x_hi,x
    sbc ram_origin_x_hi,x
    ora zp_arg0
    beq @save_x_axis_dir
    .assert PATH_NEG_X = 1, error, "INY must set PATH_NEG_X"
    iny
    bcs @save_x_axis_dir
    ldy #PATH_POS_X
@save_x_axis_dir:
    sty zp_arg0
    ldy #$00
    lda ram_y_lo,x
    sec
    sbc ram_origin_y_lo,x
    sta zp_arg0 + 1
    lda ram_y_hi,x
    sbc ram_origin_y_hi,x
    ora zp_arg0 + 1
    beq @check_origin_reached
    ldy #PATH_NEG_Y
    bcs @pick_y_axis_dir
    ldy #PATH_POS_Y
@pick_y_axis_dir:
    lda zp_arg0
    beq @use_y_axis_dir
    lda zp_rng_state + 1
    and #$08
    beq @keep_x_axis_dir
@use_y_axis_dir:
    sty zp_arg0
@keep_x_axis_dir:
    rts
@check_origin_reached:
    lda zp_arg0
    beq @resume_path_mover
    rts
@resume_path_mover:
    sta ram_actor_phase,x
    lda ram_origin_path,x
    sta ram_actor_aux,x
    lda #STATE_PATH_MOVER
    sta ram_actor_state,x
    rts

; Fetches next directional command from path_programs[ram_actor_aux[X]] into zp_arg0 (handling $FF jumps).
; In: X, zp_rng_state+1
; Out: A, Y, C, Z, N, zp_arg0
; Clobbers: V, zp_arg0+1
read_actor_sequence:
    ldy ram_actor_aux,x
    cpy #$FF
    beq steer_to_saved_origin
    lda path_programs,y
    cmp #PATH_LOOP
    beq @jump_sequence_offset
    sta zp_arg0
    inc ram_actor_aux,x
    rts
@jump_sequence_offset:
    iny
    lda path_programs,y
    sta ram_actor_aux,x
    jmp read_actor_sequence

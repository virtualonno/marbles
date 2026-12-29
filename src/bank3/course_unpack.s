; Bank 3: Course upload, byte emitter, seed and stream directory.

; Copies course_pattern_seed into ram_overlay_seed and unpacks RLE course CHR stream to PPU.
; In: zp_course
; Out: X, Y, Z, N, zp_arg0
; Clobbers: A, C, zp_arg0+1, zp_input_state, zp_src_lo, zp_src_hi
upload_course_patterns:
    ldx #$1F
@copy_overlay_seed:
    lda course_pattern_seed,x
    sta ram_overlay_seed,x
    dex
    bpl @copy_overlay_seed
    lda zp_course
    asl a
    tay
    lda course_chr_sources,y
    sta zp_src_lo
    lda course_chr_sources + 1,y
    sta zp_src_hi
    ldy #$00
@begin_tile:
    lda #CHR_TILE_BYTES
    sta zp_arg0
@read_token:
    lda (zp_src_lo),y
    beq @read_run_count
    cmp #CHR_RUN_ONES
    beq @read_run_count
    jsr emit_course_pattern_byte
    iny
    bne @after_literal_inc
    inc zp_src_hi
@after_literal_inc:
    dec zp_arg0
    bpl @read_token
    dex
    bne @begin_tile
    rts
@read_run_count:
    sta zp_arg0 + 1
    iny
    bne @fetch_run_count
    inc zp_src_hi
@fetch_run_count:
    lda (zp_src_lo),y
    tax
    iny
    bne @load_run_value
    inc zp_src_hi
@load_run_value:
    lda zp_arg0 + 1
@emit_run_byte:
    jsr emit_course_pattern_byte
    dec zp_arg0
    bmi @run_crosses_tile
@consume_run_count:
    dex
    bne @emit_run_byte
    beq @read_token
@run_crosses_tile:
    lda #CHR_TILE_BYTES
    sta zp_arg0
    lda zp_arg0 + 1
    jmp @consume_run_count

; Sets PPUADDR to tile A*16 at tile start (nonlocal exit on A=0), else streams pattern byte A to PPUDATA.
; In: A, zp_arg0
; Out: none
; Clobbers: A, C, Z, N, zp_input_state
emit_course_pattern_byte:
    pha
    lda zp_arg0
    cmp #CHR_TILE_BYTES
    beq @set_tile_address
    pla
    sta PPUDATA
    rts
@set_tile_address:
    pla
    sta zp_input_state
    beq @end_stream
    pha
    lda #$00
    asl zp_input_state
    rol a
    asl zp_input_state
    rol a
    asl zp_input_state
    rol a
    asl zp_input_state
    rol a
    sta PPUADDR
    lda zp_input_state
    sta PPUADDR
    pla
    rts
@end_stream:
    ; Zero tile index discards caller return address for a nonlocal exit.
    pla
    pla
    rts

; Eight OamEntry records staging the 2x2 intro time-award digit tiles.
course_pattern_seed:
    oam_entry $3F, $01, OAM_PAL_2, $C4
    oam_entry $47, $01, OAM_PAL_2, $C4
    oam_entry $3F, $01, OAM_PAL_2, $C8
    oam_entry $47, $01, OAM_PAL_2, $C8
    oam_entry $3F, $01, OAM_PAL_2, $D0
    oam_entry $47, $01, OAM_PAL_2, $D0
    oam_entry $3F, $01, OAM_PAL_2, $D4
    oam_entry $47, $01, OAM_PAL_2, $D4

course_chr_sources:  .word course_chr_00, course_chr_01, course_chr_02, course_chr_03
    .word course_chr_04, course_chr_05

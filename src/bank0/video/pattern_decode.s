; Bank 0: Actor and schedule selectors, unpack_pattern_runs.

; Configures 80-byte actor CHR upload into ram_pattern_buffer for slot X and unpacks its RLE stream.
; In: X
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_src_lo, zp_src_hi, zp_upload_gate, zp_upload_dest_lo, zp_upload_dest_hi, zp_upload_src_lo, zp_upload_src_hi, zp_upload_length
; Clobbers: zp_arg0+1, zp_local0
unpack_actor_patterns:
    lda ram_draw_id,x
    sec
    sbc #$17
    cmp #$20
    bcc @source_index_ready
    sbc #$0B
    cmp #$17
    bcc @source_index_ready
    sbc #$04
@source_index_ready:
    asl a
    tay
    lda actor_pattern_sources,y
    sta zp_src_lo
    lda #<ram_pattern_buffer
    sta zp_upload_src_lo
    lda actor_pattern_sources + 1,y
    sta zp_src_hi
    lda #>ram_pattern_buffer
    sta zp_upload_src_hi
    lda ram_draw_param,x
    asl a
    asl a
    asl a
    asl a
    sta zp_upload_dest_lo
    lda ram_draw_param,x
    lsr a
    lsr a
    lsr a
    lsr a
    ora #$10
    sta zp_upload_dest_hi
    lda #$00
    sta zp_upload_gate
    lda #$50
    sta zp_upload_length
    jmp unpack_pattern_runs

; Dispatches pending actor or scheduled course CHR RLE decode into ram_pattern_buffer.
; In: zp_nmi_mode, zp_pattern_step, zp_pattern_group
; Out: A, X, C, Z, N
; Clobbers: Y, V, zp_arg0, zp_arg0+1, zp_local0, zp_src_lo, zp_src_hi, zp_upload_gate, zp_upload_dest_lo, zp_upload_dest_hi, zp_upload_src_lo, zp_upload_src_hi, zp_upload_length
prepare_pattern_step:
    ldx ram_pattern_actor
    bne unpack_actor_patterns
    lda zp_nmi_mode
    cmp #NMI_MODE_PATTERN
    bne decode_pattern_rle_done
    lda zp_pattern_step
    bmi decode_pattern_rle_done
    ldy zp_pattern_group
    clc
    adc pattern_group_bases,y
    tax
    lda pattern_sources_lo,x
    sta zp_src_lo
    lda pattern_sources_hi,x
    sta zp_src_hi
    lda pattern_sizes,x
    asl a
    asl a

; Initializes RLE decode of A output bytes from (zp_src_lo) into ram_pattern_buffer (X=Y=0).
unpack_pattern_runs:
    sta zp_arg0
    ldx #$00
    ldy #$00

; Decodes next RLE token from (zp_src_lo),y into ram_pattern_buffer,x ($00/$FF start fill runs).
decode_pattern_rle_byte:
    lda (zp_src_lo),y
    beq emit_pattern_rle_run
    cmp #$FF
    beq emit_pattern_rle_run
    sta ram_pattern_buffer,x
    inx
    iny
    dec zp_arg0
    bne decode_pattern_rle_byte

; Shared RTS exit for pattern RLE decode and prepare_pattern_step early returns.
decode_pattern_rle_done:
    rts

; Expands an RLE fill run of byte A ($00/$FF) and next count byte into ram_pattern_buffer,x.
emit_pattern_rle_run:
    sta zp_arg0 + 1
    iny
    lda (zp_src_lo),y
    sta zp_local0
    lda zp_arg0 + 1
@write_rle_fill:
    sta ram_pattern_buffer,x
    inx
    dec zp_arg0
    beq decode_pattern_rle_done
    dec zp_local0
    bne @write_rle_fill
    iny
    jmp decode_pattern_rle_byte

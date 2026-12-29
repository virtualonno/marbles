; Bank 2: OAM rows, reverse NT expansion and attribute merging.

; Emits course row-aligned overlay sprites from zp_row_sprite tables into OAM, then prepares a background row.
; In: zp_frame_counter, zp_scroll_y, zp_oam_cursor, zp_camera_lo, zp_camera_hi, zp_row_camera_offset, zp_row_index, zp_row_lo_table, zp_row_lo_table+1, zp_attr_table, zp_attr_table+1, zp_row_sprite_lo_table, zp_row_sprite_lo_table+1, zp_row_hi_table, zp_row_hi_table+1, zp_row_sprite_hi_table, zp_row_sprite_hi_table+1
; Out: A, X, C, Z, N, V, zp_arg0, zp_oam_cursor
; Clobbers: Y, zp_arg0+1, zp_local0, zp_name_key, zp_src_lo, zp_src_hi, zp_cursor_y
build_scroll_row:
    lda zp_camera_lo
    clc
    adc #$08
    sta zp_arg0
    lda zp_camera_hi
    adc #$00
    lsr a
    ror zp_arg0
    lsr a
    ror zp_arg0
    lsr a
    ror zp_arg0
    ldx zp_oam_cursor
    beq @skip_row_sprites
    ldy #$08
    lda #$1B
    sta zp_local0
    lda zp_arg0
    cmp #$20
    bcs @compute_sprite_y
    cmp #$02
    bcc @skip_row_sprites
    sta zp_local0
    lda #$21
    sec
    sbc zp_arg0
    asl a
    asl a
    asl a
    tay
    sec
    lda #$20
    bne @compute_sprite_y
@skip_row_sprites:
    jmp @commit_row_oam
@compute_sprite_y:
    sbc #$20
    sty zp_arg0
    tay
    lda #$FF
    sec
    sbc zp_scroll_y
    and #$07
    clc
    adc zp_arg0
    sec
    sbc #$08
    bcs @start_sprite_stream
    dec zp_local0
    beq @commit_row_oam
    iny
    clc
    adc #$08
@start_sprite_stream:
    sta zp_cursor_y
    lda (zp_row_sprite_lo_table),y
    sta zp_src_lo
    lda (zp_row_sprite_hi_table),y
    sta zp_src_hi
    ldy #$00
@emit_row_sprite:
    lda (zp_src_lo),y
    beq @advance_sprite_row
    sta ram_oam_tile,x
    iny
    lda (zp_src_lo),y
    sta ram_oam_attr,x
    iny
    lda (zp_src_lo),y
    sta ram_oam_x,x
    lda zp_cursor_y
    sta ram_oam,x
    inx
    inx
    inx
    inx
    beq @commit_row_oam
    iny
    jmp @emit_row_sprite
@advance_sprite_row:
    lda zp_cursor_y
    clc
    adc #$08
    sta zp_cursor_y
    iny
    dec zp_local0
    bne @emit_row_sprite
@commit_row_oam:
    stx zp_oam_cursor
    jmp prepare_background_row

; Fills all 32 bytes of ram_scroll_row with blank tile $00 for rows above course start.
clear_scroll_row_blank:
    ldy #$1F
    lda #$00
@zero_scroll_tile:
    sta ram_scroll_row,y
    dey
    bpl @zero_scroll_tile

; Shared return epilogue for even-frame skips and blank scroll-row clears.
prepare_background_row_done:
    rts

; On odd frames, selects the course row RLE stream for zp_camera + zp_row_camera_offset and begins decoding.
prepare_background_row:
    lda zp_frame_counter
    lsr a
    bcc prepare_background_row_done
    lda zp_camera_lo
    clc
    adc zp_row_camera_offset
    sta zp_arg0
    lda zp_camera_hi
    adc #$00
    lsr a
    ror zp_arg0
    lsr a
    ror zp_arg0
    lsr a
    ror zp_arg0
    lda zp_arg0
    cmp #$20
    bcc clear_scroll_row_blank
    sec
    sbc #$20
    sta zp_name_key
    tay
    lda (zp_row_lo_table),y
    sta zp_src_lo
    lda (zp_row_hi_table),y
    sta zp_src_hi
    ldy #$00
    ldx #$1F
    jmp decode_course_row_rle

; Writes literal tile A into ram_scroll_row[X], advancing Y and looping or merging attributes when complete.
emit_literal_scroll_tile:
    sta ram_scroll_row,x
    iny
    dex
    bpl decode_course_row_rle
    jmp merge_course_attributes

; Branch trampoline dispatching RLE opcode $6x to fill_next_byte_tile_run.
branch_repeat_next_tile:
    jmp fill_next_byte_tile_run

; Branch trampoline dispatching RLE opcode $5x to fill_ascending_tile_run.
branch_ascending_tile_run:
    jmp fill_ascending_tile_run

; Decodes reverse-order course nametable RLE tokens ($FF escape + opcode/count) into ram_scroll_row.
decode_course_row_rle:
    lda (zp_src_lo),y
    cmp #COURSE_ROW_ESC
    bne emit_literal_scroll_tile
    iny
    lda (zp_src_lo),y
    pha
    sty zp_arg0
    and #ROW_COUNT_MASK
    tay
    pla
    and #ROW_OP_MASK
    .assert ROW_OP_ALT_16 = 0, error, "ROW_OP_ALT_16 must be 0 for BEQ dispatch"
    beq fill_alternating_16_17
    cmp #(ROW_OP_BLANK << 4)
    beq @fill_blank
    cmp #(ROW_OP_FILL_20 << 4)
    beq fill_scroll_tile_run
    cmp #(ROW_OP_FILL_97 << 4)
    beq @fill_97
    cmp #(ROW_OP_CYCLE_ABC << 4)
    beq fill_triple_0a_0b_0c_run
    cmp #(ROW_OP_ASCENDING << 4)
    beq branch_ascending_tile_run
    cmp #(ROW_OP_REPEAT << 4)
    beq branch_repeat_next_tile
    cmp #(ROW_OP_FILL_D7 << 4)
    beq @fill_d7
    cmp #(ROW_OP_ALT_AA << 4)
    beq fill_alternating_aa_ab
    cmp #(ROW_OP_ALT_F2 << 4)
    beq @begin_pair_f2
    cmp #(ROW_OP_ALT_49 << 4)
    beq @begin_pair_49
    cmp #(ROW_OP_ALT_DD << 4)
    beq @alternate_dd_de
    cmp #(ROW_OP_ALT_BLANK_D7 << 4)
    beq @alternate_blank_d7
    .assert ROW_OP_FILL_50 = $D, error, "ROW_OP_FILL_50 default fallthrough"
    lda #$50
    jmp fill_scroll_tile_run
@alternate_blank_d7:
    lda #$00
@emit_blank_d7:
    sta ram_scroll_row,x
    eor #$D7
    dex
    dey
    bne @emit_blank_d7
    jmp check_scroll_row_end
@alternate_dd_de:
    lda #$DD
@emit_dd_de:
    sta ram_scroll_row,x
    eor #$03
    dex
    dey
    bne @emit_dd_de
    jmp check_scroll_row_end
@begin_pair_49:
    lda #$49
    jmp fill_alternating_pair_run
@begin_pair_f2:
    lda #$F2
    jmp fill_alternating_pair_run
@fill_d7:
    lda #$D7
    jmp fill_scroll_tile_run
@fill_97:
    lda #$97
    jmp fill_scroll_tile_run
@fill_blank:
    lda #$00

; Writes Y copies of tile A (including opcode $2x's literal $20) downward into ram_scroll_row.
fill_scroll_tile_run:
    sta ram_scroll_row,x
    dex
    dey
    bne fill_scroll_tile_run
    beq check_scroll_row_end

; Emits Y alternating $AA/$AB tiles for RLE opcode $8x via fill_alternating_pair_run.
fill_alternating_aa_ab:
    lda #$AA
    jmp fill_alternating_pair_run

; Loads tile $16 for RLE opcode $0x and falls through to alternate $16/$17.
fill_alternating_16_17:
    lda #$16

; Writes Y alternating (A, A^1) tiles downward into ram_scroll_row, then checks row completion.
fill_alternating_pair_run:
    sta ram_scroll_row,x
    eor #$01
    dex
    dey
    bne fill_alternating_pair_run
    jmp check_scroll_row_end

; Writes Y cycling $0A/$0B/$0C tiles downward into ram_scroll_row for RLE opcode $4x.
fill_triple_0a_0b_0c_run:
    lda #$0A
    sta ram_scroll_row,x
    dex
    dey
    beq check_scroll_row_end
    lda #$0B
    sta ram_scroll_row,x
    dex
    dey
    beq check_scroll_row_end
    lda #$0C
    sta ram_scroll_row,x
    dex
    dey
    bne fill_triple_0a_0b_0c_run
    jmp check_scroll_row_end

; Fetches start tile and writes Y incrementing tile IDs downward into ram_scroll_row (opcode $5x).
fill_ascending_tile_run:
    sty zp_arg0 + 1
    ldy zp_arg0
    iny
    sty zp_arg0
    lda (zp_src_lo),y
    ldy zp_arg0 + 1
@emit_ascending_tile:
    sta ram_scroll_row,x
    clc
    adc #$01
    dex
    dey
    bne @emit_ascending_tile
    jmp check_scroll_row_end

; Fetches the next RLE stream byte and repeats it Y times into ram_scroll_row (opcode $6x).
fill_next_byte_tile_run:
    sty zp_arg0 + 1
    ldy zp_arg0
    iny
    sty zp_arg0
    lda (zp_src_lo),y
    ldy zp_arg0 + 1
    jmp fill_scroll_tile_run

; Continues RLE decode while X < $20, merges attributes on X = $FF, or halts cycling PPUMASK on overrun.
check_scroll_row_end:
    cpx #$20
    bcs @verify_row_underflow
    ldy zp_arg0
    iny
    jmp decode_course_row_rle
@verify_row_underflow:
    cpx #$FF
    beq merge_course_attributes
    lda #$00
    sta PPUCTRL
    lda #(PPUMASK_BG_ENABLE | PPUMASK_SPR_LEFT | PPUMASK_BG_LEFT | PPUMASK_GRAYSCALE)
@halt_row_overrun:
    sta PPUMASK
    clc
    adc #$01
    jmp @halt_row_overrun

; Merges the half-row nibbles for zp_name_key into ram_attr_shadow and ram_scroll_attributes[0..7].
merge_course_attributes:
    lda zp_name_key
    lsr a
    lsr a
    asl a
    tay
    lda (zp_attr_table),y
    sta zp_src_lo
    iny
    lda (zp_attr_table),y
    sta zp_src_hi
    lda zp_row_index
    lsr a
    lsr a
    sta zp_arg0
    asl a
    asl a
    asl a
    tax
    ldy #$00
    lda zp_name_key
    and #$02
    beq @merge_src_lo
    lda zp_row_index
    and #$02
    beq @merge_hi_to_lo
@merge_hi_to_hi:
    lda (zp_src_lo),y
    and #$F0
    sta zp_arg0
    lda ram_attr_shadow,x
    and #$0F
    ora zp_arg0
    sta ram_attr_shadow,x
    sta ram_scroll_attributes,y
    inx
    iny
    cpy #$08
    bne @merge_hi_to_hi
    rts
@merge_hi_to_lo:
    lda (zp_src_lo),y
    lsr a
    lsr a
    lsr a
    lsr a
    sta zp_arg0
    lda ram_attr_shadow,x
    and #$F0
    ora zp_arg0
    sta ram_attr_shadow,x
    sta ram_scroll_attributes,y
    inx
    iny
    cpy #$08
    bne @merge_hi_to_lo
    rts
@merge_src_lo:
    lda zp_row_index
    and #$02
    beq @merge_lo_to_lo
@merge_lo_to_hi:
    lda (zp_src_lo),y
    asl a
    asl a
    asl a
    asl a
    sta zp_arg0
    lda ram_attr_shadow,x
    and #$0F
    ora zp_arg0
    sta ram_attr_shadow,x
    sta ram_scroll_attributes,y
    inx
    iny
    cpy #$08
    bne @merge_lo_to_hi
    rts
@merge_lo_to_lo:
    lda (zp_src_lo),y
    and #$0F
    sta zp_arg0
    lda ram_attr_shadow,x
    and #$F0
    ora zp_arg0
    sta ram_attr_shadow,x
    sta ram_scroll_attributes,y
    inx
    iny
    cpy #$08
    bne @merge_lo_to_lo
    rts

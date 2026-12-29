; Bank 0: Aerial cycle, clipping, stack dispatch and six rectangle columns.

; Advances zp_aerial_phase (mod 32) and on even frames queues aerial_rectangle_ids[phase>>3].
cycle_aerial_rectangles:
    ldx zp_aerial_phase
    beq @check_even_frame
    cpx #$06
    bcs @advance_phase
    lda zp_frame_counter
    and #$03
    bne @check_even_frame
@advance_phase:
    inx
    txa
    and #$1F
    sta zp_aerial_phase
    tax
@check_even_frame:
    lda zp_frame_counter
    lsr a
    bcs @odd_frame
    txa
    lsr a
    lsr a
    lsr a
    tax
    ldy aerial_rectangle_ids,x
    jmp queue_clipped_rectangle
@odd_frame:
    rts

aerial_rectangle_ids:  .byte $34, $35, $36, $35

rectangle_tiles_52:
    rect_begin 7, 6
    rect_row $58, $57, $20, $9B, $9E, $D7
    rect_row $54, $60, $20, $20, $D7, $D7
    rect_row $61, $62, $80, $20, $D7, $D7
    rect_row $64, $A6, $A7, $5F, $7E, $37
    rect_row $20, $67, $A8, $A9, $AA, $9C
    rect_row $20, $6A, $AB, $AC, $AD, $AE
    rect_row $8F, $20, $20, $AF, $B0, $D7
    rect_end

rectangle_tiles_53:
    rect_begin 7, 6
    rect_row $58, $57, $20, $9B, $9E, $D7
    rect_row $54, $60, $20, $20, $D7, $D7
    rect_row $61, $62, $80, $B1, $B3, $D7
    rect_row $64, $B4, $B5, $B6, $B7, $37
    rect_row $20, $B8, $B9, $5E, $42, $9C
    rect_row $20, $6A, $9C, $16, $17, $5D
    rect_row $8F, $20, $20, $9B, $9E, $D7
    rect_end

rectangle_tiles_54:
    rect_begin 7, 6
    rect_row $BA, $BB, $BC, $9B, $9E, $D7
    rect_row $BD, $BE, $BF, $20, $D7, $D7
    rect_row $C0, $C7, $C8, $20, $D7, $D7
    rect_row $64, $C9, $C4, $5F, $7E, $37
    rect_row $20, $C5, $C6, $5E, $42, $9C
    rect_row $20, $6A, $9C, $16, $17, $5D
    rect_row $8F, $20, $20, $9B, $9E, $D7
    rect_end

; Off-screen early exit for rectangle clipping; returns with Carry clear.
rect_queue_miss:
    clc
    rts

; Clips top-overflowing rectangle Y against screen top, advancing PPU dest rows before queueing.
clip_rect_vertical_span:
    sta zp_input_state
    lda rectangle_size,y
    lsr a
    lsr a
    lsr a
    lsr a
    clc
    adc zp_input_state
    bcc rect_queue_miss
    beq rect_queue_miss
    sta zp_local0 + 2
    lda rectangle_size,y
    lsr a
    lsr a
    lsr a
    lsr a
    pha
    sec
    sbc zp_local0 + 2
    tax
    sta zp_input_state
    pla
    sta zp_local0 + 2
    lda rectangle_nt_lo,y
    sta zp_ppu_dst_lo
    lda rectangle_nt_hi,y
    sta zp_ppu_dst_hi
@advance_clipped_row:
    lda zp_ppu_dst_lo
    clc
    adc #$20
    sta zp_ppu_dst_lo
    bcc @no_row_carry
    inc zp_ppu_dst_hi
@no_row_carry:
    dex
    bne @advance_clipped_row
    jmp queue_rect_horizontal_span

; Clips animated terrain rectangle Y against the 28-row viewport and queues visible rows to $0100.
queue_clipped_rectangle:
    lda #$00
    jsr compute_scroll_tile_row
    lda rectangle_world_row,y
    sec
    sbc zp_view_top_row
    sta zp_arg0
    bmi clip_rect_vertical_span
    cmp #VIEWPORT_TILE_ROWS
    bcs rect_queue_miss
    lda #VIEWPORT_TILE_ROWS
    sec
    sbc zp_arg0
    sta zp_arg0
    lda rectangle_nt_lo,y
    sta zp_ppu_dst_lo
    lda rectangle_nt_hi,y
    sta zp_ppu_dst_hi
    lda rectangle_size,y
    lsr a
    lsr a
    lsr a
    lsr a
    cmp zp_arg0
    bcc @save_visible_rows
    lda zp_arg0
@save_visible_rows:
    sta zp_local0 + 2
    lda #$00
    sta zp_input_state

; Emits visible rectangle rows (PPU addr + tiles) to ram_page_one, wrapping NT0 and syncing split tile.
queue_rect_horizontal_span:
    lda rectangle_size,y
    and #$0F
    sta zp_local0
    asl a
    tax
    lda stack_width_handlers,x
    sta zp_stack_upload_vector
    lda stack_width_handlers + 1,x
    sta zp_stack_upload_vector + 1
    lda zp_local0 + 2
    clc
    adc zp_stack_upload_count
    sta zp_stack_upload_count
    lda rectangle_sources_lo,y
    sta zp_src_lo
    lda rectangle_sources_hi,y
    sta zp_src_hi
    ldx zp_rect_queue_end
    ldy #$00
@emit_row:
    lda zp_local0
    sta zp_local0 + 1
    lda zp_ppu_dst_hi
    sta ram_page_one,x
    inx
    lda zp_ppu_dst_lo
    sta ram_page_one,x
    inx
@copy_row_tile:
    lda (zp_src_lo),y
    sta ram_page_one,x
    inx
    iny
    dec zp_local0 + 1
    bne @copy_row_tile
    lda zp_input_state
    beq @step_nt_row
    dec zp_input_state
    jmp @dec_row_count
; SEC; RTS skipped by JMP and BEQ
    sec
    rts
@step_nt_row:
    lda zp_ppu_dst_lo
    clc
    adc #$20
    sta zp_ppu_dst_lo
    lda zp_ppu_dst_hi
    adc #$00
    sta zp_ppu_dst_hi
    cmp #>PPU_ATTR0
    bne @check_split_marker
    lda zp_ppu_dst_lo
    cmp #<PPU_ATTR0
    bcc @check_split_marker
    sbc #<PPU_ATTR0
    sta zp_ppu_dst_lo
    lda #>PPU_NT0
    sta zp_ppu_dst_hi
@check_split_marker:
    lda zp_ppu_dst_lo
    cmp zp_split_addr_lo
    bne @dec_row_count
    lda zp_ppu_dst_hi
    cmp zp_split_addr_hi
    bne @dec_row_count
    dec zp_local0 + 2
    beq @save_queue_end
    lda (zp_src_lo),y
    sta zp_split_tile
    jmp @emit_row
@dec_row_count:
    dec zp_local0 + 2
    bne @emit_row
@save_queue_end:
    stx zp_rect_queue_end
    rts

stack_width_handlers:  .word 0, ppu_pop_1_bytes, ppu_pop_2_bytes, ppu_pop_3_bytes
    .word ppu_pop_4_bytes, ppu_pop_5_bytes, ppu_pop_6_bytes, ppu_pop_7_bytes
    .word ppu_pop_8_bytes, ppu_pop_9_bytes, ppu_pop_10_bytes, ppu_pop_11_bytes

; One ID indexes all six 101-byte columns. The size byte is height:width
; in tiles; repeated source addresses are shared rectangle windows.
; Six parallel columns (101 animated terrain rectangles): world row,
; packed size (rows << 4 | cols), nametable address, and tile source.
.macro rect_item col, world_row, rows, cols, nt_addr, tiles
    .if col = 0
        .byte world_row
    .elseif col = 1
        .byte (rows << 4) | cols
    .elseif col = 2
        .byte >nt_addr
    .elseif col = 3
        .byte <nt_addr
    .elseif col = 4
        .byte <tiles
    .else
        .byte >tiles
    .endif
.endmacro

.macro RECTANGLE_TABLE col
    rect_item col, $48,  4,  8, $21E8, rectangle_tiles_00
    rect_item col, $48,  4,  8, $21E8, rectangle_tiles_01
    rect_item col, $48,  4,  8, $21E8, rectangle_tiles_02
    rect_item col, $48,  4,  8, $21E8, rectangle_tiles_03
    rect_item col, $42,  7,  8, $2108, rectangle_tiles_04
    rect_item col, $42,  7,  8, $2108, rectangle_tiles_05
    rect_item col, $61,  4,  6, $2128, rectangle_tiles_06
    rect_item col, $61,  4,  6, $2128, rectangle_tiles_07
    rect_item col, $60,  6,  8, $2107, rectangle_tiles_08
    rect_item col, $5F,  7,  9, $20E6, rectangle_tiles_09
    rect_item col, $5F,  7, 10, $20E6, rectangle_tiles_10
    rect_item col, $5F,  7,  9, $20E7, rectangle_tiles_11
    rect_item col, $60,  7,  9, $2108, rectangle_tiles_12
    rect_item col, $60,  7,  9, $2108, rectangle_tiles_09
    rect_item col, $60,  7, 10, $2108, rectangle_tiles_10
    rect_item col, $60,  7,  9, $2109, rectangle_tiles_11
    rect_item col, $61,  7,  9, $212A, rectangle_tiles_12
    rect_item col, $61,  7,  9, $212A, rectangle_tiles_09
    rect_item col, $61,  7, 10, $212A, rectangle_tiles_10
    rect_item col, $61,  7,  9, $212B, rectangle_tiles_11
    rect_item col, $62,  7,  9, $214C, rectangle_tiles_12
    rect_item col, $62,  7,  9, $214C, rectangle_tiles_09
    rect_item col, $62,  7, 10, $214C, rectangle_tiles_10
    rect_item col, $62,  7,  9, $214D, rectangle_tiles_11
    rect_item col, $63,  7,  9, $216E, rectangle_tiles_12
    rect_item col, $63,  7,  9, $216E, rectangle_tiles_09
    rect_item col, $63,  7, 10, $216E, rectangle_tiles_10
    rect_item col, $63,  7,  9, $216F, rectangle_tiles_11
    rect_item col, $64,  7,  9, $2190, rectangle_tiles_12
    rect_item col, $64,  7,  9, $2190, rectangle_tiles_09
    rect_item col, $64,  7, 10, $2190, rectangle_tiles_10
    rect_item col, $64,  7,  9, $2191, rectangle_tiles_11
    rect_item col, $65,  7,  9, $21B2, rectangle_tiles_12
    rect_item col, $65,  7,  9, $21B2, rectangle_tiles_09
    rect_item col, $65,  7, 10, $21B2, rectangle_tiles_10
    rect_item col, $65,  7,  9, $21B3, rectangle_tiles_11
    rect_item col, $66,  7,  9, $21D4, rectangle_tiles_12
    rect_item col, $66,  7,  9, $21D4, rectangle_tiles_09
    rect_item col, $66,  7, 10, $21D4, rectangle_tiles_10
    rect_item col, $66,  7,  9, $21D5, rectangle_tiles_11
    rect_item col, $67,  7,  9, $21F6, rectangle_tiles_12
    rect_item col, $67,  7,  9, $21F6, rectangle_tiles_09
    rect_item col, $67,  7, 10, $21F6, rectangle_tiles_10
    rect_item col, $67,  7,  9, $21F7, rectangle_tiles_11
    rect_item col, $68,  7,  8, $2218, rectangle_tiles_44
    rect_item col, $68,  7,  8, $2218, rectangle_tiles_45
    rect_item col, $68,  7,  8, $2218, rectangle_tiles_46
    rect_item col, $68,  7,  7, $2219, rectangle_tiles_47
    rect_item col, $69,  7,  6, $223A, rectangle_tiles_48
    rect_item col, $69,  7,  6, $223A, rectangle_tiles_49
    rect_item col, $69,  7,  6, $223A, rectangle_tiles_50
    rect_item col, $6B,  3,  5, $227B, rectangle_tiles_51
    rect_item col, $3D,  7,  6, $2071, rectangle_tiles_52
    rect_item col, $3D,  7,  6, $2071, rectangle_tiles_53
    rect_item col, $3D,  7,  6, $2071, rectangle_tiles_54
    rect_item col, $4D,  5,  7, $226B, rectangle_tiles_55
    rect_item col, $53,  4,  7, $2320, rectangle_tiles_56
    rect_item col, $59,  4,  6, $2020, rectangle_tiles_57
    rect_item col, $5A,  5,  6, $2049, rectangle_tiles_58
    rect_item col, $5C,  4,  6, $2087, rectangle_tiles_59
    rect_item col, $5A,  5,  6, $2049, rectangle_tiles_58
    rect_item col, $5E,  5,  9, $20D2, rectangle_tiles_61
    rect_item col, $5E,  5,  9, $20D2, rectangle_tiles_61
    rect_item col, $56,  4,  5, $239B, rectangle_tiles_63
    rect_item col, $56,  4,  5, $239B, rectangle_tiles_63
    rect_item col, $51,  5,  9, $22EE, rectangle_tiles_65
    rect_item col, $51,  5,  9, $22EE, rectangle_tiles_65
    rect_item col, $4D,  7, 11, $2267, rectangle_tiles_67
    rect_item col, $4D,  7, 11, $2267, rectangle_tiles_67
    rect_item col, $59,  5,  9, $2020, rectangle_tiles_69
    rect_item col, $59,  5,  9, $2020, rectangle_tiles_69
    rect_item col, $5C,  7,  8, $2087, rectangle_tiles_71
    rect_item col, $5C,  7,  8, $2087, rectangle_tiles_71
    rect_item col, $5C,  5,  9, $2095, rectangle_tiles_73
    rect_item col, $5C,  5,  9, $2095, rectangle_tiles_73
    rect_item col, $55,  5,  8, $2378, rectangle_tiles_75
    rect_item col, $55,  5,  8, $2378, rectangle_tiles_75
    rect_item col, $51,  4,  6, $22EE, rectangle_tiles_77
    rect_item col, $51,  4,  6, $22EE, rectangle_tiles_77
    rect_item col, $4F,  7, 11, $22A3, rectangle_tiles_79
    rect_item col, $4F,  7, 11, $22A3, rectangle_tiles_79
    rect_item col, $58,  4,  5, $2008, rectangle_tiles_81
    rect_item col, $59,  5,  5, $2023, rectangle_tiles_82
    rect_item col, $5E,  6,  7, $20C9, rectangle_tiles_83
    rect_item col, $5E,  6,  7, $20C9, rectangle_tiles_83
    rect_item col, $5B,  5,  4, $207C, rectangle_tiles_85
    rect_item col, $5C,  5,  4, $2098, rectangle_tiles_86
    rect_item col, $53,  4,  5, $2335, rectangle_tiles_87
    rect_item col, $55,  4,  5, $2378, rectangle_tiles_88
    rect_item col, $51,  6, 10, $22E0, rectangle_tiles_89
    rect_item col, $51,  6, 10, $22E0, rectangle_tiles_89
    rect_item col, $58,  6,  8, $2007, rectangle_tiles_91
    rect_item col, $58,  6,  8, $2008, rectangle_tiles_91
    rect_item col, $60,  4,  5, $210B, rectangle_tiles_93
    rect_item col, $60,  4,  5, $210B, rectangle_tiles_93
    rect_item col, $5E,  5,  6, $20D2, rectangle_tiles_95
    rect_item col, $5B,  5,  6, $207A, rectangle_tiles_96
    rect_item col, $58,  2,  2, $201E, rectangle_tiles_97
    rect_item col, $58,  2,  2, $201E, rectangle_tiles_97
    rect_item col, $52,  5,  8, $2312, rectangle_tiles_99
    rect_item col, $52,  5,  8, $2312, rectangle_tiles_99
.endmacro

rectangle_world_row:
    RECTANGLE_TABLE 0
    .assert (* - rectangle_world_row) = RECTANGLE_COUNT, error, "rectangle count"
rectangle_size:
    RECTANGLE_TABLE 1
rectangle_nt_hi:
    RECTANGLE_TABLE 2
rectangle_nt_lo:
    RECTANGLE_TABLE 3
rectangle_sources_lo:
    RECTANGLE_TABLE 4
rectangle_sources_hi:
    RECTANGLE_TABLE 5

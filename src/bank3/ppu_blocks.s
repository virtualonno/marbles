; Bank 3: Decimal conversion, block uploader, five-byte directory, streams and run reader.

; Splits unsigned 8-bit X (0..255, representing X*1,000 bonus points) into two base-100 tally limbs:
;   zp_kernel_count ($1D) = 10*hundreds + tens   (upper base-100 limb: 10,000s / 1,000s * 10)
;   zp_name_key     ($1C) = 10*(X % 10)          (scaled units limb counted down by -2 in results.s)
; In: X
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_name_key, zp_kernel_count
; Clobbers: none
convert_u8_digits:
    ldy #$00
    txa
@div_hundreds:
    cmp #SCORE_BASE
    bcc @decode_low_digits
    sbc #SCORE_BASE
    iny
    bne @div_hundreds
@decode_low_digits:
    tax
    lda tens_values,y
    sta zp_arg0
    lda packed_decimal,x
    pha
    and #$0F
    tay
    lda tens_values,y
    sta zp_name_key         ; phase role: scaled units (10 * (X % 10))
    pla
    lsr a
    lsr a
    lsr a
    lsr a
    clc
    adc zp_arg0
    sta zp_kernel_count     ; phase role: 10*hundreds + tens
    rts

tens_values:
    .repeat 10, i
        .byte i * 10
    .endrepeat

; Uploads 5-byte ChrDescriptor[X] (raw or RLE via bit 7 of ppu_hi; X=$78 keeps caller PPUADDR).
; In: X, C, V
; Out: A, X, Y, C, Z, N, V, zp_src_lo, zp_src_hi
; Clobbers: zp_arg0, zp_arg0+1
upload_ppu_block:
    lda PPUSTATUS
    lda ppu_block_descriptors + ChrDescriptor::src_ptr,x
    sta zp_src_lo
    lda ppu_block_descriptors + ChrDescriptor::src_ptr + 1,x
    sta zp_src_hi
    lda ppu_block_descriptors + ChrDescriptor::ppu_hi,x
    php
    and #<~CHR_FLAG_RUNS
    cpx #PPU_BLOCK_LOGO_NT
    beq @keep_caller_ppuaddr
    sta PPUADDR
    lda ppu_block_descriptors + ChrDescriptor::ppu_lo,x
    sta PPUADDR
@keep_caller_ppuaddr:
    lda ppu_block_descriptors + ChrDescriptor::count,x
    tax
    plp
    bpl @copy_raw_tile
    jmp expand_chr_runs
@copy_raw_tile:
    ldy #$00
@copy_tile_byte:
    lda (zp_src_lo),y
    sta PPUDATA
    iny
    cpy #CHR_TILE_BYTES
    bne @copy_tile_byte
    lda zp_src_lo
    clc
    adc #CHR_TILE_BYTES
    sta zp_src_lo
    lda zp_src_hi
    adc #$00
    sta zp_src_hi
    dex
    bne @copy_raw_tile
    rts

; Five-byte descriptors: source word, big-endian PPU address (bit 7 = RLE), count.
.macro ppu_block_raw src, ppu_addr, count
    .word src
    .byte >ppu_addr, <ppu_addr, count
.endmacro

.macro ppu_block_rle src, ppu_addr, count
    .word src
    .byte (>ppu_addr) | CHR_FLAG_RUNS, <ppu_addr, count
.endmacro

ppu_block_descriptors:
    ppu_block_rle ppu_block_00, $0010, 255
    ppu_block_rle ppu_block_01, $1010, 48
    ppu_block_raw ppu_block_02, $1D00, 40
    ppu_block_raw ppu_block_03, $1C10, 11
    ppu_block_rle ppu_block_04, $1200, 53
    ppu_block_rle ppu_block_05, $1930, 18
    ppu_block_rle ppu_block_06, $1690, 19
    ppu_block_rle ppu_block_07, $1200, 31
    ppu_block_rle ppu_block_08, $13F0, 13
    ppu_block_rle ppu_block_09, $1610, 7
    ppu_block_raw ppu_block_10, $1610, 4
    ppu_block_raw ppu_block_11, $0990, 1
    ppu_block_rle ppu_block_12, $1A70, 3
    ppu_block_rle ppu_block_13, $1AF0, 3
    ppu_block_rle ppu_block_14, $1B50, 2
    ppu_block_rle ppu_block_15, $1BC0, 3
    ppu_block_rle ppu_block_16, $1200, 12
    ppu_block_rle ppu_block_17, $14C0, 8
    ppu_block_rle ppu_block_18, $1010, 31
    ppu_block_rle ppu_block_19, $1010, 31
    ppu_block_rle ppu_block_20, $1010, 31
    ppu_block_rle ppu_block_21, $11F0, 47
    ppu_block_rle ppu_block_22, $1010, 32
    ppu_block_raw 0,            $0000, 0
    ppu_block_rle ppu_block_24, $0000, 20
    ppu_block_raw ppu_block_25, $1F00, 12

ppu_block_25:
    chr_plane %00000000, %00000000, %00001100, %00011100, %00111000, %00110000, %00100000, %00000000
    chr_plane %00000111, %00011111, %00110011, %01100111, %01001111, %11011111, %11011111, %11111111
    chr_plane %00000000, %00000000, %00000000, %00000000, %00000000, %00100000, %00011000, %00000111
    chr_plane %11111111, %11111111, %11111111, %01111111, %01111111, %00111111, %00011111, %00000111
    chr_plane %00000000, %00000000, %00000000, %00000000, %00000000, %00000001, %00000001, %00000001
    chr_plane %11100000, %11111000, %11111100, %11111110, %11111110, %11111111, %11111111, %11111111
    chr_plane %00000001, %00000001, %00000011, %00000010, %00000110, %00001100, %01111000, %11100000
    chr_plane %11111111, %11111111, %11111111, %11111110, %11111110, %11111100, %11111000, %11100000
    chr_plane %00000111, %00011111, %00111111, %01111011, %01110111, %11101111, %11111111, %11111111
    chr_plane %00000111, %00011111, %00110011, %01100111, %01001111, %11011111, %11011111, %11111111
    chr_plane %11111111, %11111111, %11111111, %01111111, %01111111, %00011111, %00000111, %00000000
    chr_plane %11111111, %11111111, %11111111, %01111111, %01111111, %00111111, %00011111, %00000111
    chr_plane %11100000, %11111000, %11111100, %11111110, %11111110, %11111110, %11111110, %11111110
    chr_plane %11100000, %11111000, %11111100, %11111110, %11111110, %11111111, %11111111, %11111111
    chr_plane %11111110, %11111110, %11111100, %11111100, %11111000, %11110000, %10000000, %00000000
    chr_plane %11111111, %11111111, %11111111, %11111110, %11111110, %11111100, %11111000, %11100000
    chr_plane %00000111, %00011111, %00110011, %01100111, %01001111, %11011111, %11011111, %11111111
    chr_plane %00000000, %00000000, %00001100, %00011100, %00111000, %00110000, %00100000, %00000000
    chr_plane %11111111, %11111111, %11111111, %01111111, %01111111, %00111111, %00011111, %00000111
    chr_plane %00000000, %00000000, %00000000, %00000000, %00000000, %00100000, %00011000, %00000111
    chr_plane %11100000, %11111000, %11111100, %11111110, %11111110, %11111111, %11111111, %11111111
    chr_plane %00000000, %00000000, %00000000, %00000000, %00000000, %00000001, %00000001, %00000001
    chr_plane %11111111, %11111111, %11111111, %11111110, %11111110, %11111100, %11111000, %11100000
    chr_plane %00000001, %00000001, %00000011, %00000010, %00000110, %00001100, %01111000, %11100000

ppu_block_10:
    chr_plane %11111100, %11110000, %11000000, %00000000, %00000000, %00000000, %00000000, %00000000
    chr_plane %11111100, %11110000, %11000000, %00000000, %00000000, %00000000, %00000000, %00000000
    chr_plane %11111110, %11111110, %11111110, %11111110, %11111100, %11110000, %11000000, %00000000
    chr_plane %11111110, %11111110, %11111110, %11111110, %11111100, %11110000, %11000000, %00000000
    chr_plane %00000000, %00000000, %00000000, %00000000, %00000000, %00000000, %00000000, %00000000
    chr_plane %00000000, %00000000, %00000000, %00000000, %00000000, %00000001, %00001010, %00010101

ppu_block_24:
    chr_lit $27, $28
    chr_zero 24
    chr_lit $29, $2A, $2B, $2C, $2D, $2E, $2F, $30
    chr_zero 4
    chr_lit $61
    chr_zero 18
    chr_lit $31, $32, $33, $34, $35, $36, $37, $38, $39, $3A, $3B, $3C, $3D, $3E
    chr_zero 18
    chr_lit $3F, $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $4A, $4B
    chr_zero 19
    chr_lit $4C, $4D, $4E, $4F, $50, $51, $52, $53, $54, $55, $56, $57, $58
    chr_zero 18
    chr_lit $59, $5A
    chr_zero 1
    chr_lit $5B, $5C, $5D, $5E, $5F, $60
    chr_zero 26
    chr_lit $62, $63, $64
    chr_zero 29
    chr_lit $65, $67
    chr_zero 30
    chr_lit $66
    chr_zero 128

ppu_block_22:
    chr_lit $3E, $8B, $F1, $FC, $EC, $F0, $C0
    chr_zero 9
    chr_lit $EC, $B0, $C0
    chr_zero 13
    chr_lit $3E, $0B, $01
    chr_zero 13
    chr_lit $7C, $B3, $CE, $3B, $1E, $0F, $02
    chr_zero 10
    chr_lit $80, $F0, $FC, $EC, $F3, $CE, $37
    chr_zero 13
    chr_lit $80, $F0, $BC
    chr_zero 9
    chr_lit $03, $0E, $3B, $1E, $8F, $F2, $BC
    chr_zero 21
    chr_lit $C0, $F0, $FC
    chr_zero 8
    chr_lit $EF, $DF, $BF, $7F, $3F, $0F, $03
    chr_zero 9
    chr_lit $C0, $80
    chr_zero 15
    chr_lit $C0, $F0, $FC, $FC, $F0, $C0
    chr_zero 9
    chr_lit $FC, $F3, $CF, $3F, $3F, $0F, $03
    chr_zero 1
    chr_lit $EC, $B3, $CE, $3B, $1E, $8F, $F2, $BC
    chr_zero 8
    chr_lit $3E, $0E, $02
    chr_zero 5
    chr_lit $3E, $0E, $02
    chr_zero 5
    chr_lit $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 1
    chr_lit $15, $0A, $01
    chr_zero 5
    chr_lit $15, $0A, $01
    chr_zero 5
    chr_lit $FC, $F2, $C5, $2A, $15, $0A, $01
    chr_zero 1
    chr_lit $FC, $F2, $C5, $2A, $15, $0A, $01
    chr_zero 1
    chr_lit $15, $CA, $F1, $FC, $FC, $F0, $C0
    chr_zero 1
    chr_lit $15, $CA, $F1, $FC, $FC, $F0, $C0
    chr_zero 1
    chr_lit $FC, $F0, $C0
    chr_zero 5
    chr_lit $FC, $F0, $C0
    chr_zero 6
    chr_lit $02, $0E, $3E, $3E, $0E, $02
    chr_zero 2
    chr_lit $02, $0E, $3E, $3E, $0E, $02
    chr_zero 14
    chr_lit $80, $80, $C0
    chr_zero 8
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 6
    chr_lit $01, $05, $2A
    chr_zero 5
    chr_lit $01, $05, $2A
    chr_zero 1
    chr_lit $02, $05, $2A, $15, $CA, $F1, $FC
    chr_zero 1
    chr_lit $02, $05, $2A, $15, $CA, $F1, $FC
    chr_zero 1
    chr_lit $C0, $F0, $FC, $FC, $F2, $C5, $2A
    chr_zero 1
    chr_lit $C0, $F0, $FC, $FC, $F2, $C5, $2A, $3E, $0B, $01
    chr_zero 2
    chr_lit $03, $02
    chr_zero 10
    chr_lit $02, $05, $2A, $15, $0A, $02
    chr_zero 2
    chr_lit $02, $05, $2A, $15, $0A, $02
    chr_zero 2
    chr_lit $C0, $F0, $FC, $FC, $F0, $C0
    chr_zero 2
    chr_lit $C0, $F0, $FC, $FC, $F0, $C0
    chr_zero 2
    chr_lit $C0, $F0, $FC, $7C, $32, $85, $0A
    chr_zero 1
    chr_lit $C0, $F0, $FC, $7C, $32, $85, $0A
    chr_zero 9
    chr_lit $03, $0F, $3F
    chr_zero 1
    chr_lit $FD, $FB, $F7
    chr_zero 11
    chr_lit $3F
    chr_zero 1
    chr_lit $C0, $F0, $FC

ppu_block_21:
    chr_zero 8
    chr_lit $F0, $C0
    chr_zero 15
    chr_lit $02, $0E, $3E, $FE, $FE, $FE, $FC
    chr_zero 5
    chr_lit $0C, $30, $C0, $FE, $FE, $FE, $FE, $F0, $CC, $30, $C0, $06, $0E, $36, $C6, $06
    chr_lit $06, $06, $86, $02, $02, $0A, $3A, $FA, $FA, $FA, $7A
    chr_zero 8
    chr_lit $3E, $0E, $02
    chr_zero 13
    chr_lit $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 1
    chr_lit $7E, $3E, $1E, $0E, $0E, $06, $06, $06, $7E, $3E, $1E, $0E, $0E, $06, $06, $06
    chr_lit $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE
    chr_ones 1
    chr_lit $7F, $BF, $5F, $AF, $57, $2B, $15
    chr_zero 11
    chr_lit $03, $0F, $3F, $FE, $F8
    chr_zero 4
    chr_lit $03, $0F, $3E, $F8
    chr_ones 8
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE
    chr_ones 7
    chr_zero 1
    chr_lit $C0, $FE, $FE, $FE, $FE, $FE, $FE, $01, $C1, $F1, $FD, $FE, $FE, $FE, $FE, $01
    chr_lit $01, $01, $C1, $F2, $FA, $FA, $FA
    chr_zero 4
    chr_lit $C0, $F0, $FC
    chr_ones 1
    chr_zero 5
    chr_lit $02, $02
    chr_zero 1
    chr_lit $C0, $30, $0C, $03
    chr_zero 4
    chr_ones 1
    chr_lit $3F, $0F, $03
    chr_zero 8
    chr_lit $C0, $30, $0C, $03
    chr_ones 5
    chr_lit $3F, $0F, $03
    chr_zero 12
    chr_lit $01, $02, $05, $0A
    chr_zero 8
    chr_lit $01, $01, $01, $01, $01, $01, $01, $01, $08, $60, $40, $84, $69, $06, $01
    chr_zero 1
    chr_lit $2E, $1F, $3F
    chr_ones 1
    chr_lit $7F, $27, $09
    chr_zero 2
    chr_lit $80, $20, $10
    chr_zero 1
    chr_lit $49, $83, $2F
    chr_zero 1
    chr_lit $90, $F2
    chr_ones 3
    chr_lit $FC, $7C
    chr_zero 1
    chr_lit $0F, $30, $28, $11, $0D, $31
    chr_zero 3
    chr_lit $02, $04, $02
    chr_zero 5
    chr_lit $02, $B8, $02, $CC
    chr_zero 1
    chr_lit $30
    chr_zero 3
    chr_lit $04, $10
    chr_zero 1
    chr_lit $20
    chr_zero 1
    chr_lit $10, $3C, $78, $12, $01, $18, $3D, $08, $10, $2C, $58, $12, $01, $08, $3D, $08
    chr_lit $40, $E4, $40, $68
    chr_zero 1
    chr_lit $1C, $0E, $80, $40, $A4, $40, $68
    chr_zero 1
    chr_lit $0C, $0E, $80
    chr_zero 1
    chr_lit $18, $3C, $7E, $7E, $3C, $18
    chr_zero 2
    chr_lit $18, $24, $6E, $7E, $3C, $18
    chr_zero 3
    chr_lit $0A, $04, $04, $04, $0C, $18, $3F, $3F, $7F, $7F, $7F
    chr_ones 1
    chr_lit $FC, $78
    chr_zero 1
    chr_lit $02, $02, $52, $11, $11, $16, $30, $7C, $FE, $FE, $FE
    chr_ones 2
    chr_lit $FE, $F0
    chr_zero 2
    chr_lit $01, $05, $69, $F8, $78, $7B, $1E, $3F, $7F, $7F
    chr_ones 1
    chr_lit $1F, $07, $07
    chr_zero 2
    chr_lit $02, $0A, $D2, $F1, $F1, $F6, $3C, $7E, $FE, $FE, $FE, $3F, $0F, $0E
    chr_zero 1
    chr_lit $70, $F8, $F8, $7C, $1C
    chr_zero 1
    chr_lit $01, $1F, $0F, $07, $07, $03, $03, $0F, $07
    chr_zero 1
    chr_lit $C0, $E2, $E2, $F2, $71, $01, $06, $7C, $3E, $1E, $1E, $0E, $0F, $3F, $1E, $30
    chr_lit $78, $FC, $FE, $FE, $7A, $02, $01
    chr_zero 2
    chr_lit $04, $06, $06, $0E, $1E, $3F, $FC, $FE, $FE, $7A, $02, $01, $01, $06, $04, $06
    chr_lit $06, $0E, $1E, $3F, $3F, $1E, $3C, $7E, $7E, $3C, $0C, $04, $02, $02
    chr_zero 4
    chr_lit $3C, $3C, $7E, $7E, $7E, $7E, $3C, $0C, $04, $02, $02, $0C
    chr_zero 3
    chr_lit $3C, $3C, $7E, $7E, $3C, $78, $7E, $06, $04, $08, $08, $04, $04
    chr_zero 1
    chr_lit $78, $3E, $7C, $78, $78, $FC, $FC, $7E, $06, $04, $08, $08, $04, $04, $18, $78
    chr_lit $3E, $7C, $78, $78, $FC, $FC, $78, $18, $04, $02, $02, $02, $04, $08, $08, $38
    chr_lit $7C, $7E, $3E, $7E, $7C, $78, $78, $02, $02, $04, $08, $08, $04, $04, $18, $3E
    chr_lit $7E, $7C, $78, $78, $FC, $FC, $78
    chr_zero 2
    chr_lit $01, $01, $05, $0E, $10, $08, $0C, $1E, $3F, $7F
    chr_ones 1
    chr_lit $FE, $F0, $F8
    chr_zero 2
    chr_lit $02, $07, $08, $04, $04, $18, $1F, $3F, $7F, $7F, $78, $FC, $FC, $78
    chr_zero 3
    chr_lit $01, $11, $3E, $10, $10, $18, $7C, $FE
    chr_ones 2
    chr_lit $FE, $F0, $F0
    chr_zero 3
    chr_lit $04, $0F, $04, $04, $18, $1F, $3F, $7F, $7F, $7F, $FC, $FC, $78
    chr_zero 2
    chr_lit $30, $7C, $32, $4F, $73, $3C
    chr_zero 1
    chr_lit $20, $0C, $02, $4C, $30, $4D, $3E
    chr_zero 2
    chr_lit $06, $98, $7E, $99, $E7, $7E
    chr_zero 2
    chr_lit $10, $66, $81, $66, $99, $7E, $40, $F0, $CC, $3F, $CC, $33, $1E
    chr_zero 1
    chr_lit $20, $08, $32, $C0, $F3, $2D, $1E
    chr_zero 1
    chr_lit $0F, $01, $41, $E7, $41, $01, $0F
    chr_zero 9

ppu_block_04:
    chr_lit $3C, $76, $EB, $95, $EA, $74, $38
    chr_zero 1
    chr_lit $3C, $4A, $95, $6A, $15, $8B, $46, $3C
    chr_zero 4
    chr_lit $3C, $76, $EB, $94
    chr_zero 4
    chr_lit $3C, $4A, $95, $6A, $EA, $74, $38, $4A, $66, $6A, $64, $20, $15, $8B, $C7, $BF
    chr_lit $9F, $9F, $1E, $1C, $3C, $76, $EB, $95, $EA, $54, $3A, $42, $3C, $4A, $95, $6A
    chr_lit $15, $AB, $C7, $BF, $66, $6A, $66, $6A, $66, $6A, $64, $20, $9F, $9F, $9F, $9F
    chr_lit $9F, $9F, $1E, $18, $EA, $74, $38, $42, $66, $6A, $66, $6A, $15, $8B, $C7, $BF
    chr_lit $9F, $9F, $9F, $9F, $66, $6A, $66, $6A, $66, $6A, $66, $6A, $9F, $9F, $9F, $9F
    chr_lit $9F, $9F, $9F, $9F, $3C, $76, $EB, $95, $FE, $76, $EB, $95, $3C, $4A, $95, $6A
    chr_lit $3D, $CB, $95, $6A, $EA, $74, $38, $4A, $7E, $76, $EB, $95, $15, $8B, $C7, $BF
    chr_lit $BF, $CB, $95, $6A, $66, $6A, $66, $6A, $7E, $76, $EB, $95, $9F, $9F, $9F, $9F
    chr_lit $BF, $CB, $95, $6A, $FE, $76, $EB, $95, $EA, $54, $38, $42, $3D, $CB, $95, $6A
    chr_lit $15, $AB, $C7, $BF, $FE, $76, $EB, $95, $FE, $76, $EB, $95, $3D, $CB, $95, $6A
    chr_lit $3D, $CB, $95, $6A, $8C, $B0, $C0
    chr_zero 2
    chr_lit $80, $80, $80
    chr_ones 2
    chr_lit $FC, $F0, $C0, $80, $80, $80
    chr_zero 2
    chr_lit $58, $18, $02, $03
    chr_zero 2
    chr_lit $78, $FC, $24, $24, $7C, $FC, $7F, $3F
    chr_zero 4
    chr_lit $18, $18, $06, $3E, $7E, $1F, $3E, $3C, $20
    chr_zero 1
    chr_lit $1E, $3E
    chr_zero 2
    chr_lit $08, $1C, $38, $30, $20, $30
    chr_zero 1
    chr_lit $10, $30, $64, $48, $D0, $D8, $CC
    chr_zero 4
    chr_lit $10, $01, $01, $0D, $60, $38, $3C, $3E, $0E, $0F, $0F, $03, $30
    chr_zero 1
    chr_lit $0C, $0C
    chr_zero 1
    chr_lit $20, $18, $04, $C8, $FE, $F0, $70, $7C, $3E, $1E, $04, $0D, $01, $03, $1A, $1E
    chr_lit $0C, $18
    chr_zero 1
    chr_lit $13, $0F, $1F, $26, $66, $7C, $18
    chr_zero 5
    chr_lit $20, $60
    chr_zero 4
    chr_lit $1F, $3F, $5C, $90, $80
    chr_zero 11
    chr_lit $C0
    chr_zero 5
    chr_lit $4C, $40
    chr_zero 6
    chr_lit $B0, $B0, $C0
    chr_zero 8
    chr_lit $03, $0C, $30, $C0
    chr_zero 3
    chr_lit $E0, $FC, $F0, $C0
    chr_zero 3
    chr_lit $30, $C0
    chr_zero 13
    chr_lit $4C, $49, $0A, $0A, $08
    chr_zero 3
    chr_lit $B3, $B7, $F7, $F7, $F4, $F0, $C0
    chr_zero 1
    chr_lit $C0
    chr_zero 7
    chr_lit $FC, $F0, $C0
    chr_zero 6
    chr_lit $30, $CC, $30, $C0
    chr_zero 5
    chr_lit $3C, $FE, $FC, $F0, $C0
    chr_zero 1
    chr_lit $08
    chr_zero 7
    chr_lit $F4, $F0, $C0
    chr_zero 5
    chr_lit $C3, $0E, $3D, $7F, $E0, $80, $80
    chr_zero 1
    chr_ones 4
    chr_lit $FC, $F0, $C0
    chr_zero 1
    chr_lit $54, $A0, $40
    chr_zero 5
    chr_lit $FC, $F0, $C0
    chr_zero 5
    chr_lit $0A, $0A, $82, $C1, $FC, $F0, $C0
    chr_zero 1
    chr_lit $F7, $F7, $7F, $BF, $40, $B0, $40
    chr_zero 1
    chr_lit $98, $60
    chr_zero 6
    chr_lit $FC, $F0, $C0
    chr_zero 5
    chr_lit $54, $AC, $54, $F8, $10, $60, $80
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 1

ppu_block_20:
    chr_ones 1
    chr_lit $F9, $E1, $81, $01, $01, $01, $01, $07, $19, $61, $81, $01, $01, $01, $01
    chr_zero 4
    chr_lit $20, $60, $78, $7F
    chr_zero 2
    chr_lit $1F, $3F, $5F, $9F, $87, $80
    chr_zero 3
    chr_lit $03, $0C, $33, $CC, $30
    chr_zero 2
    chr_lit $E0, $FC, $F3, $CF, $3F
    chr_ones 1
    chr_zero 1
    chr_lit $30, $CC, $30, $C0, $0C, $34, $AC
    chr_zero 2
    chr_lit $3C, $FE, $FE, $FE, $FE, $FE, $C0, $B0, $5C, $AB, $55, $AB, $55, $AB, $C0, $70
    chr_lit $AC, $57, $AB, $55, $AB, $55
    chr_zero 4
    chr_lit $C0, $B0, $5C, $AB
    chr_zero 4
    chr_lit $C0, $70, $AC, $57, $55, $AB, $55, $AB, $55, $BF, $61, $81, $AB, $55, $AB, $55
    chr_lit $AB, $5F, $E1, $81, $51, $A1, $51, $A1, $51, $E1, $31, $0D, $AF, $5F, $AF, $5F
    chr_lit $AF, $DF, $3F, $0F, $C0, $30, $0C, $03, $03, $0C, $30, $C0, $C0, $F0, $FC
    chr_ones 2
    chr_lit $FC, $F0, $C0, $4C, $49, $0A, $0A, $0A, $0A, $0A, $0A, $B3, $B7, $F7, $F7, $F7
    chr_lit $F7, $F7, $F7
    chr_zero 4
    chr_lit $03, $0D, $31, $C1
    chr_zero 4
    chr_lit $03, $0F, $3F
    chr_ones 1
    chr_lit $03, $0E, $31, $C1, $01, $01, $01, $01, $03, $0F, $3F
    chr_ones 5
    chr_lit $C3, $0E, $3D, $7F, $E0, $80, $81, $86
    chr_ones 8
    chr_lit $54, $AC, $54, $F8, $10, $60, $80
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FE, $FC, $F8, $E0
    chr_zero 5
    chr_lit $80, $50, $A8
    chr_zero 5
    chr_lit $40, $A0, $54, $14, $0A
    chr_zero 6
    chr_lit $2A, $04, $02
    chr_zero 5
    chr_lit $54, $AA, $54, $AA, $54, $AA, $54, $AA, $AA, $54, $AA, $54, $AA, $54, $AA, $54
    chr_lit $54, $AA, $54, $AA, $14, $0A
    chr_zero 2
    chr_lit $AA, $54, $AA, $54, $2A, $04, $02
    chr_zero 1
    chr_lit $0A, $0A, $82, $C1
    chr_ones 4
    chr_lit $F7, $F7, $7F, $BF, $41, $BF, $41, $BF
    chr_zero 1
    chr_lit $80, $50, $A8, $55, $AB, $55, $AB
    chr_zero 1
    chr_lit $40, $A0, $54, $AB, $55, $AB, $55, $98, $60
    chr_zero 2
    chr_lit $80, $80, $80, $80
    chr_ones 1
    chr_lit $FE, $F8, $E0, $80, $80, $80, $80, $54, $A0, $40
    chr_zero 5
    chr_lit $A8, $50, $80
    chr_zero 13
    chr_lit $C0
    chr_zero 7
    chr_lit $7F, $3E
    chr_zero 6
    chr_lit $41, $BE, $E0, $C0
    chr_zero 8
    chr_lit $20, $30, $7F, $7E
    chr_zero 2
    chr_lit $0F, $3F, $5F, $4F, $80, $81
    chr_zero 2
    chr_lit $01, $06, $19, $66, $98, $61
    chr_zero 2
    chr_lit $FE, $F9, $E7, $9F, $7F
    chr_ones 1
    chr_lit $1E, $67, $18, $60, $86, $1E, $6A, $D6
    chr_zero 1
    chr_lit $1F
    chr_ones 6
    chr_lit $4F, $4E, $14, $14, $14, $14, $14, $14, $B1, $B3, $EF, $EF, $EF, $EF, $EF, $EF
    chr_lit $86, $1D, $7A
    chr_ones 1
    chr_lit $E0, $80, $80, $83
    chr_ones 8
    chr_lit $AA, $56, $AA, $FE, $0C, $30, $C0
    chr_zero 1
    chr_ones 5
    chr_lit $FE, $FC, $F0, $14, $14, $94, $F4, $FE
    chr_ones 3
    chr_lit $EF, $EF, $6F, $8F, $43, $BF, $41, $BF

ppu_block_19:
    chr_lit $7F, $BF, $BF, $DF, $EC, $E0, $C0
    chr_zero 1
    chr_lit $55, $AA, $15, $8A, $24, $A0, $40
    chr_zero 1
    chr_lit $EE, $EE, $F6, $FA, $3A, $0C, $02
    chr_zero 1
    chr_lit $4E, $AE, $56, $AA, $12, $08
    chr_zero 3
    chr_lit $C0, $F0, $FC, $FC, $F3, $CF, $3F, $C0, $30, $0C, $03, $03, $0C, $30, $C0
    chr_zero 5
    chr_lit $C0, $F0, $FC
    chr_zero 4
    chr_lit $C0, $30, $0C, $03, $C0, $70, $AC, $57, $AB, $57, $AD, $5D, $C0, $B0, $5C, $AB
    chr_lit $55, $AB, $55, $AD
    chr_zero 8
    chr_lit $80, $40, $80, $40, $A0, $50, $A0, $50

ppu_block_17:
    chr_zero 1
    chr_lit $C0, $F0, $FC, $FC, $F3, $CF, $3F
    chr_zero 13
    chr_lit $C0, $F0, $FC
    chr_zero 16
    chr_lit $3F, $0F, $03
    chr_zero 13
    chr_lit $FC, $F3, $CF, $3F, $3F, $0F, $03
    chr_zero 9
    chr_lit $3E, $0E, $02
    chr_zero 13
    chr_lit $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 2
    chr_lit $C0, $F0, $FC, $FC, $F3, $CF, $3F, $3E, $0E, $02
    chr_zero 10
    chr_lit $C0, $F0, $FC, $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 1

ppu_block_18:
    chr_lit $3E, $0E, $02
    chr_zero 5
    chr_lit $3E, $0E, $02
    chr_zero 5
    chr_lit $40, $A0, $50, $A0, $10
    chr_zero 3
    chr_lit $FE, $FE, $FE, $FE, $3C
    chr_zero 3
    chr_lit $FC, $F0, $C0
    chr_zero 5
    chr_lit $FC, $F0, $C0
    chr_zero 5
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 2
    chr_lit $80
    chr_zero 1
    chr_lit $80, $40, $80, $40, $A0
    chr_zero 1
    chr_lit $C0, $F0, $FC, $FE, $FE, $FE, $FE
    chr_zero 13
    chr_lit $C0, $F0, $FC, $3E, $0E, $02
    chr_zero 21
    chr_lit $7E, $3E, $1E, $0E, $06, $02
    chr_zero 10
    chr_lit $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE
    chr_zero 5
    chr_lit $80
    chr_zero 1
    chr_lit $80
    chr_zero 5
    chr_lit $C0, $F0, $FC, $40, $80, $40, $A0, $40, $A0, $50, $A0, $FE, $FE, $FE, $FE, $FE
    chr_lit $FE, $FE, $FE, $10
    chr_zero 7
    chr_lit $3C
    chr_zero 12
    chr_lit $02, $0E, $3E
    chr_zero 5
    chr_lit $02, $0E, $3E, $3C
    chr_zero 7
    chr_lit $3C
    chr_zero 8
    chr_lit $02, $0E, $3E, $FE, $FE, $FE, $FE
    chr_zero 1
    chr_lit $02, $0E, $3E, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE
    chr_lit $FE, $FE, $FE, $FE, $FE, $FE, $FE, $50, $A8, $50, $A8, $14, $0A
    chr_zero 2
    chr_lit $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $3E, $0E, $02
    chr_zero 10
    chr_lit $C0, $F0, $FC, $FE, $FE, $FE, $FE, $80, $50, $A8, $54, $A8, $50, $80
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 1
    chr_lit $03, $0F, $3F
    chr_ones 1
    chr_lit $8F, $83, $80, $80
    chr_zero 9
    chr_lit $80, $C0, $E0, $F0, $F8, $FC, $FE
    chr_zero 1
    chr_lit $80, $C0, $E0, $F0, $F8, $FC, $FE, $FE, $FC, $FC, $F8, $F0, $F0, $E0, $C0, $FE
    chr_lit $FC, $FC, $F8, $F0, $F0, $E0, $C0, $FE, $FE, $FE, $FE, $FE, $FC, $F8, $F0, $FE
    chr_lit $FE, $FE, $FE, $FE, $FC, $F8, $F0, $C0, $80
    chr_zero 6
    chr_lit $C0, $80
    chr_zero 6
    chr_lit $FE, $FE, $FE, $FE, $FE, $FC, $F8, $F0, $54, $AA, $54, $AA, $54, $A8, $50, $A0
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 1
    chr_lit $54, $AA, $54, $AA, $54, $A0, $40
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $54, $AA, $54, $AA, $54, $AA, $54, $AA
    chr_lit $E0, $C0, $80
    chr_zero 5
    chr_lit $E0, $C0, $80
    chr_zero 5
    chr_lit $FC, $F0, $C0
    chr_zero 5
    chr_lit $54, $A0, $40
    chr_zero 5
    chr_lit $E0, $C0, $80
    chr_zero 5
    chr_lit $40, $80
    chr_zero 6

ppu_block_16:
    chr_zero 1
    chr_lit $07, $07, $0F, $1F, $2F, $1D, $34
    chr_zero 2
    chr_lit $01, $02, $08, $01
    chr_zero 1
    chr_lit $04, $A2, $0C, $B8, $E0, $D0, $E0, $80
    chr_zero 1
    chr_lit $20
    chr_zero 1
    chr_lit $20, $40
    chr_zero 11
    chr_lit $38
    chr_zero 6
    chr_lit $3C, $46, $64, $42, $41, $50, $48, $48, $58, $30, $9B, $BD, $BE, $BF, $BF, $BB
    chr_lit $B9, $70
    chr_zero 2
    chr_lit $80, $40, $20, $10, $08, $04, $80, $C0, $60, $B0, $D8, $EC, $F6, $7B, $08, $04
    chr_lit $02, $01
    chr_zero 4
    chr_lit $F6, $7B, $3D, $1E, $0F, $07, $03, $01, $18, $08, $09, $09, $09, $09, $0B, $06
    chr_lit $E6, $76, $37, $17, $17, $17, $17, $0E
    chr_zero 7
    chr_lit $32
    chr_zero 6
    chr_lit $3C, $4E, $41, $81, $09, $19, $39, $51, $83, $06, $BF, $7F
    chr_ones 3
    chr_lit $DF, $9F, $0E
    chr_zero 1
    chr_lit $01, $02, $04, $08, $10, $21, $42, $01, $02, $05, $0B, $17, $2F, $5F, $BE, $21
    chr_lit $42, $84, $08, $10, $20, $40, $80, $5F, $BE, $7C, $F8, $F0, $E0, $C0, $80, $21
    chr_lit $22, $44, $48, $48, $48, $48, $30, $5F, $5E, $BC, $B8, $B8, $B8, $B8, $70

ppu_block_12:
    chr_zero 10
    chr_lit $20, $F0, $78, $3C, $1E, $0F
    chr_zero 10
    chr_lit $E0, $F0, $F8, $3C, $1E, $0F
    chr_zero 10
    chr_lit $0E, $3F
    chr_ones 1
    chr_lit $FC, $F0, $C0

ppu_block_13:
    chr_zero 8
    chr_lit $1F, $7F, $7F, $78, $78, $3C, $1F, $0F
    chr_zero 8
    chr_lit $03, $0F, $3F, $3C, $38, $3C, $1E, $0F
    chr_zero 8
    chr_lit $80, $C0
    chr_zero 3
    chr_lit $1C, $7E, $3F

ppu_block_14:
    chr_zero 8
    chr_lit $78, $3C, $1E, $0F, $BF, $FC, $F0, $C0
    chr_zero 8
    chr_lit $78, $3C, $1E, $0F, $07, $03, $01
    chr_zero 1

ppu_block_15:
    chr_zero 8
    chr_lit $3C, $1E, $0F, $87, $C0, $E0, $C0
    chr_zero 9
    chr_lit $80, $C0, $E0, $F0, $78, $FC, $FE, $EF
    chr_zero 10
    chr_lit $07, $1F, $1F, $1E, $1E, $0F

ppu_block_11:
    chr_plane %00111100, %01111110, %11111111, %11111111, %11111110, %11111110, %01111100, %00111000
    chr_plane %00111100, %01100110, %11001111, %10011111, %10111111, %11111111, %01111110, %00111100

ppu_block_09:
    chr_lit $41, $21, $11, $0A, $0F, $34, $C5, $04, $20, $1A, $2E, $15, $30, $4B, $2B, $0A
    chr_lit $E0, $9C, $B0, $98, $8C, $86, $83, $01, $18, $60, $78, $5C, $4E, $07, $03, $01
    chr_lit $80, $C0, $60, $30, $18, $0C, $06, $02, $C0, $E0, $70, $38, $1C, $0E, $07, $02
    chr_zero 6
    chr_lit $40, $40
    chr_zero 9
    chr_lit $0E, $01
    chr_zero 2
    chr_lit $01, $02, $02
    chr_zero 1
    chr_lit $01, $06, $01, $01, $02, $01
    chr_zero 1
    chr_lit $40, $4E, $F0, $4C, $AF, $90, $08, $08, $A0, $B0, $0C, $BF, $5F, $A8, $10
    chr_zero 6
    chr_lit $F1, $0F
    chr_zero 5
    chr_lit $F0
    chr_ones 1
    chr_lit $0F
    chr_zero 1

ppu_block_07:
    chr_zero 4
    chr_lit $01, $0F, $1F, $1F
    chr_zero 6
    chr_lit $03, $1C
    chr_zero 2
    chr_lit $3C
    chr_ones 5
    chr_zero 3
    chr_lit $3C, $3C, $C3
    chr_zero 2
    chr_lit $1F, $1F, $0F, $01
    chr_zero 4
    chr_lit $1C, $03, $10, $0E, $01
    chr_zero 3
    chr_ones 5
    chr_lit $3F
    chr_zero 4
    chr_lit $C3, $3C, $3C, $C3, $3C
    chr_zero 5
    chr_lit $07, $1F, $7F
    chr_ones 1
    chr_zero 4
    chr_lit $03, $03, $18, $30
    chr_zero 4
    chr_lit $C0, $FC, $FE
    chr_ones 1
    chr_zero 4
    chr_lit $C0, $C0, $30, $0C, $1F, $1F, $1F, $07
    chr_zero 4
    chr_lit $1C, $1C, $03, $18, $07
    chr_zero 3
    chr_ones 5
    chr_lit $7F, $73
    chr_zero 4
    chr_lit $C3, $3C, $BC, $4F, $30, $F0, $F0, $F8, $F8, $F0, $E0
    chr_zero 2
    chr_lit $30, $30, $C0
    chr_zero 1
    chr_lit $08, $10, $E0
    chr_zero 4
    chr_lit $07, $0F, $1F, $3F
    chr_ones 1
    chr_zero 3
    chr_lit $07, $07, $18
    chr_zero 1
    chr_lit $80
    chr_zero 3
    chr_lit $80, $FC, $FE
    chr_ones 2
    chr_zero 3
    chr_lit $80, $80, $60, $18, $07, $0F, $0F, $07
    chr_zero 5
    chr_lit $0C, $03, $08, $07
    chr_zero 4
    chr_ones 4
    chr_lit $3F, $1F
    chr_zero 4
    chr_lit $C3, $3C, $FC, $23, $1F
    chr_zero 1
    chr_lit $F8, $FC, $FC, $FC, $F8, $F0, $C0
    chr_zero 1
    chr_lit $38, $C0
    chr_zero 2
    chr_lit $04, $08, $F0
    chr_zero 5
    chr_lit $0F, $1F, $3F, $7F
    chr_zero 4
    chr_lit $0F
    chr_zero 7
    chr_lit $38, $FC, $FC, $FE
    chr_zero 5
    chr_lit $C0, $30, $0E, $3F, $3F, $1F, $07, $07, $03
    chr_zero 3
    chr_lit $30, $2C, $1B, $03, $04, $03
    chr_zero 1
    chr_ones 6
    chr_lit $0F, $03, $03, $0C, $30, $C0, $C0, $30, $FC, $0F, $E0, $F0, $F8, $F0, $C0, $80
    chr_zero 2
    chr_lit $C0, $30, $08, $08, $30, $40, $80
    chr_zero 4
    chr_lit $01, $07, $0F, $0F, $0F
    chr_zero 10
    chr_lit $0F
    chr_ones 5
    chr_zero 3
    chr_lit $30, $0C, $03, $03, $0C
    chr_zero 4
    chr_lit $80, $C0, $E0, $F8
    chr_zero 5
    chr_lit $C0, $C0, $30, $07, $07, $07, $03
    chr_zero 4
    chr_lit $0C, $03, $03, $04, $03
    chr_zero 3
    chr_ones 4
    chr_lit $1F, $07, $03
    chr_zero 1
    chr_lit $30, $C0, $C0, $30, $EC, $1B, $07
    chr_zero 1
    chr_lit $FC, $FC, $FC, $F8, $E0, $C0, $80
    chr_zero 1
    chr_lit $0C
    chr_zero 1
    chr_lit $04, $18, $20, $C0, $80
    chr_zero 3
    chr_lit $1F, $3F, $3F, $3F, $1F, $1F
    chr_zero 6
    chr_lit $23, $1C
    chr_zero 1
    chr_lit $78, $FC, $FE
    chr_ones 4
    chr_zero 2
    chr_lit $C0, $3C, $3C, $C3
    chr_zero 7
    chr_lit $C0, $F0, $F0
    chr_zero 6
    chr_lit $C0, $30, $3F, $1F, $0F
    chr_zero 5
    chr_lit $3C, $23, $10, $0F
    chr_zero 4
    chr_ones 3
    chr_lit $FE, $3C
    chr_zero 5
    chr_lit $C3, $3D, $FE, $3C
    chr_zero 2
    chr_lit $F0, $E0
    chr_zero 6
    chr_lit $30, $D0, $E0
    chr_zero 5

; Decompresses X 16-byte CHR tiles ($00/$FF run-length tokens + literals) from (zp_src_lo) to PPUDATA.
expand_chr_runs:
    ldy #$00
@begin_tile:
    lda #CHR_TILE_BYTES
    sta zp_arg0
@read_token:
    lda (zp_src_lo),y
    beq @read_run_count
    cmp #CHR_RUN_ONES
    beq @read_run_count
    sta PPUDATA
    inc zp_src_lo
    bne @after_literal_inc
    inc zp_src_hi
@after_literal_inc:
    dec zp_arg0
    bne @read_token
    dex
    bne @begin_tile
    rts
@read_run_count:
    sta zp_arg0 + 1
    inc zp_src_lo
    bne @fetch_run_count
    inc zp_src_hi
@fetch_run_count:
    lda (zp_src_lo),y
    tay
    inc zp_src_lo
    bne @load_run_value
    inc zp_src_hi
@load_run_value:
    lda zp_arg0 + 1
@emit_run_byte:
    sta PPUDATA
    dec zp_arg0
    beq @run_crosses_tile
@consume_run_count:
    dey
    bne @emit_run_byte
    beq @read_token
@run_crosses_tile:
    lda #CHR_TILE_BYTES
    sta zp_arg0
    lda zp_arg0 + 1
    dex
    bne @consume_run_count
    rts

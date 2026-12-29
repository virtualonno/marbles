; Bank 2: NT, attribute and row-sprite sources and pointers.
; NT pointers use parallel low/high arrays. Attribute words select
; eight-byte windows; sprite rows contain (tile, attributes, X)*, 0.

practice_nt_rows_lo:  .byte <practice_nt_row_00, <practice_nt_row_01, <practice_nt_row_02, <practice_nt_row_03
    .byte <practice_nt_row_04, <practice_nt_row_05, <practice_nt_row_06, <practice_nt_row_07
    .byte <practice_nt_row_08, <practice_nt_row_09, <practice_nt_row_10, <practice_nt_row_11
    .byte <practice_nt_row_12, <practice_nt_row_13, <practice_nt_row_14, <practice_nt_row_15
    .byte <practice_nt_row_16, <practice_nt_row_17, <practice_nt_row_18, <practice_nt_row_19
    .byte <practice_nt_row_20, <practice_nt_row_21, <practice_nt_row_22, <practice_nt_row_23
    .byte <practice_nt_row_24, <practice_nt_row_25, <practice_nt_row_26, <practice_nt_row_27
    .byte <practice_nt_row_28, <practice_nt_row_29, <practice_nt_row_30, <practice_nt_row_31
    .byte <practice_nt_row_32, <practice_nt_row_33, <practice_nt_row_34, <practice_nt_row_35
    .byte <practice_nt_row_36, <practice_nt_row_37, <practice_nt_row_38, <practice_nt_row_39
    .byte <practice_nt_row_40, <practice_nt_row_41, <practice_nt_row_42, <practice_nt_row_43
    .byte <practice_nt_row_44, <practice_nt_row_45, <practice_nt_row_46, <practice_nt_row_47
    .byte <practice_nt_row_48, <practice_nt_row_49, <practice_nt_row_50, <practice_nt_row_51
    .byte <practice_nt_row_52, <practice_nt_row_53, <practice_nt_row_54, <practice_nt_row_55
    .byte <practice_nt_row_56, <practice_nt_row_57, <practice_nt_row_58, <practice_nt_row_59
    .byte <practice_nt_row_60, <practice_nt_row_61, <practice_nt_row_62, <practice_nt_row_63
    .byte <practice_nt_row_64, <practice_nt_row_65, <practice_nt_row_66, <practice_nt_row_67
    .byte <practice_nt_row_68, <practice_nt_row_69, <practice_nt_row_70, <practice_nt_row_71
    .byte <practice_nt_row_72, <practice_nt_row_73, <practice_nt_row_74, <practice_nt_row_75
    .byte <practice_nt_row_76, <practice_nt_row_77, <practice_nt_row_78, <practice_nt_row_78
    .byte <practice_nt_row_78

practice_nt_rows_hi:  .byte >practice_nt_row_00, >practice_nt_row_01, >practice_nt_row_02, >practice_nt_row_03
    .byte >practice_nt_row_04, >practice_nt_row_05, >practice_nt_row_06, >practice_nt_row_07
    .byte >practice_nt_row_08, >practice_nt_row_09, >practice_nt_row_10, >practice_nt_row_11
    .byte >practice_nt_row_12, >practice_nt_row_13, >practice_nt_row_14, >practice_nt_row_15
    .byte >practice_nt_row_16, >practice_nt_row_17, >practice_nt_row_18, >practice_nt_row_19
    .byte >practice_nt_row_20, >practice_nt_row_21, >practice_nt_row_22, >practice_nt_row_23
    .byte >practice_nt_row_24, >practice_nt_row_25, >practice_nt_row_26, >practice_nt_row_27
    .byte >practice_nt_row_28, >practice_nt_row_29, >practice_nt_row_30, >practice_nt_row_31
    .byte >practice_nt_row_32, >practice_nt_row_33, >practice_nt_row_34, >practice_nt_row_35
    .byte >practice_nt_row_36, >practice_nt_row_37, >practice_nt_row_38, >practice_nt_row_39
    .byte >practice_nt_row_40, >practice_nt_row_41, >practice_nt_row_42, >practice_nt_row_43
    .byte >practice_nt_row_44, >practice_nt_row_45, >practice_nt_row_46, >practice_nt_row_47
    .byte >practice_nt_row_48, >practice_nt_row_49, >practice_nt_row_50, >practice_nt_row_51
    .byte >practice_nt_row_52, >practice_nt_row_53, >practice_nt_row_54, >practice_nt_row_55
    .byte >practice_nt_row_56, >practice_nt_row_57, >practice_nt_row_58, >practice_nt_row_59
    .byte >practice_nt_row_60, >practice_nt_row_61, >practice_nt_row_62, >practice_nt_row_63
    .byte >practice_nt_row_64, >practice_nt_row_65, >practice_nt_row_66, >practice_nt_row_67
    .byte >practice_nt_row_68, >practice_nt_row_69, >practice_nt_row_70, >practice_nt_row_71
    .byte >practice_nt_row_72, >practice_nt_row_73, >practice_nt_row_74, >practice_nt_row_75
    .byte >practice_nt_row_76, >practice_nt_row_77, >practice_nt_row_78, >practice_nt_row_78
    .byte >practice_nt_row_78

practice_nt_row_00:
    row_begin
    row_blank 3
    row_lit $1E, $01
    row_blank 10
    row_lit $1E, $01
    row_blank 10
    row_lit $1E, $01
    row_blank 3
    row_end

practice_nt_row_01:
    row_begin
    row_lit $00, $00, $1E, $02, $03, $01
    row_blank 8
    row_lit $1E, $02, $03, $01
    row_blank 8
    row_lit $1E, $02, $03, $01, $00, $00
    row_end

practice_nt_row_02:
    row_begin
    row_lit $00, $1E, $02, $03, $02, $03, $01
    row_blank 6
    row_lit $1E, $02, $03, $02, $03, $01
    row_blank 6
    row_lit $1E, $02, $03, $02, $03, $01, $00
    row_end

practice_nt_row_03:
    row_begin
    row_lit $05, $06, $03, $02, $03, $02, $03, $07, $08, $00, $00, $04, $05, $06, $03, $02
    row_lit $03, $02, $03, $07, $08, $00, $00, $04, $05, $06, $03, $02, $03, $02, $03, $07
    row_end

practice_nt_row_04:
    row_begin
    row_lit $0B, $0C, $06, $03, $02, $03, $0D, $0E, $03, $07, $09
    row_cycle_abc 3
    row_lit $06, $03, $02, $03, $0D, $0E, $03, $07, $09
    row_cycle_abc 3
    row_lit $06, $03, $02, $03, $0D, $0E
    row_end

practice_nt_row_05:
    row_begin
    row_cycle_abc 3
    row_lit $06, $03, $0D, $0E, $03, $0D, $11, $0F, $10
    row_cycle_abc 3
    row_lit $06, $03, $0D, $0E, $03, $0D, $11, $0F, $10
    row_cycle_abc 3
    row_lit $06, $03, $0D, $0E, $03
    row_end

practice_nt_row_06:
    row_begin
    row_lit $10, $0A, $0B, $17, $12, $13, $03, $0D, $11, $14, $11, $0F, $10, $0A, $0B, $17
    row_lit $12, $13, $03, $0D, $11, $14, $11, $0F, $10, $0A, $0B, $17, $12, $13, $03, $0D
    row_end

practice_nt_row_07:
    row_begin
    row_lit $0F, $15, $16, $17, $16, $17, $12, $18, $14, $11, $14, $11, $0F, $15, $16, $17
    row_lit $16, $17, $12, $18, $14, $11, $14, $11, $0F, $15, $16, $17, $16, $17, $12, $18
    row_end

practice_nt_row_08:
    row_begin
    row_lit $0E, $03, $19, $15, $16, $0C, $0A, $1A, $18, $14, $11, $14, $0E, $03, $19, $15
    row_lit $16, $0C, $0A, $1A, $18, $14, $11, $14, $0E, $03, $19, $15, $16, $0C, $0A, $1A
    row_end

practice_nt_row_09:
    row_begin
    row_lit $03, $0D, $0E, $2A, $2B, $0B, $0C, $0A, $1A, $18, $14, $0E, $03, $0D, $0E, $03
    row_lit $1B, $0B, $0C, $0A, $1A, $18, $14, $0E, $03, $0D, $0E, $2A, $2B, $0B, $0C, $0A
    row_end

practice_nt_row_10:
    row_begin
    row_lit $0D, $0E, $2A, $20, $30, $31, $0B, $0C, $0A, $1A, $13, $03, $0D, $0E, $03, $02
    row_lit $03, $1B, $0B, $0C, $0A, $1A, $13, $03, $0D, $0E, $2A, $20, $30, $31, $0B, $0C
    row_end

practice_nt_row_11:
    row_begin
    row_lit $13, $2A, $20, $20, $97, $24, $31, $0B, $17, $16, $17, $12, $13, $03, $02, $03
    row_lit $02, $03, $1B, $0B, $17, $16, $17, $12, $13, $2A, $20, $20, $97, $24, $31, $0B
    row_end

practice_nt_row_12:
    row_begin
    row_lit $0C, $25, $20, $20, $97, $30, $26, $19, $15, $16, $17, $16, $0C, $06, $03, $02
    row_lit $03, $02, $03, $19, $15, $16, $17, $16, $0C, $25, $20, $20, $97, $30, $26, $19
    row_end

practice_nt_row_13:
    row_begin
    row_lit $0B, $0C, $25, $20, $97, $27, $0D, $0E, $03, $19, $10
    row_cycle_abc 3
    row_lit $06, $03, $02, $03, $0D, $0E, $03, $19, $10
    row_cycle_abc 3
    row_lit $25, $20, $97, $27, $0D, $0E
    row_end

practice_nt_row_14:
    row_begin
    row_cycle_abc 3
    row_lit $25, $27, $0D, $0E, $03, $0D, $11, $0F, $10
    row_cycle_abc 3
    row_lit $06, $03, $0D, $0E, $03, $0D, $11, $0F, $10
    row_cycle_abc 3
    row_lit $25, $27, $0D, $0E, $03
    row_end

practice_nt_row_15:
    row_begin
    row_lit $10, $0A, $0B, $17, $12, $13, $03, $0D, $11, $14, $11, $0F, $10, $0A, $0B, $17
    row_lit $12, $13, $03, $0D, $11, $14, $11, $0F, $10, $0A, $0B, $17, $12, $13, $03, $0D
    row_end

practice_nt_row_16:
    row_begin
    row_lit $0F, $15
    row_alt16 4
    row_lit $12, $18, $14, $11, $14, $11, $0F, $15
    row_alt16 4
    row_lit $12, $18, $14, $11, $14, $11, $0F, $15
    row_alt16 4
    row_lit $12, $18
    row_end

practice_nt_row_17:
    row_begin
    row_lit $0E, $03, $19, $15, $16, $0C, $0A, $1A, $18, $14, $11, $14, $0E, $03, $19, $15
    row_lit $16, $0C, $0A, $1A, $18, $14, $11, $14, $0E, $03, $19, $15, $16, $0C, $0A, $1A
    row_end

practice_nt_row_18:
    row_begin
    row_lit $03, $0D, $0E, $03, $1B, $0B, $0C, $0A, $1A, $18, $14, $0E, $28, $29, $0E, $2A
    row_lit $2B, $0B, $2C, $2D, $1A, $18, $14, $0E, $03, $0D, $0E, $03, $1B, $0B, $0C, $0A
    row_end

practice_nt_row_19:
    row_begin
    row_lit $0D, $0E, $03, $02, $03, $1B, $0B, $0C, $0A, $1A, $13, $03, $2E, $2F, $2A, $20
    row_lit $30, $31, $32, $33, $0A, $1A, $13, $03, $0D, $0E, $03, $02, $03, $1B, $0B, $0C
    row_end

practice_nt_row_20:
    row_begin
    row_lit $13, $03, $02, $03, $02, $03, $1B, $0B, $17, $16, $17, $34, $37, $38, $35, $20
    row_lit $97, $36, $37, $38, $39, $16, $17, $12, $13, $03, $02, $03, $02, $03, $1B, $0B
    row_end

practice_nt_row_21:
    row_begin
    row_lit $0C, $06, $03, $02, $03, $02, $03, $19, $15, $16, $3A, $3B, $40, $41, $3C, $3D
    row_lit $3E, $3F, $40, $41, $42, $43, $17, $16, $0C, $06, $03, $02, $03, $02, $03, $19
    row_end

practice_nt_row_22:
    row_begin
    row_lit $0B, $0C, $06, $03, $02, $03, $0D, $0E, $03, $9F, $44, $45, $46, $47, $48, $49
    row_lit $44, $45, $46, $47, $48, $49, $4A
    row_cycle_abc 3
    row_lit $06, $03, $02, $03, $0D, $0E
    row_end

practice_nt_row_23:
    row_begin
    row_cycle_abc 3
    row_lit $06, $03, $0D, $0E, $03, $98, $99, $30, $20, $4B, $4C, $20, $20, $30, $20, $4B
    row_lit $4C, $20, $20, $4D, $4E
    row_cycle_abc 3
    row_lit $06, $03, $0D, $0E, $03
    row_end

practice_nt_row_24:
    row_begin
    row_lit $0C, $0A, $0B, $17, $12, $13, $03, $98, $99, $20, $97, $4F, $50, $4F, $50, $20
    row_lit $97, $4F, $50, $4F, $50, $20, $97, $51, $4E, $0A, $0B, $17, $12, $13, $03, $0D
    row_end

practice_nt_row_25:
    row_begin
    row_lit $0B, $17
    row_alt16 4
    row_lit $12, $9A, $20, $20, $97, $52, $6D, $6E, $6F, $20, $97, $52, $6D, $6E, $6F, $20
    row_lit $97, $30, $53, $15, $16, $17, $16, $17, $12, $13
    row_end

practice_nt_row_26:
    row_begin
    row_alt16 5
    row_lit $0C, $0A, $74, $75, $20, $97
    row_fill20 5
    row_lit $97
    row_fill20 5
    row_lit $97, $57, $58, $03, $19, $15
    row_alt16 4
    row_end

practice_nt_row_27:
    row_begin
    row_alt16 3
    row_lit $0C
    row_cycle_abc 4
    row_lit $74, $75, $5E, $60, $5F, $60, $61, $62, $63, $64, $5F, $60, $5F, $50, $57, $66
    row_lit $03, $0D, $0E, $03, $19, $15, $16, $17
    row_end

practice_nt_row_28:
    row_begin
    row_lit $9B, $4E
    row_cycle_abc 7
    row_lit $74, $6C, $6D, $6E, $6F, $20, $70, $71, $20, $52, $6D, $6E, $72, $66, $03, $0D
    row_lit $0E, $03, $0D, $0E, $03, $9F, $9E
    row_end

practice_nt_row_29:
    row_begin
    row_lit $20, $A1, $4E
    row_cycle_abc 7
    row_lit $74, $75, $20, $20, $76, $70, $77, $78, $20, $20, $79, $7A, $03, $0D, $0E, $03
    row_lit $0D, $0E, $03, $98, $99, $20
    row_end

practice_nt_row_30:
    row_begin
    row_lit $20, $20, $A1, $4E
    row_cycle_abc 7
    row_lit $7F, $80, $81, $77, $82, $16, $17, $83, $84, $7A, $03, $0D, $0E, $03, $0D, $0E
    row_lit $03, $98, $99, $20, $20
    row_end

practice_nt_row_31:
    row_begin
    row_fill20 3
    row_lit $A1, $4E
    row_cycle_abc 8
    row_lit $17
    row_alt16 5
    row_lit $8B, $03, $0D, $0E, $03, $0D, $0E, $03, $98, $99
    row_fill20 3
    row_end

practice_nt_row_32:
    row_begin
    row_fill20 4
    row_lit $A1, $4E
    row_cycle_abc 5
    row_lit $17
    row_alt16 8
    row_lit $12, $13, $03, $0D, $0E, $03, $98, $99
    row_fill20 4
    row_end

practice_nt_row_33:
    row_begin
    row_fill20 5
    row_lit $A1, $4E, $0A, $0B, $17
    row_alt16 12
    row_lit $12, $13, $03, $98, $99
    row_fill20 5
    row_end

practice_nt_row_34:
    row_begin
    row_fill20 6
    row_lit $A1, $9C
    row_alt16 15
    row_lit $17, $93, $99
    row_fill20 6
    row_end

practice_nt_row_35:
    row_begin
    row_lit $20, $A4, $78
    row_fill20 5
    row_lit $9B, $9C
    row_alt16 12
    row_lit $9D, $9E
    row_fill20 5
    row_lit $A4, $78, $20
    row_end

practice_nt_row_36:
    row_begin
    row_lit $A5, $16, $17, $83, $78
    row_fill20 5
    row_lit $9B, $9C
    row_alt16 8
    row_lit $9D, $9E
    row_fill20 5
    row_lit $A4, $A5, $16, $17, $83
    row_end

practice_nt_row_37:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $E9, $EF, $30
    row_fill20 4
    row_lit $E7, $17
    row_alt16 5
    row_lit $E8
    row_fill20 6
    row_lit $A5
    row_alt16 5
    row_end

practice_nt_row_38:
    row_begin
    row_lit $9C, $16, $17, $9D, $9E, $20, $97, $97, $EE, $30, $A4, $A5
    row_alt16 8
    row_lit $83, $78
    row_fill20 5
    row_lit $9B, $9C, $16, $17, $9D
    row_end

practice_nt_row_39:
    row_begin
    row_lit $24, $9B, $9E
    row_fill20 3
    row_lit $97, $97, $EA, $EB
    row_alt16 10
    row_lit $16, $17, $83, $78
    row_fill20 5
    row_lit $9B, $9E, $20
    row_end

practice_nt_row_40:
    row_begin
    row_lit $97, $24
    row_fill20 4
    row_lit $EA, $EB
    row_alt16 11
    row_lit $15
    row_alt16 4
    row_lit $83, $78, $EE, $EF
    row_fill20 4
    row_end

practice_nt_row_41:
    row_begin
    row_lit $97, $97, $20, $20, $A4, $A5
    row_alt16 11
    row_lit $A0, $FE, $F9, $86, $15
    row_alt16 4
    row_lit $EC, $ED, $EE, $EF, $20, $20
    row_end

practice_nt_row_42:
    row_begin
    row_lit $97, $97, $A4, $A5
    row_alt16 11
    row_lit $A0, $FE, $5D, $0B, $90, $F8, $F9, $86, $15
    row_alt16 4
    row_lit $EC, $ED, $20, $20
    row_end

practice_nt_row_43:
    row_begin
    row_lit $EA, $EB
    row_alt16 11
    row_lit $A0, $FE, $5D, $0B, $0C, $0A, $03, $0D, $0E, $04, $85
    row_alt16 6
    row_lit $E9, $20
    row_end

practice_nt_row_44:
    row_begin
    row_lit $9B, $9C
    row_alt16 9
    row_lit $C4, $FE, $5D, $0B, $0C, $0A, $54, $55, $56, $92, $85
    row_alt16 6
    row_lit $9D, $9E, $20, $20
    row_end

practice_nt_row_45:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 7
    row_lit $B3, $B4, $0C, $0A, $54, $55, $56, $7B, $85
    row_alt16 6
    row_lit $9D, $9E
    row_fill20 4
    row_end

practice_nt_row_46:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 5
    row_lit $B7, $B8, $B9, $8C, $56, $7B, $85
    row_alt16 6
    row_lit $9D, $9E
    row_fill20 4
    row_lit $A4, $A5
    row_end

practice_nt_row_47:
    row_begin
    row_lit $20, $EF
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 3
    row_lit $BA, $BB, $8E, $87, $C3
    row_alt16 7
    row_lit $E8
    row_fill20 4
    row_lit $A4, $A5, $16, $17
    row_end

practice_nt_row_48:
    row_begin
    row_lit $83, $ED, $EE, $EF
    row_fill20 4
    row_lit $9B, $9C, $16, $BC, $BD, $95, $F8, $F9, $86, $15
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C, $16, $17
    row_end

practice_nt_row_49:
    row_begin
    row_lit $16, $17, $EC, $ED, $EE, $EF
    row_fill20 4
    row_lit $9B, $F3, $F4, $03, $0D, $0E, $F8, $F9, $86, $15
    row_alt16 3
    row_lit $D8, $D9, $17, $83, $78, $EF, $20, $9B, $9C
    row_end

practice_nt_row_50:
    row_begin
    row_alt16 4
    row_lit $EC, $ED, $EE, $EF
    row_fill20 4
    row_lit $F7, $F5, $F6, $03, $0D, $0E, $F8, $F9, $86, $DA, $DB, $8F, $DE, $17, $16, $17
    row_lit $EC, $EE, $EF, $20
    row_end

practice_nt_row_51:
    row_begin
    row_alt16 6
    row_ascending 4, $EC
    row_fill20 4
    row_lit $F7, $F5, $F6, $03, $0D, $90, $94, $59, $7D, $E2, $20, $17, $9D, $9E, $D7, $97
    row_lit $97, $EE
    row_end

practice_nt_row_52:
    row_begin
    row_alt16 8
    row_lit $EC, $97, $EE, $EF
    row_fill20 4
    row_lit $FD, $5A, $5B, $03, $67, $68, $69, $E3, $20, $9E, $20, $20, $D7, $97, $EA, $EB
    row_end

practice_nt_row_53:
    row_begin
    row_alt16 6
    row_lit $9D, $9E, $D7, $97, $97, $97, $30, $20, $A4, $FC, $FE, $7E, $88, $89, $8A, $8F
    row_lit $DE, $20
    row_fill20 4
    row_lit $A2, $EB, $16, $17
    row_end

practice_nt_row_54:
    row_begin
    row_alt16 4
    row_lit $9D, $9E, $D7, $BE, $BF, $97, $97, $97, $EA, $FC, $FE, $5D, $0B, $0C, $73, $7C
    row_lit $7D, $E2
    row_fill20 4
    row_lit $AF, $A8, $A9, $17, $16, $17
    row_end

practice_nt_row_55:
    row_begin
    row_lit $16, $17, $9D, $9E, $20, $20, $D7, $DF, $E0, $E1, $CF, $F0, $FE, $5D, $0B, $0C
    row_lit $0A, $54, $55, $56, $5C, $6A, $20, $20, $A4, $AA, $AD, $C5, $C6, $C7, $C8, $17
    row_end

practice_nt_row_56:
    row_begin
    row_lit $16, $17, $83, $78, $20, $20, $D7, $20, $F1
    row_ascending 4, $B1
    row_lit $0C, $0A, $54, $55, $56, $6B, $6F, $20, $20, $D7, $9C, $16
    row_ascending 6, $C9
    row_lit $17
    row_end

practice_nt_row_57:
    row_begin
    row_lit $16, $17, $9D, $9E, $20, $20, $D7, $20, $F2
    row_ascending 5, $B5
    row_lit $8C, $56, $6B, $6F
    row_fill20 4
    row_lit $D7, $20, $9B, $9C, $16, $D0, $D1, $D2, $16, $17
    row_end

practice_nt_row_58:
    row_begin
    row_lit $16, $17, $E9
    row_fill20 3
    row_lit $D7, $20, $20, $DF, $E0, $BA, $BB, $8E, $87, $FA
    row_fill20 6
    row_lit $D7
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_end

practice_nt_row_59:
    row_begin
    row_lit $16, $17, $83, $78, $20, $20, $D7, $20, $20, $20, $F1, $BC, $BD, $95, $F8, $F9
    row_lit $E4, $50
    row_fill20 4
    row_lit $D7, $20, $20, $20, $A4, $A5
    row_alt16 4
    row_end

practice_nt_row_60:
    row_begin
    row_lit $16, $17, $16, $D3, $D4, $96, $D7, $EF, $20, $20, $F2, $F3, $F4, $03, $0D, $0E
    row_lit $F8, $F9, $E4, $50
    row_fill20 3
    row_lit $DC, $DD, $20, $9B, $9C
    row_alt16 4
    row_end

practice_nt_row_61:
    row_begin
    row_lit $16, $1F, $21, $23, $22, $1C, $83, $ED, $EE, $EF, $20, $20, $F7, $F5, $F6, $03
    row_lit $0D, $0E, $F8, $F9, $E4, $E5, $E6, $8F, $DE, $EF, $20, $20, $E7, $17, $16, $17
    row_end

practice_nt_row_62:
    row_begin
    row_lit $16, $A3, $A6, $A7, $AB, $AC, $AE, $9E, $97, $97, $EE, $EF, $20, $20, $F7, $F5
    row_lit $F6, $03, $0D, $90, $94, $59, $7D, $E2, $D7, $97, $EF, $91
    row_alt16 4
    row_end

practice_nt_row_63:
    row_begin
    row_lit $16, $17, $8D, $65, $B0, $9E, $20, $20
    row_fill97 4
    row_lit $EE
    row_fill20 3
    row_lit $FD, $5A, $5B, $03, $67, $68, $69, $E3, $D7, $97, $97, $EE, $9B, $9C, $16, $17
    row_end

practice_nt_row_64:
    row_begin
    row_lit $16, $17, $9D, $9E
    row_fill20 4
    row_fill97 5
    row_lit $30, $A4, $FC, $FE, $7E, $88, $89, $8A, $8F, $DE, $20, $D7
    row_fill97 3
    row_lit $EE, $91, $16, $17
    row_end

practice_nt_row_65:
    row_begin
    row_lit $16, $17, $83, $78
    row_fill20 4
    row_fill97 4
    row_lit $EA, $FB, $FE, $5D, $0B, $0C, $73, $7C, $7D, $E2, $20, $20, $D7
    row_fill97 3
    row_lit $EA, $EB, $A9, $17
    row_end

practice_nt_row_66:
    row_begin
    row_lit $9B, $9C, $16, $17, $83, $78, $20, $20, $97, $97, $EA, $FB, $FE, $5D, $0B, $0C
    row_lit $0A, $54, $55, $56, $5C, $6A, $20, $20, $D7, $97, $EA, $EB, $AD, $C5, $C6, $C7
    row_end

practice_nt_row_67:
    row_begin
    row_lit $A4, $A5, $16, $17, $9D, $9E, $20, $20, $EA, $FB, $FE, $5D, $0B, $0C, $0A, $54
    row_lit $55, $56, $6B, $6F
    row_fill20 4
    row_lit $A2, $EB, $16, $C9, $CA, $CB, $CC, $CD
    row_end

practice_nt_row_68:
    row_begin
    row_alt16 3
    row_lit $E8, $20, $20, $A4, $FC, $FE, $5D, $0B, $0C, $0A, $54, $55, $56, $6B, $6F
    row_fill20 4
    row_lit $A4, $A5, $16, $17, $9D, $9E, $9B, $9C, $D1, $D2
    row_end

practice_nt_row_69:
    row_begin
    row_lit $9B, $9C, $16, $17, $83, $FC, $FE, $5D, $0B, $0C, $0A, $54, $55, $56, $6B, $6F
    row_fill20 4
    row_lit $A4, $A5, $16, $17, $9D, $9E, $20, $20, $24, $20, $9B, $9C
    row_end

practice_nt_row_70:
    row_begin
    row_lit $20, $20, $E7, $0C, $FE, $5D, $0B, $0C, $0A, $54, $55, $56, $6B, $6F
    row_fill20 4
    row_lit $A4, $A5, $16, $17, $9D, $9E
    row_fill20 4
    row_lit $30
    row_fill20 3
    row_end

practice_nt_row_71:
    row_begin
    row_lit $A4, $FC, $FE, $5D, $0B, $0C, $0A, $54, $55, $56, $6B, $6F
    row_fill20 4
    row_lit $A4, $A5, $16, $17, $9D, $9E
    row_fill20 6
    row_lit $97, $24, $20, $20
    row_end

practice_nt_row_72:
    row_begin
    row_lit $C0, $5D, $0B, $0C, $0A, $54, $55, $56, $7B, $85, $83, $78, $20, $20, $A4, $A5
    row_lit $16, $17, $9D, $9E
    row_fill20 8
    row_lit $97, $30, $20, $20
    row_end

practice_nt_row_73:
    row_begin
    row_lit $C1, $4E, $0A, $54, $55, $56, $6B, $6F, $9B, $9C, $16, $17, $83, $A5, $16, $17
    row_lit $9D, $9E
    row_fill20 10
    row_lit $97, $97, $24, $20
    row_end

practice_nt_row_74:
    row_begin
    row_lit $20, $A1, $C2, $56, $6B, $6F, $20, $20, $24, $20, $9B, $9C, $16, $17, $9D, $9E
    row_fill20 12
    row_lit $97, $97, $30, $20
    row_end

practice_nt_row_75:
    row_begin
    row_fill20 8
    row_lit $30
    row_fill20 3
    row_lit $9B, $9E
    row_fill20 14
    row_fill97 3
    row_lit $20
    row_end

practice_nt_row_76:
    row_begin
    row_fill20 8
    row_lit $97, $24
    row_fill20 3
    row_lit $D7
    row_fill20 14
    row_fill97 3
    row_lit $20
    row_end

practice_nt_row_77:
    row_begin
    row_fill20 8
    row_lit $97, $30
    row_fill20 3
    row_lit $D7
    row_fill20 14
    row_fill97 3
    row_lit $20
    row_end

practice_nt_row_78:
    row_begin
    row_fill20 8
    row_lit $97, $97
    row_fill20 3
    row_lit $D7
    row_fill20 14
    row_fill97 3
    row_lit $20
    row_end

practice_attr_rows:  .word practice_attr_row_00, practice_attr_row_01, practice_attr_row_02, practice_attr_row_03
    .word practice_attr_row_04, practice_attr_row_05, practice_attr_row_06, practice_attr_row_07
    .word practice_attr_row_08, practice_attr_row_09, practice_attr_row_10, practice_attr_row_11
    .word practice_attr_row_12, practice_attr_row_13, practice_attr_row_14, practice_attr_row_15
    .word practice_attr_row_16, practice_attr_row_17, practice_attr_row_18, practice_attr_row_19

practice_attr_row_00:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_01:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_02:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1

practice_attr_row_03:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1

practice_attr_row_04:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_05:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 1
    attr_quad 0, 0, 1, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_06:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 1
    attr_quad 1, 0, 1, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 1, 0, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_07:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 0
    attr_quad 0, 1, 0, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 1, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_08:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_09:
    attr_quad 1, 1, 1, 0
    attr_quad 1, 1, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 1
    attr_quad 0, 0, 1, 0

practice_attr_row_10:
    attr_quad 1, 0, 1, 0
    attr_quad 0, 1, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 0
    attr_quad 1, 0, 1, 0

practice_attr_row_11:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

practice_attr_row_12:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 2, 2

practice_attr_row_13:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 2
    attr_quad 2, 2, 2, 2
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 0, 0

practice_attr_row_14:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 2
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 2
    attr_quad 1, 0, 1, 1
    attr_quad 0, 0, 0, 0

practice_attr_row_15:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 2, 1
    attr_quad 1, 1, 1, 1

practice_attr_row_16:
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 1, 2, 1
    attr_quad 1, 0, 0, 0

practice_attr_row_17:
    attr_quad 1, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 1

practice_attr_row_18:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 1
    attr_quad 0, 0, 2, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1

practice_attr_row_19:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 2, 0, 2, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1

practice_sprite_rows_lo:  .byte <practice_sprite_row_00, <practice_sprite_row_01, <practice_sprite_row_02, <practice_sprite_row_03
    .byte <practice_sprite_row_04, <practice_sprite_row_05, <practice_sprite_row_06, <practice_sprite_row_07
    .byte <practice_sprite_row_08, <practice_sprite_row_09, <practice_sprite_row_10, <practice_sprite_row_11
    .byte <practice_sprite_row_12, <practice_sprite_row_13, <practice_sprite_row_14, <practice_sprite_row_15
    .byte <practice_sprite_row_16, <practice_sprite_row_17, <practice_sprite_row_18, <practice_sprite_row_19
    .byte <practice_sprite_row_20, <practice_sprite_row_21, <practice_sprite_row_22, <practice_sprite_row_23
    .byte <practice_sprite_row_24, <practice_sprite_row_25, <practice_sprite_row_26, <practice_sprite_row_27
    .byte <practice_sprite_row_28, <practice_sprite_row_29, <practice_sprite_row_30, <practice_sprite_row_31
    .byte <practice_sprite_row_32, <practice_sprite_row_33, <practice_sprite_row_34, <practice_sprite_row_35
    .byte <practice_sprite_row_36, <practice_sprite_row_37, <practice_sprite_row_38, <practice_sprite_row_39
    .byte <practice_sprite_row_40, <practice_sprite_row_41, <practice_sprite_row_42, <practice_sprite_row_43
    .byte <practice_sprite_row_44, <practice_sprite_row_45, <practice_sprite_row_46, <practice_sprite_row_47
    .byte <practice_sprite_row_48, <practice_sprite_row_49, <practice_sprite_row_50, <practice_sprite_row_51
    .byte <practice_sprite_row_52, <practice_sprite_row_53, <practice_sprite_row_54, <practice_sprite_row_55
    .byte <practice_sprite_row_56, <practice_sprite_row_57, <practice_sprite_row_58, <practice_sprite_row_59
    .byte <practice_sprite_row_60, <practice_sprite_row_61, <practice_sprite_row_62, <practice_sprite_row_63
    .byte <practice_sprite_row_64, <practice_sprite_row_65, <practice_sprite_row_66, <practice_sprite_row_67
    .byte <practice_sprite_row_68, <practice_sprite_row_69, <practice_sprite_row_70, <practice_sprite_row_71
    .byte <practice_sprite_row_72, <practice_sprite_row_73, <practice_sprite_row_74, <practice_sprite_row_75
    .byte <practice_sprite_row_76, <practice_sprite_row_77, <practice_sprite_row_78, <practice_sprite_row_79
    .byte <practice_sprite_row_80, <practice_sprite_row_81, <practice_sprite_row_82, <practice_sprite_row_83

practice_sprite_rows_hi:  .byte >practice_sprite_row_00, >practice_sprite_row_01, >practice_sprite_row_02, >practice_sprite_row_03
    .byte >practice_sprite_row_04, >practice_sprite_row_05, >practice_sprite_row_06, >practice_sprite_row_07
    .byte >practice_sprite_row_08, >practice_sprite_row_09, >practice_sprite_row_10, >practice_sprite_row_11
    .byte >practice_sprite_row_12, >practice_sprite_row_13, >practice_sprite_row_14, >practice_sprite_row_15
    .byte >practice_sprite_row_16, >practice_sprite_row_17, >practice_sprite_row_18, >practice_sprite_row_19
    .byte >practice_sprite_row_20, >practice_sprite_row_21, >practice_sprite_row_22, >practice_sprite_row_23
    .byte >practice_sprite_row_24, >practice_sprite_row_25, >practice_sprite_row_26, >practice_sprite_row_27
    .byte >practice_sprite_row_28, >practice_sprite_row_29, >practice_sprite_row_30, >practice_sprite_row_31
    .byte >practice_sprite_row_32, >practice_sprite_row_33, >practice_sprite_row_34, >practice_sprite_row_35
    .byte >practice_sprite_row_36, >practice_sprite_row_37, >practice_sprite_row_38, >practice_sprite_row_39
    .byte >practice_sprite_row_40, >practice_sprite_row_41, >practice_sprite_row_42, >practice_sprite_row_43
    .byte >practice_sprite_row_44, >practice_sprite_row_45, >practice_sprite_row_46, >practice_sprite_row_47
    .byte >practice_sprite_row_48, >practice_sprite_row_49, >practice_sprite_row_50, >practice_sprite_row_51
    .byte >practice_sprite_row_52, >practice_sprite_row_53, >practice_sprite_row_54, >practice_sprite_row_55
    .byte >practice_sprite_row_56, >practice_sprite_row_57, >practice_sprite_row_58, >practice_sprite_row_59
    .byte >practice_sprite_row_60, >practice_sprite_row_61, >practice_sprite_row_62, >practice_sprite_row_63
    .byte >practice_sprite_row_64, >practice_sprite_row_65, >practice_sprite_row_66, >practice_sprite_row_67
    .byte >practice_sprite_row_68, >practice_sprite_row_69, >practice_sprite_row_70, >practice_sprite_row_71
    .byte >practice_sprite_row_72, >practice_sprite_row_73, >practice_sprite_row_74, >practice_sprite_row_75
    .byte >practice_sprite_row_76, >practice_sprite_row_77, >practice_sprite_row_78, >practice_sprite_row_79
    .byte >practice_sprite_row_80, >practice_sprite_row_81, >practice_sprite_row_82, >practice_sprite_row_83

practice_sprite_row_00:
    sprite_row_end

practice_sprite_row_01:
    sprite_row_end

practice_sprite_row_02:
    sprite_row_end

practice_sprite_row_03:
    sprite_row_end

practice_sprite_row_04:
    sprite_row_end

practice_sprite_row_05:
    sprite_row_end

practice_sprite_row_06:
    sprite_row_end

practice_sprite_row_07:
    sprite_row_end

practice_sprite_row_08:
    sprite_row_end

practice_sprite_row_09:
    sprite_row_end

practice_sprite_row_10:
    sprite_row_end

practice_sprite_row_11:
    sprite_row_end

practice_sprite_row_12:
    sprite_row_end

practice_sprite_row_13:
    sprite_row_end

practice_sprite_row_14:
    sprite_row_end

practice_sprite_row_15:
    sprite_row_end

practice_sprite_row_16:
    sprite_row_end

practice_sprite_row_17:
    sprite_row_end

practice_sprite_row_18:
    sprite_row_end

practice_sprite_row_19:
    sprite_row_end

practice_sprite_row_20:
    sprite_row_end

practice_sprite_row_21:
    sprite_row_end

practice_sprite_row_22:
    sprite_row_end

practice_sprite_row_23:
    row_sprite $09, OAM_PAL_0, $68
    row_sprite $09, OAM_PAL_0, $98
    sprite_row_end

practice_sprite_row_24:
    row_sprite $12, OAM_PAL_0, $68
    row_sprite $12, OAM_PAL_0, $98
    sprite_row_end

practice_sprite_row_25:
    row_sprite $01, OAM_PAL_0, $68
    row_sprite $01, OAM_PAL_0, $98
    sprite_row_end

practice_sprite_row_26:
    row_sprite $13, OAM_PAL_0, $68
    row_sprite $13, OAM_PAL_0, $98
    sprite_row_end

practice_sprite_row_27:
    row_sprite $03, OAM_PAL_0, $68
    row_sprite $03, OAM_PAL_0, $98
    sprite_row_end

practice_sprite_row_28:
    sprite_row_end

practice_sprite_row_29:
    sprite_row_end

practice_sprite_row_30:
    sprite_row_end

practice_sprite_row_31:
    sprite_row_end

practice_sprite_row_32:
    sprite_row_end

practice_sprite_row_33:
    sprite_row_end

practice_sprite_row_34:
    sprite_row_end

practice_sprite_row_35:
    sprite_row_end

practice_sprite_row_36:
    sprite_row_end

practice_sprite_row_37:
    row_sprite $01, OAM_PAL_0, $28
    row_sprite $02, OAM_PAL_0, $D0
    sprite_row_end

practice_sprite_row_38:
    sprite_row_end

practice_sprite_row_39:
    sprite_row_end

practice_sprite_row_40:
    sprite_row_end

practice_sprite_row_41:
    sprite_row_end

practice_sprite_row_42:
    sprite_row_end

practice_sprite_row_43:
    row_sprite $10, OAM_PAL_0, $B0
    sprite_row_end

practice_sprite_row_44:
    sprite_row_end

practice_sprite_row_45:
    sprite_row_end

practice_sprite_row_46:
    sprite_row_end

practice_sprite_row_47:
    sprite_row_end

practice_sprite_row_48:
    sprite_row_end

practice_sprite_row_49:
    sprite_row_end

practice_sprite_row_50:
    row_sprite $01, OAM_PAL_0, $E0
    sprite_row_end

practice_sprite_row_51:
    sprite_row_end

practice_sprite_row_52:
    row_sprite $01, OAM_PAL_0, $40
    sprite_row_end

practice_sprite_row_53:
    sprite_row_end

practice_sprite_row_54:
    sprite_row_end

practice_sprite_row_55:
    sprite_row_end

practice_sprite_row_56:
    row_sprite $03, OAM_PAL_0, $B8
    row_sprite $05, OAM_PAL_0, $C8
    sprite_row_end

practice_sprite_row_57:
    sprite_row_end

practice_sprite_row_58:
    sprite_row_end

practice_sprite_row_59:
    sprite_row_end

practice_sprite_row_60:
    row_sprite $06, OAM_PAL_0, $B8
    sprite_row_end

practice_sprite_row_61:
    row_sprite $04, OAM_PAL_0, $30
    row_sprite $07, OAM_PAL_0, $C0
    sprite_row_end

practice_sprite_row_62:
    sprite_row_end

practice_sprite_row_63:
    sprite_row_end

practice_sprite_row_64:
    sprite_row_end

practice_sprite_row_65:
    row_sprite $0A, OAM_PAL_0, $E0
    row_sprite $0B, OAM_PAL_0, $E8
    sprite_row_end

practice_sprite_row_66:
    row_sprite $0C, OAM_PAL_0, $D8
    sprite_row_end

practice_sprite_row_67:
    row_sprite $05, OAM_PAL_0, $D8
    sprite_row_end

practice_sprite_row_68:
    row_sprite $0F, OAM_PAL_0, $E8
    sprite_row_end

practice_sprite_row_69:
    row_sprite $0D, OAM_PAL_0, $F0
    row_sprite $02, OAM_PAL_0, $F8
    sprite_row_end

practice_sprite_row_70:
    sprite_row_end

practice_sprite_row_71:
    sprite_row_end

practice_sprite_row_72:
    sprite_row_end

practice_sprite_row_73:
    sprite_row_end

practice_sprite_row_74:
    sprite_row_end

practice_sprite_row_75:
    row_sprite $09, OAM_PAL_0, $68
    sprite_row_end

practice_sprite_row_76:
    sprite_row_end

practice_sprite_row_77:
    sprite_row_end

practice_sprite_row_78:
    sprite_row_end

practice_sprite_row_79:
    sprite_row_end

practice_sprite_row_80:
    sprite_row_end

practice_sprite_row_81:
    sprite_row_end

practice_sprite_row_82:
    sprite_row_end

practice_sprite_row_83:
    sprite_row_end

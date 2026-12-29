; Bank 2: NT, attribute and row-sprite sources and pointers.
; NT pointers use parallel low/high arrays. Attribute words select
; eight-byte windows; sprite rows contain (tile, attributes, X)*, 0.

ultimate_nt_rows_lo:  .byte <aerial_nt_row_00, <aerial_nt_row_00, <aerial_nt_row_00, <aerial_nt_row_00
    .byte <ultimate_nt_row_04, <ultimate_nt_row_05, <ultimate_nt_row_06, <ultimate_nt_row_07
    .byte <ultimate_nt_row_08, <ultimate_nt_row_09, <ultimate_nt_row_10, <ultimate_nt_row_11
    .byte <ultimate_nt_row_12, <ultimate_nt_row_13, <ultimate_nt_row_14, <ultimate_nt_row_15
    .byte <ultimate_nt_row_16, <ultimate_nt_row_17, <ultimate_nt_row_18, <ultimate_nt_row_19
    .byte <ultimate_nt_row_20, <ultimate_nt_row_21, <ultimate_nt_row_22, <ultimate_nt_row_23
    .byte <ultimate_nt_row_24, <ultimate_nt_row_25, <ultimate_nt_row_26, <ultimate_nt_row_27
    .byte <ultimate_nt_row_28, <ultimate_nt_row_29, <ultimate_nt_row_30, <ultimate_nt_row_31
    .byte <ultimate_nt_row_32, <ultimate_nt_row_33, <ultimate_nt_row_34, <ultimate_nt_row_35
    .byte <ultimate_nt_row_36, <ultimate_nt_row_37, <ultimate_nt_row_38, <ultimate_nt_row_39
    .byte <ultimate_nt_row_40, <ultimate_nt_row_41, <ultimate_nt_row_42, <ultimate_nt_row_43
    .byte <ultimate_nt_row_44, <ultimate_nt_row_45, <ultimate_nt_row_46, <ultimate_nt_row_47
    .byte <ultimate_nt_row_48, <ultimate_nt_row_49, <ultimate_nt_row_50, <ultimate_nt_row_51
    .byte <ultimate_nt_row_52, <ultimate_nt_row_53, <ultimate_nt_row_54, <ultimate_nt_row_55
    .byte <ultimate_nt_row_56, <ultimate_nt_row_57, <ultimate_nt_row_58, <ultimate_nt_row_59
    .byte <ultimate_nt_row_60, <ultimate_nt_row_61, <ultimate_nt_row_62, <ultimate_nt_row_63
    .byte <ultimate_nt_row_64, <ultimate_nt_row_65, <ultimate_nt_row_66, <ultimate_nt_row_67
    .byte <ultimate_nt_row_68, <ultimate_nt_row_69, <ultimate_nt_row_70, <ultimate_nt_row_71
    .byte <ultimate_nt_row_72, <ultimate_nt_row_73, <ultimate_nt_row_74, <ultimate_nt_row_75
    .byte <ultimate_nt_row_76, <ultimate_nt_row_77, <ultimate_nt_row_78, <ultimate_nt_row_79
    .byte <ultimate_nt_row_80, <ultimate_nt_row_81, <ultimate_nt_row_82, <ultimate_nt_row_83
    .byte <ultimate_nt_row_84, <ultimate_nt_row_85, <ultimate_nt_row_86, <ultimate_nt_row_87
    .byte <ultimate_nt_row_88, <ultimate_nt_row_89, <ultimate_nt_row_90, <ultimate_nt_row_91
    .byte <ultimate_nt_row_92, <ultimate_nt_row_93, <ultimate_nt_row_94, <ultimate_nt_row_95
    .byte <ultimate_nt_row_96, <ultimate_nt_row_97, <ultimate_nt_row_98, <ultimate_nt_row_99
    .byte <ultimate_nt_row_99, <ultimate_nt_row_99, <ultimate_nt_row_99, <ultimate_nt_row_99
    .byte <ultimate_nt_row_99, <ultimate_nt_row_99, <ultimate_nt_row_99, <ultimate_nt_row_99

ultimate_nt_rows_hi:  .byte >aerial_nt_row_00, >aerial_nt_row_00, >aerial_nt_row_00, >aerial_nt_row_00
    .byte >ultimate_nt_row_04, >ultimate_nt_row_05, >ultimate_nt_row_06, >ultimate_nt_row_07
    .byte >ultimate_nt_row_08, >ultimate_nt_row_09, >ultimate_nt_row_10, >ultimate_nt_row_11
    .byte >ultimate_nt_row_12, >ultimate_nt_row_13, >ultimate_nt_row_14, >ultimate_nt_row_15
    .byte >ultimate_nt_row_16, >ultimate_nt_row_17, >ultimate_nt_row_18, >ultimate_nt_row_19
    .byte >ultimate_nt_row_20, >ultimate_nt_row_21, >ultimate_nt_row_22, >ultimate_nt_row_23
    .byte >ultimate_nt_row_24, >ultimate_nt_row_25, >ultimate_nt_row_26, >ultimate_nt_row_27
    .byte >ultimate_nt_row_28, >ultimate_nt_row_29, >ultimate_nt_row_30, >ultimate_nt_row_31
    .byte >ultimate_nt_row_32, >ultimate_nt_row_33, >ultimate_nt_row_34, >ultimate_nt_row_35
    .byte >ultimate_nt_row_36, >ultimate_nt_row_37, >ultimate_nt_row_38, >ultimate_nt_row_39
    .byte >ultimate_nt_row_40, >ultimate_nt_row_41, >ultimate_nt_row_42, >ultimate_nt_row_43
    .byte >ultimate_nt_row_44, >ultimate_nt_row_45, >ultimate_nt_row_46, >ultimate_nt_row_47
    .byte >ultimate_nt_row_48, >ultimate_nt_row_49, >ultimate_nt_row_50, >ultimate_nt_row_51
    .byte >ultimate_nt_row_52, >ultimate_nt_row_53, >ultimate_nt_row_54, >ultimate_nt_row_55
    .byte >ultimate_nt_row_56, >ultimate_nt_row_57, >ultimate_nt_row_58, >ultimate_nt_row_59
    .byte >ultimate_nt_row_60, >ultimate_nt_row_61, >ultimate_nt_row_62, >ultimate_nt_row_63
    .byte >ultimate_nt_row_64, >ultimate_nt_row_65, >ultimate_nt_row_66, >ultimate_nt_row_67
    .byte >ultimate_nt_row_68, >ultimate_nt_row_69, >ultimate_nt_row_70, >ultimate_nt_row_71
    .byte >ultimate_nt_row_72, >ultimate_nt_row_73, >ultimate_nt_row_74, >ultimate_nt_row_75
    .byte >ultimate_nt_row_76, >ultimate_nt_row_77, >ultimate_nt_row_78, >ultimate_nt_row_79
    .byte >ultimate_nt_row_80, >ultimate_nt_row_81, >ultimate_nt_row_82, >ultimate_nt_row_83
    .byte >ultimate_nt_row_84, >ultimate_nt_row_85, >ultimate_nt_row_86, >ultimate_nt_row_87
    .byte >ultimate_nt_row_88, >ultimate_nt_row_89, >ultimate_nt_row_90, >ultimate_nt_row_91
    .byte >ultimate_nt_row_92, >ultimate_nt_row_93, >ultimate_nt_row_94, >ultimate_nt_row_95
    .byte >ultimate_nt_row_96, >ultimate_nt_row_97, >ultimate_nt_row_98, >ultimate_nt_row_99
    .byte >ultimate_nt_row_99, >ultimate_nt_row_99, >ultimate_nt_row_99, >ultimate_nt_row_99
    .byte >ultimate_nt_row_99, >ultimate_nt_row_99, >ultimate_nt_row_99, >ultimate_nt_row_99

ultimate_nt_row_04:
    row_begin
    row_blank 15
    row_blank 3
    row_lit $A6, $A7, $A8, $A9
    row_blank 10
    row_end

ultimate_nt_row_05:
    row_begin
    row_blank 8
    row_blank 8
    row_lit $A6, $A7
    row_alt_aa 4
    row_lit $A8, $A9
    row_blank 8
    row_end

ultimate_nt_row_06:
    row_begin
    row_blank 10
    row_lit $A6, $A7, $A8, $A9, $00, $00, $AC, $AB
    row_alt_aa 4
    row_lit $AD, $AE
    row_blank 8
    row_end

ultimate_nt_row_07:
    row_begin
    row_blank 8
    row_lit $A6, $A7
    row_alt_aa 4
    row_lit $A8, $A7, $AA, $AB, $AD, $B0, $AD, $AE, $B2, $B3, $A6, $A7, $A8, $A9
    row_blank 4
    row_end

ultimate_nt_row_08:
    row_begin
    row_blank 6
    row_lit $A6, $A7
    row_alt_aa 9
    row_lit $B1, $B2, $B5, $B2, $B3, $A6, $A7
    row_alt_aa 4
    row_lit $A8, $A9, $00, $00
    row_end

ultimate_nt_row_09:
    row_begin
    row_blank 4
    row_lit $A6, $A7
    row_alt_aa 12
    row_lit $A8, $A9, $43, $43, $AC, $AB
    row_alt_aa 4
    row_lit $AD, $AE, $00, $00
    row_end

ultimate_nt_row_10:
    row_begin
    row_lit $00, $00, $A6, $A7
    row_alt_aa 6
    row_lit $B6, $B7, $B8, $B9
    row_alt_aa 6
    row_lit $A8, $A7, $AA, $AB, $AD, $B0, $AD, $AE, $B2, $B3, $00, $00
    row_end

ultimate_nt_row_11:
    row_begin
    row_lit $A6, $A7
    row_alt_aa 6
    row_lit $8B, $8C, $BB, $16, $17, $BC, $89, $8A
    row_alt_aa 7
    row_lit $B1, $B2, $B5, $B2, $B3, $43, $45, $00, $00
    row_end

ultimate_nt_row_12:
    row_begin
    row_lit $AF, $B0
    row_alt_aa 4
    row_alt16 3
    row_lit $87, $BA, $BD, $17, $16, $17, $BC, $88, $AB
    row_alt_aa 6
    row_lit $A8, $A9
    row_blank 6
    row_end

ultimate_nt_row_13:
    row_begin
    row_lit $B4, $B5, $AF, $B0, $AA, $AB, $16, $17, $BE, $BF, $C0, $C2, $C3, $9B, $9C, $16
    row_lit $17, $16, $AA, $AB
    row_alt_aa 4
    row_lit $AD, $AE
    row_blank 6
    row_end

ultimate_nt_row_14:
    row_begin
    row_lit $00, $43, $B4, $B5, $AF, $B0, $AA, $AB, $A8, $A9, $C4, $C5, $C6, $C8, $20, $9B
    row_lit $9C, $16, $17, $9D, $AA, $AB, $AD, $AE, $B2, $B3, $45
    row_blank 5
    row_end

ultimate_nt_row_15:
    row_begin
    row_blank 3
    row_lit $00, $B4, $B5, $AF, $B0, $AA, $AB, $16, $C9, $AA, $AB, $C7, $C8, $20, $9B, $9E
    row_lit $D7, $AD, $AE, $B2, $B3, $43
    row_blank 7
    row_end

ultimate_nt_row_16:
    row_begin
    row_blank 6
    row_lit $B4, $B5, $AF, $B0
    row_alt_aa 6
    row_lit $C7, $C8, $D7, $D7, $B2, $B3, $04, $CA, $CB, $CC
    row_blank 4
    row_lit $43, $00
    row_end

ultimate_nt_row_17:
    row_begin
    row_lit $00, $00, $43
    row_blank 5
    row_lit $B4, $B5, $AF, $B0
    row_alt_aa 4
    row_lit $AD, $AE, $B2, $B3, $04, $CA, $9D, $CD, $CE, $9C, $CB, $CC
    row_blank 4
    row_end

ultimate_nt_row_18:
    row_begin
    row_blank 4
    row_lit $43
    row_blank 5
    row_lit $B4, $B5, $AF, $B0, $AD, $AE, $B2, $B3, $04, $CA, $9D, $CD, $85, $9D, $3B, $83
    row_lit $CE, $9C, $CB, $CC, $00, $00
    row_end

ultimate_nt_row_19:
    row_begin
    row_blank 12
    row_lit $B4, $B5, $B2, $B3, $00, $00, $9B, $9C, $CF, $D0, $E8, $3D, $3E, $E7, $D1, $D2
    row_lit $9D, $9E, $00, $00
    row_end

ultimate_nt_row_20:
    row_begin
    row_blank 14
    row_lit $04, $CA, $CB, $CC, $B4, $B5, $9B, $9C, $D3, $3F, $40, $D4, $9D, $9E, $B2, $B3
    row_lit $00, $00
    row_end

ultimate_nt_row_21:
    row_begin
    row_lit $00, $00, $43
    row_blank 5
    row_lit $43
    row_blank 3
    row_lit $04, $CA, $2C, $2D, $2E, $2F, $CB, $CC, $B4, $B5, $9B, $9C, $9D, $9E, $B2, $B3
    row_lit $00, $45, $00, $00
    row_end

ultimate_nt_row_22:
    row_begin
    row_blank 7
    row_lit $43, $00, $00, $04, $CA, $16, $17, $32, $33, $34, $35, $36, $17, $CB, $CC, $B4
    row_lit $B5, $B2, $B3, $00, $43
    row_blank 4
    row_end

ultimate_nt_row_23:
    row_begin
    row_blank 10
    row_lit $9B, $9C, $16, $17, $37, $38, $39, $85, $16, $17, $9D, $9E, $00, $43
    row_blank 8
    row_end

ultimate_nt_row_24:
    row_begin
    row_blank 10
    row_lit $D5, $A5
    row_alt16 6
    row_lit $9D, $9E, $B2, $B3, $04, $CA, $CB, $CC, $43
    row_blank 5
    row_end

ultimate_nt_row_25:
    row_begin
    row_blank 4
    row_lit $43
    row_blank 3
    row_lit $04, $CA, $16, $17, $9D, $9E, $9B, $9C, $9D, $9E, $B2, $B3, $04, $CA, $2C, $2D
    row_lit $2E, $2F, $CB, $CC
    row_blank 3
    row_lit $43
    row_end

ultimate_nt_row_26:
    row_begin
    row_blank 8
    row_lit $9B, $9C, $16, $17, $D6, $D8, $B4, $B5, $B2, $B3, $04, $CA, $16, $17, $32, $33
    row_lit $34, $35, $36, $17, $CB, $CC, $00, $00
    row_end

ultimate_nt_row_27:
    row_begin
    row_blank 8
    row_lit $D5, $A5, $16, $17, $9D, $9E, $00, $43, $00, $43, $9B, $9C, $16, $17, $37, $38
    row_lit $39, $85, $16, $17, $9D, $9E, $00, $00
    row_end

ultimate_nt_row_28:
    row_begin
    row_blank 6
    row_lit $D9, $DA, $DB, $DC, $9D, $9E, $B2, $B3, $04, $CA, $CB, $CC, $D5, $A5
    row_alt16 6
    row_lit $9D, $9E, $B2, $B3, $00, $00
    row_end

ultimate_nt_row_29:
    row_begin
    row_blank 4
    row_lit $D9, $DA, $DD, $DE, $DF, $E0, $B2, $B3, $04, $CA
    row_alt16 6
    row_lit $9D, $9E, $9B, $9C, $9D, $9E, $B2, $B3, $00, $45, $00, $00
    row_end

ultimate_nt_row_30:
    row_begin
    row_lit $43, $00, $E1, $E2, $F4, $F5, $DF, $E0, $B2, $B3, $04, $CA, $16, $17, $9D, $9E
    row_lit $9B, $9C, $9D, $9E, $B2, $B3, $B4, $B5, $B2, $B3, $00, $43, $45, $00, $00, $43
    row_end

ultimate_nt_row_31:
    row_begin
    row_lit $E1, $E2, $F2, $F3, $E5, $E6, $B2, $B3, $43, $00, $9B, $9C, $16, $17, $D6, $D8
    row_lit $B4, $B5, $B2, $B3, $43, $45
    row_blank 3
    row_lit $45
    row_blank 6
    row_end

ultimate_nt_row_32:
    row_begin
    row_lit $F0, $F1, $F2, $F3, $E3, $E4, $43, $45, $00, $00, $B4, $B5, $9B, $9C, $DD, $DE
    row_lit $DB, $DC, $00, $45, $00, $00, $1C, $1F, $21, $22
    row_blank 6
    row_end

ultimate_nt_row_33:
    row_begin
    row_lit $E1, $E2
    row_alt_f2 4
    row_lit $F4, $F5
    row_blank 4
    row_lit $B4, $B5, $23, $41, $DD, $DE, $DB, $DC, $43, $00, $46, $47, $48, $49, $21, $22
    row_lit $43
    row_blank 3
    row_end

ultimate_nt_row_34:
    row_begin
    row_alt_f2 8
    row_lit $F4, $F5, $00, $00, $43, $00, $B4, $B5, $23, $41, $1C, $1F, $21, $22, $4A, $4B
    row_lit $48, $49, $48, $49, $21, $22, $43, $00
    row_end

ultimate_nt_row_35:
    row_begin
    row_lit $F0, $F1
    row_alt_f2 8
    row_lit $F4, $F5
    row_blank 3
    row_lit $43, $B4, $B5, $46, $47
    row_alt_49 10
    row_lit $55, $00
    row_end

ultimate_nt_row_36:
    row_begin
    row_lit $20, $20, $F0, $F1, $E5, $E6, $F0, $F1
    row_alt_f2 4
    row_lit $F4, $F5
    row_blank 4
    row_lit $20, $20, $46, $47
    row_alt_49 7
    row_lit $62, $D7, $00
    row_end

ultimate_nt_row_37:
    row_begin
    row_lit $E3, $E4, $20, $20, $D7, $D7, $E1, $E2
    row_alt_f2 6
    row_lit $E5
    row_blank 3
    row_fill20 4
    row_lit $46, $47, $48, $49, $59, $47, $48, $49, $5F, $22
    row_end

ultimate_nt_row_38:
    row_begin
    row_lit $F2, $F3, $E3, $E4, $E1, $E2
    row_alt_f2 8
    row_lit $E3, $F5, $00, $00
    row_fill20 6
    row_lit $46, $5A, $D7, $20, $61, $49, $48, $49
    row_end

ultimate_nt_row_39:
    row_begin
    row_alt_f2 10
    row_lit $E5, $F1, $F2, $F3, $E5, $E6, $00, $00
    row_fill20 7
    row_lit $D7, $56, $4B
    row_alt_49 3
    row_lit $62
    row_end

ultimate_nt_row_40:
    row_begin
    row_alt_f2 8
    row_lit $E5, $E6, $D7, $20, $F0, $E6, $D7, $D7, $00, $00
    row_fill20 6
    row_lit $4A, $58
    row_alt_49 6
    row_end

ultimate_nt_row_41:
    row_begin
    row_alt_f2 3
    row_lit $F1, $E5, $F1, $E5, $E6
    row_fill_d7 3
    row_lit $20, $20
    row_fill_d7 3
    row_lit $00, $00
    row_fill20 4
    row_lit $4A, $4B
    row_alt_49 8
    row_end

ultimate_nt_row_42:
    row_begin
    row_lit $9B, $F6, $F7, $F8, $D7, $20
    row_fill_d7 5
    row_lit $20, $20
    row_fill_d7 3
    row_lit $00, $00
    row_fill20 4
    row_lit $46, $47
    row_alt_49 4
    row_lit $59, $42, $67, $64
    row_end

ultimate_nt_row_43:
    row_begin
    row_lit $20, $F9, $FA, $74, $FB, $20
    row_fill_d7 4
    row_lit $56, $5D, $20, $D7, $56, $58, $21, $22
    row_fill20 6
    row_lit $46, $47, $59, $5A, $68, $6F, $6A, $6B
    row_end

ultimate_nt_row_44:
    row_begin
    row_lit $20, $20, $FC, $72, $FD, $FE, $D7, $D7, $56, $58, $48, $49, $5C, $58
    row_alt_49 4
    row_lit $5C, $5D
    row_fill20 6
    row_lit $D7, $D7, $6C, $6B, $48, $49
    row_end

ultimate_nt_row_45:
    row_begin
    row_lit $20, $20, $01, $F6, $F7, $30, $56, $58
    row_alt_49 12
    row_lit $6D
    row_fill20 5
    row_lit $D7, $6E, $46, $47, $48, $49
    row_end

ultimate_nt_row_46:
    row_begin
    row_fill20 3
    row_lit $F9, $FA, $74, $02, $49
    row_alt_49 10
    row_lit $59, $5A, $D7, $20, $E1, $E4, $20, $20, $68, $6F, $20, $20, $46, $47
    row_end

ultimate_nt_row_47:
    row_begin
    row_fill20 4
    row_lit $FC, $72, $03, $49
    row_alt_49 10
    row_lit $5F, $60, $D7, $20, $F2, $F3, $E3, $E4, $70, $71
    row_fill20 4
    row_end

ultimate_nt_row_48:
    row_begin
    row_fill20 4
    row_lit $01, $84
    row_alt_49 12
    row_lit $59, $5A, $D7, $20
    row_alt_f2 4
    row_lit $F4, $F5
    row_fill20 4
    row_end

ultimate_nt_row_49:
    row_begin
    row_lit $20, $20, $4A, $5D, $20, $20, $46, $47
    row_alt_49 8
    row_lit $59, $5A
    row_fill_d7 3
    row_lit $20
    row_alt_f2 6
    row_lit $E3, $E4, $20, $20
    row_end

ultimate_nt_row_50:
    row_begin
    row_lit $4A, $4B, $48, $49, $5C, $5D, $20, $20, $61, $49
    row_alt_49 4
    row_lit $59, $5A
    row_fill_d7 4
    row_lit $E1, $E2
    row_alt_f2 8
    row_lit $E3, $E4
    row_end

ultimate_nt_row_51:
    row_begin
    row_alt_49 6
    row_lit $5C, $4B
    row_alt_49 4
    row_lit $59, $5A
    row_fill_d7 4
    row_lit $E1, $E2
    row_alt_f2 12
    row_end

ultimate_nt_row_52:
    row_begin
    row_alt_49 4
    row_lit $59, $47
    row_alt_49 4
    row_lit $59, $5A
    row_fill_d7 4
    row_lit $E1, $E2
    row_alt_f2 6
    row_lit $E5, $E6, $F0, $F1
    row_alt_f2 4
    row_end

ultimate_nt_row_53:
    row_begin
    row_alt_49 3
    row_lit $62, $D7, $20, $46, $47, $59, $5A
    row_fill_d7 5
    row_lit $F1
    row_alt_f2 8
    row_lit $D7, $D7, $20, $20, $F0, $F1, $F2, $F3
    row_end

ultimate_nt_row_54:
    row_begin
    row_lit $46, $47, $48, $49, $5F, $5D, $20, $20
    row_fill_d7 7
    row_lit $20, $F0, $F1
    row_alt_f2 6
    row_lit $E3, $E4
    row_fill20 4
    row_lit $F0, $F1
    row_end

ultimate_nt_row_55:
    row_begin
    row_lit $A4, $A5, $63, $64, $59, $5A, $20, $20
    row_fill_d7 7
    row_fill20 3
    row_lit $F0, $F1
    row_alt_f2 6
    row_lit $E3, $E4
    row_fill20 4
    row_end

ultimate_nt_row_56:
    row_begin
    row_lit $9B, $9C, $16, $17, $65, $66, $20, $20
    row_fill_d7 7
    row_fill20 5
    row_lit $F0, $F1
    row_alt_f2 6
    row_lit $E3, $E4, $20, $20
    row_end

ultimate_nt_row_57:
    row_begin
    row_lit $20, $20, $9B, $9C, $16, $17, $83, $78
    row_fill_d7 7
    row_fill20 7
    row_lit $F0, $F1
    row_alt_f2 6
    row_lit $E3, $E4
    row_end

ultimate_nt_row_58:
    row_begin
    row_fill20 4
    row_lit $9B, $9C, $16, $17, $65, $76, $77, $79
    row_fill_d7 3
    row_fill20 9
    row_lit $F0, $F1
    row_alt_f2 4
    row_lit $E5, $E6
    row_end

ultimate_nt_row_59:
    row_begin
    row_fill20 3
    row_lit $7A, $20, $20, $9B, $9C, $16, $7B, $7C, $7D, $79, $D7, $D7
    row_fill20 9
    row_lit $08, $A5, $F2, $F3, $E5, $E6, $D7, $D7
    row_end

ultimate_nt_row_60:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $7A, $20, $20, $9B, $05, $50, $0A, $06, $66, $D7
    row_fill20 7
    row_lit $A4, $0B, $0C, $C4, $11, $9E, $D7, $D7, $0E, $D7
    row_end

ultimate_nt_row_61:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $20, $7A, $20, $20, $51, $9C, $16, $17, $65, $78
    row_fill20 4
    row_lit $A4, $A5, $16, $0F, $10, $11, $12, $D7, $14, $D7, $00, $D7
    row_end

ultimate_nt_row_62:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $20, $D7, $20, $7A, $20, $20, $9B, $9C, $16, $17, $83, $78, $A4
    row_lit $A5, $16, $17, $9D, $13, $13, $12, $14, $D7, $20, $D7, $00, $D7
    row_end

ultimate_nt_row_63:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $20, $D7, $20, $D7, $20, $7A, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $14, $D7, $20, $D7, $20, $D7, $00, $D7
    row_end

ultimate_nt_row_64:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $20, $7A, $A4, $A5
    row_alt16 4
    row_lit $65, $66, $14, $D7, $20, $D7, $20, $D7, $20, $D7, $00, $D7
    row_end

ultimate_nt_row_65:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $A4, $85, $16, $17, $8B, $8C, $2D
    row_lit $2E, $16, $17, $83, $66, $20, $D7, $20, $D7, $20, $D7, $00, $D7
    row_end

ultimate_nt_row_66:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $20, $D7, $20, $D7, $A4, $85, $16, $17, $8B, $8C
    row_alt_dd 4
    row_lit $2D, $2E, $16, $17, $83, $66, $20, $D7, $20, $D7, $00, $D7
    row_end

ultimate_nt_row_67:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $20, $D7, $A4, $85, $16, $17, $8B, $8C, $2F, $33, $EB, $DE, $DD
    row_lit $DE, $2F, $33, $A6, $2E, $16, $17, $83, $66, $20, $D7, $00, $D7
    row_end

ultimate_nt_row_68:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $D7, $A4, $85, $16, $17, $8B, $8C
    row_alt_dd 3
    row_lit $EC, $ED, $DE
    row_alt_dd 3
    row_lit $EC, $ED, $DE, $2D, $2E, $16, $17, $83, $66, $00, $D7
    row_end

ultimate_nt_row_69:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $1A, $16, $17, $8B, $8C, $2F, $32
    row_alt_dd 3
    row_lit $EE, $EF, $DE
    row_alt_dd 3
    row_lit $EE, $EF, $DE, $2F, $32, $2D, $2E, $16, $17, $18, $D7
    row_end

ultimate_nt_row_70:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $20, $9B, $2C
    row_alt_dd 14
    row_alt_dd 6
    row_lit $9D, $9E, $D7, $D7
    row_end

ultimate_nt_row_71:
    row_begin
    row_fill20 3
    row_lit $D7, $20, $7A, $20, $20, $23, $41
    row_alt_dd 3
    row_lit $EA, $EB, $DE
    row_alt_dd 5
    row_lit $EA, $EB, $DE, $DD, $DE, $DF, $E0, $D7, $D7, $0E, $D7
    row_end

ultimate_nt_row_72:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $7A, $20, $20, $23, $41, $DD, $EC, $ED, $DE
    row_lit $2F, $32, $DD, $DE, $DD, $EC, $ED, $DE, $DF, $E0, $D7, $D7, $0E, $D7, $00, $D7
    row_end

ultimate_nt_row_73:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $20, $7A, $20, $20, $23, $4E, $EF, $DE
    row_lit $34, $85, $DD, $DE, $DD, $EE, $4F, $E0, $D7, $D7, $0E, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_74:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $20, $7A, $20, $20, $E7, $85
    row_lit $16, $17, $16, $17, $16, $E8, $D7, $D7, $0E, $D7, $00, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_75:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $A4, $A5, $16, $17
    row_lit $16, $17, $16, $17, $16, $17, $65, $66, $00, $D7, $00, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_76:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $9B, $9C, $16, $17
    row_lit $16, $17, $16, $17, $16, $17, $9D, $9E, $00, $D7, $00, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_77:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $20, $20, $E7, $17
    row_lit $16, $17, $16, $17, $9D, $9E, $D7, $D7, $00, $D7, $00, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_78:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $A4, $A5, $16, $17
    row_lit $16, $17, $9D, $9E, $D7, $D7, $D7, $D7, $00, $D7, $00, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_79:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $20, $D7, $A4, $85, $16, $17, $16, $17
    row_lit $9D, $9E, $D7, $D7, $D7, $D7, $D7, $A2, $CC, $D7, $00, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_80:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $D7, $A4, $85, $16, $17, $16, $17, $9D, $9E
    row_lit $95, $96, $D7, $D7, $D7, $A2, $85, $16, $17, $65, $CC, $D7, $00, $D7, $00, $D7
    row_end

ultimate_nt_row_81:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $1A, $16, $17, $16, $17, $9D, $9E, $5E, $97
    row_lit $93, $C6, $5F, $31, $85, $16, $17, $16, $17, $16, $17, $65, $CC, $D7, $00, $D7
    row_end

ultimate_nt_row_82:
    row_begin
    row_lit $20, $20, $20, $D7, $20, $D7, $20, $75, $9B, $9C, $9D, $9E, $5E, $86, $91, $92
    row_lit $48, $49, $89, $8A, $D3, $D0, $17, $16, $17, $16, $17, $16, $17, $65, $CC, $D7
    row_end

ultimate_nt_row_83:
    row_begin
    row_lit $20, $20, $A4, $66, $20, $D7, $20, $D7, $3A, $7E, $5E, $86, $D1, $D4, $63, $64
    row_lit $59, $5A, $9B, $9C, $16, $17, $94, $AC, $17, $16, $17, $16, $17, $16, $17, $65
    row_end

ultimate_nt_row_84:
    row_begin
    row_lit $A4, $A5, $16, $17, $83, $66, $20, $A2, $A5, $16, $D1, $D4, $16, $17, $16, $17
    row_lit $65, $B1, $81, $7E, $9B, $84, $48, $49, $AB, $AC, $17, $16, $17, $16, $17, $16
    row_end

ultimate_nt_row_85:
    row_begin
    row_lit $16, $17, $16, $17, $9D, $9E, $A5, $16, $17, $16, $9B, $9C, $16, $17, $16, $17
    row_lit $16, $17, $D3, $D0, $81, $7E, $46, $47, $59, $5A, $17, $16, $17, $16, $17, $16
    row_end

ultimate_nt_row_86:
    row_begin
    row_lit $16, $17, $16, $E8, $5E, $86, $17, $16, $17, $16, $20, $20, $9B, $9C, $16, $17
    row_lit $16, $17, $16, $17, $D3, $D0, $81, $7E, $5E, $86, $17, $16, $91, $AC, $17, $16
    row_end

ultimate_nt_row_87:
    row_begin
    row_lit $16, $17, $16, $17, $7F, $16, $17, $16, $17, $16, $20, $20, $20, $20, $9B, $9C
    row_lit $16, $17, $16, $17, $16, $17, $D3, $D0, $17, $16, $17, $AD, $48, $49, $AB, $AC
    row_end

ultimate_nt_row_88:
    row_begin
    row_lit $16, $17, $9D, $9E, $D7, $16, $17, $16, $17, $16, $78, $20, $20, $20, $20, $20
    row_lit $9B, $9C, $16, $17, $16, $17, $9D, $9E, $17, $16, $17, $7E, $46, $47, $48, $49
    row_end

ultimate_nt_row_89:
    row_begin
    row_lit $16, $17, $65, $66, $D7, $16, $D1, $D0, $17, $16, $17, $83, $78, $20, $20, $20
    row_lit $20, $20, $9B, $9C, $9D, $9E, $D7, $D7, $17, $16, $17, $16, $AE, $A5, $63, $64
    row_end

ultimate_nt_row_90:
    row_begin
    row_lit $9B, $9C, $16, $17, $65, $D4, $16, $17, $7F, $16, $17, $16, $D1, $44, $78, $20
    row_lit $20, $20, $20, $20, $D7, $D7, $D7, $D7, $17, $16, $D1, $D4, $16, $17, $16, $17
    row_end

ultimate_nt_row_91:
    row_begin
    row_lit $73, $75, $9B, $9C, $16, $17, $9D, $9E, $5E, $16, $D1, $D4, $16, $17, $4C, $83
    row_lit $78, $20, $20, $20, $D7, $D7, $D7, $A2, $17, $16, $9B, $9C, $16, $17, $16, $17
    row_end

ultimate_nt_row_92:
    row_begin
    row_lit $D7, $A2, $81, $7E, $9B, $9E, $5E, $86, $D1, $D4, $16, $17, $9D, $9E, $5E, $16
    row_lit $17, $83, $78, $20, $D7, $A2, $85, $16, $17, $16, $20, $25, $16, $17, $16, $17
    row_end

ultimate_nt_row_93:
    row_begin
    row_lit $85, $16, $17, $16, $81, $86, $17, $80, $16, $17, $16, $E8, $5E, $86, $17, $16
    row_lit $17, $16, $17, $83, $85, $16, $17, $16, $17, $16, $20, $C7, $9B, $9C, $9D, $9E
    row_end

ultimate_nt_row_94:
    row_begin
    row_lit $17, $16, $17, $16, $17, $16, $17, $7E, $9B, $9C, $16, $17, $D3, $D0, $17, $16
    row_lit $17, $16, $17, $16, $24, $1B, $1D, $1E, $C9, $C8, $78, $20, $73, $7E, $5E, $96
    row_end

ultimate_nt_row_95:
    row_begin
    row_lit $17, $16, $17, $16, $17, $16, $17, $16, $81, $7E, $E7, $17, $16, $17, $7F, $16
    row_lit $17, $16, $17, $26, $BF, $27, $C4, $28, $29, $29, $A8, $83, $85, $16, $17, $83
    row_end

ultimate_nt_row_96:
    row_begin
    row_lit $17, $16, $17, $16, $17, $16, $17, $16, $17, $80, $16, $17, $9D, $9E, $5E, $16
    row_lit $17, $16, $24, $BF, $27, $C4, $C5, $82, $A9, $AA, $A9, $16, $17, $16, $17, $16
    row_end

ultimate_nt_row_97:
    row_begin
    row_lit $17, $16, $17, $16, $17, $16, $17, $16, $17, $7E, $9B, $9E, $5E, $86, $17, $16
    row_lit $D1, $D4, $16, $27, $C4, $C5, $90, $8D, $17, $16, $17, $16, $17, $16, $17, $16
    row_end

ultimate_nt_row_98:
    row_begin
    row_lit $17
    row_alt16 9
    row_lit $81, $86, $17, $16, $D1, $D4
    row_alt16 5
    row_lit $8E, $8F
    row_alt16 9
    row_end

ultimate_nt_row_99:
    row_begin
    row_lit $17
    row_alt16 13
    row_lit $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $17
    row_alt16 9
    row_end

ultimate_attr_rows:  .word ultimate_attr_row_00, ultimate_attr_row_01, ultimate_attr_row_02, ultimate_attr_row_03
    .word ultimate_attr_row_04, ultimate_attr_row_05, ultimate_attr_row_06, ultimate_attr_row_07
    .word ultimate_attr_row_08, ultimate_attr_row_09, ultimate_attr_row_10, ultimate_attr_row_11
    .word ultimate_attr_row_12, ultimate_attr_row_13, ultimate_attr_row_14, ultimate_attr_row_15
    .word ultimate_attr_row_16, ultimate_attr_row_17, ultimate_attr_row_18, ultimate_attr_row_19
    .word ultimate_attr_row_19, ultimate_attr_row_19, ultimate_attr_row_19, ultimate_attr_row_19
    .word ultimate_attr_row_19, ultimate_attr_row_19, ultimate_attr_row_19

ultimate_attr_row_00:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_01:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1

ultimate_attr_row_02:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 0
    attr_quad 1, 1, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1

ultimate_attr_row_03:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 1
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 1, 0
    attr_quad 0, 1, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1

ultimate_attr_row_04:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_05:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_06:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_07:
    attr_quad 0, 0, 3, 3
    attr_quad 2, 2, 3, 2
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_08:
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 0, 2, 0, 0
    attr_quad 2, 2, 2, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_09:
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_10:
    attr_quad 3, 3, 0, 0
    attr_quad 3, 3, 0, 3
    attr_quad 3, 3, 3, 0
    attr_quad 3, 3, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_11:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 3, 0, 3
    attr_quad 0, 0, 3, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_12:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

ultimate_attr_row_13:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

ultimate_attr_row_14:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

ultimate_attr_row_15:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_16:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 1
    attr_quad 1, 1, 2, 2
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_17:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 1
    attr_quad 1, 1, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 1, 1, 2, 2
    attr_quad 0, 0, 0, 0

ultimate_attr_row_18:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 0
    attr_quad 2, 2, 0, 1
    attr_quad 1, 2, 0, 0
    attr_quad 2, 2, 0, 0
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_attr_row_19:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

ultimate_sprite_rows_lo:  .byte <ultimate_sprite_row_00, <ultimate_sprite_row_01, <ultimate_sprite_row_02, <ultimate_sprite_row_03
    .byte <ultimate_sprite_row_04, <ultimate_sprite_row_05, <ultimate_sprite_row_06, <ultimate_sprite_row_07
    .byte <ultimate_sprite_row_08, <ultimate_sprite_row_09, <ultimate_sprite_row_10, <ultimate_sprite_row_11
    .byte <ultimate_sprite_row_12, <ultimate_sprite_row_13, <ultimate_sprite_row_14, <ultimate_sprite_row_15
    .byte <ultimate_sprite_row_16, <ultimate_sprite_row_17, <ultimate_sprite_row_18, <ultimate_sprite_row_19
    .byte <ultimate_sprite_row_20, <ultimate_sprite_row_21, <ultimate_sprite_row_22, <ultimate_sprite_row_23
    .byte <ultimate_sprite_row_24, <ultimate_sprite_row_25, <ultimate_sprite_row_26, <ultimate_sprite_row_27
    .byte <ultimate_sprite_row_28, <ultimate_sprite_row_29, <ultimate_sprite_row_30, <ultimate_sprite_row_31
    .byte <ultimate_sprite_row_32, <ultimate_sprite_row_33, <ultimate_sprite_row_34, <ultimate_sprite_row_35
    .byte <ultimate_sprite_row_36, <ultimate_sprite_row_37, <ultimate_sprite_row_38, <ultimate_sprite_row_39
    .byte <ultimate_sprite_row_40, <ultimate_sprite_row_41, <ultimate_sprite_row_42, <ultimate_sprite_row_43
    .byte <ultimate_sprite_row_44, <ultimate_sprite_row_45, <ultimate_sprite_row_46, <ultimate_sprite_row_47
    .byte <ultimate_sprite_row_48, <ultimate_sprite_row_49, <ultimate_sprite_row_50, <ultimate_sprite_row_51
    .byte <ultimate_sprite_row_52, <ultimate_sprite_row_53, <ultimate_sprite_row_54, <ultimate_sprite_row_55
    .byte <ultimate_sprite_row_56, <ultimate_sprite_row_57, <ultimate_sprite_row_58, <ultimate_sprite_row_59
    .byte <ultimate_sprite_row_60, <ultimate_sprite_row_61, <ultimate_sprite_row_62, <ultimate_sprite_row_63
    .byte <ultimate_sprite_row_64, <ultimate_sprite_row_65, <ultimate_sprite_row_66, <ultimate_sprite_row_67
    .byte <ultimate_sprite_row_68, <ultimate_sprite_row_69, <ultimate_sprite_row_70, <ultimate_sprite_row_71
    .byte <ultimate_sprite_row_72, <ultimate_sprite_row_73, <ultimate_sprite_row_74, <ultimate_sprite_row_75
    .byte <ultimate_sprite_row_76, <ultimate_sprite_row_77, <ultimate_sprite_row_78, <ultimate_sprite_row_79
    .byte <ultimate_sprite_row_80, <ultimate_sprite_row_81, <ultimate_sprite_row_82, <ultimate_sprite_row_83
    .byte <ultimate_sprite_row_84, <ultimate_sprite_row_85, <ultimate_sprite_row_86, <ultimate_sprite_row_87
    .byte <ultimate_sprite_row_88, <ultimate_sprite_row_89, <ultimate_sprite_row_90, <ultimate_sprite_row_91
    .byte <ultimate_sprite_row_92, <ultimate_sprite_row_93, <ultimate_sprite_row_94, <ultimate_sprite_row_95
    .byte <ultimate_sprite_row_96, <ultimate_sprite_row_97, <ultimate_sprite_row_98, <ultimate_sprite_row_99
    .byte <ultimate_sprite_row_100, <ultimate_sprite_row_101, <ultimate_sprite_row_102, <ultimate_sprite_row_103
    .byte <ultimate_sprite_row_104, <ultimate_sprite_row_105, <ultimate_sprite_row_106, <ultimate_sprite_row_107
    .byte <ultimate_sprite_row_108, <ultimate_sprite_row_109, <ultimate_sprite_row_110, <ultimate_sprite_row_111

ultimate_sprite_rows_hi:  .byte >ultimate_sprite_row_00, >ultimate_sprite_row_01, >ultimate_sprite_row_02, >ultimate_sprite_row_03
    .byte >ultimate_sprite_row_04, >ultimate_sprite_row_05, >ultimate_sprite_row_06, >ultimate_sprite_row_07
    .byte >ultimate_sprite_row_08, >ultimate_sprite_row_09, >ultimate_sprite_row_10, >ultimate_sprite_row_11
    .byte >ultimate_sprite_row_12, >ultimate_sprite_row_13, >ultimate_sprite_row_14, >ultimate_sprite_row_15
    .byte >ultimate_sprite_row_16, >ultimate_sprite_row_17, >ultimate_sprite_row_18, >ultimate_sprite_row_19
    .byte >ultimate_sprite_row_20, >ultimate_sprite_row_21, >ultimate_sprite_row_22, >ultimate_sprite_row_23
    .byte >ultimate_sprite_row_24, >ultimate_sprite_row_25, >ultimate_sprite_row_26, >ultimate_sprite_row_27
    .byte >ultimate_sprite_row_28, >ultimate_sprite_row_29, >ultimate_sprite_row_30, >ultimate_sprite_row_31
    .byte >ultimate_sprite_row_32, >ultimate_sprite_row_33, >ultimate_sprite_row_34, >ultimate_sprite_row_35
    .byte >ultimate_sprite_row_36, >ultimate_sprite_row_37, >ultimate_sprite_row_38, >ultimate_sprite_row_39
    .byte >ultimate_sprite_row_40, >ultimate_sprite_row_41, >ultimate_sprite_row_42, >ultimate_sprite_row_43
    .byte >ultimate_sprite_row_44, >ultimate_sprite_row_45, >ultimate_sprite_row_46, >ultimate_sprite_row_47
    .byte >ultimate_sprite_row_48, >ultimate_sprite_row_49, >ultimate_sprite_row_50, >ultimate_sprite_row_51
    .byte >ultimate_sprite_row_52, >ultimate_sprite_row_53, >ultimate_sprite_row_54, >ultimate_sprite_row_55
    .byte >ultimate_sprite_row_56, >ultimate_sprite_row_57, >ultimate_sprite_row_58, >ultimate_sprite_row_59
    .byte >ultimate_sprite_row_60, >ultimate_sprite_row_61, >ultimate_sprite_row_62, >ultimate_sprite_row_63
    .byte >ultimate_sprite_row_64, >ultimate_sprite_row_65, >ultimate_sprite_row_66, >ultimate_sprite_row_67
    .byte >ultimate_sprite_row_68, >ultimate_sprite_row_69, >ultimate_sprite_row_70, >ultimate_sprite_row_71
    .byte >ultimate_sprite_row_72, >ultimate_sprite_row_73, >ultimate_sprite_row_74, >ultimate_sprite_row_75
    .byte >ultimate_sprite_row_76, >ultimate_sprite_row_77, >ultimate_sprite_row_78, >ultimate_sprite_row_79
    .byte >ultimate_sprite_row_80, >ultimate_sprite_row_81, >ultimate_sprite_row_82, >ultimate_sprite_row_83
    .byte >ultimate_sprite_row_84, >ultimate_sprite_row_85, >ultimate_sprite_row_86, >ultimate_sprite_row_87
    .byte >ultimate_sprite_row_88, >ultimate_sprite_row_89, >ultimate_sprite_row_90, >ultimate_sprite_row_91
    .byte >ultimate_sprite_row_92, >ultimate_sprite_row_93, >ultimate_sprite_row_94, >ultimate_sprite_row_95
    .byte >ultimate_sprite_row_96, >ultimate_sprite_row_97, >ultimate_sprite_row_98, >ultimate_sprite_row_99
    .byte >ultimate_sprite_row_100, >ultimate_sprite_row_101, >ultimate_sprite_row_102, >ultimate_sprite_row_103
    .byte >ultimate_sprite_row_104, >ultimate_sprite_row_105, >ultimate_sprite_row_106, >ultimate_sprite_row_107
    .byte >ultimate_sprite_row_108, >ultimate_sprite_row_109, >ultimate_sprite_row_110, >ultimate_sprite_row_111

ultimate_sprite_row_00:
    sprite_row_end

ultimate_sprite_row_01:
    sprite_row_end

ultimate_sprite_row_02:
    sprite_row_end

ultimate_sprite_row_03:
    sprite_row_end

ultimate_sprite_row_04:
    sprite_row_end

ultimate_sprite_row_05:
    sprite_row_end

ultimate_sprite_row_06:
    sprite_row_end

ultimate_sprite_row_07:
    sprite_row_end

ultimate_sprite_row_08:
    sprite_row_end

ultimate_sprite_row_09:
    sprite_row_end

ultimate_sprite_row_10:
    row_sprite $01, OAM_PAL_0, $50
    row_sprite $02, OAM_PAL_0, $58
    row_sprite $03, OAM_PAL_0, $60
    row_sprite $04, OAM_PAL_0, $68
    sprite_row_end

ultimate_sprite_row_11:
    row_sprite $08, OAM_PAL_0 | OAM_FLIP_H, $40
    row_sprite $1E, OAM_PAL_0, $48
    row_sprite $1F, OAM_PAL_0, $70
    sprite_row_end

ultimate_sprite_row_12:
    row_sprite $01, OAM_PAL_0, $30
    row_sprite $02, OAM_PAL_0, $38
    row_sprite $1A, OAM_PAL_0, $80
    row_sprite $0D, OAM_PAL_0, $88
    sprite_row_end

ultimate_sprite_row_13:
    row_sprite $05, OAM_PAL_0, $30
    row_sprite $06, OAM_PAL_0, $38
    row_sprite $03, OAM_PAL_0, $88
    row_sprite $08, OAM_PAL_0, $90
    sprite_row_end

ultimate_sprite_row_14:
    row_sprite $08, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $40
    row_sprite $09, OAM_PAL_0, $48
    row_sprite $0A, OAM_PAL_0, $60
    row_sprite $03, OAM_PAL_0, $98
    sprite_row_end

ultimate_sprite_row_15:
    row_sprite $05, OAM_PAL_0, $50
    row_sprite $07, OAM_PAL_0, $58
    row_sprite $05, OAM_PAL_0, $70
    row_sprite $06, OAM_PAL_0, $78
    sprite_row_end

ultimate_sprite_row_16:
    sprite_row_end

ultimate_sprite_row_17:
    sprite_row_end

ultimate_sprite_row_18:
    sprite_row_end

ultimate_sprite_row_19:
    sprite_row_end

ultimate_sprite_row_20:
    sprite_row_end

ultimate_sprite_row_21:
    sprite_row_end

ultimate_sprite_row_22:
    sprite_row_end

ultimate_sprite_row_23:
    sprite_row_end

ultimate_sprite_row_24:
    sprite_row_end

ultimate_sprite_row_25:
    sprite_row_end

ultimate_sprite_row_26:
    sprite_row_end

ultimate_sprite_row_27:
    sprite_row_end

ultimate_sprite_row_28:
    row_sprite $08, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $40
    row_sprite $0C, OAM_PAL_0, $48
    sprite_row_end

ultimate_sprite_row_29:
    sprite_row_end

ultimate_sprite_row_30:
    row_sprite $16, OAM_PAL_1, $10
    row_sprite $08, OAM_PAL_1 | OAM_FLIP_V, $18
    row_sprite $10, OAM_PAL_0, $20
    row_sprite $11, OAM_PAL_0, $28
    sprite_row_end

ultimate_sprite_row_31:
    row_sprite $16, OAM_PAL_1, $00
    row_sprite $08, OAM_PAL_1 | OAM_FLIP_V, $08
    sprite_row_end

ultimate_sprite_row_32:
    row_sprite $0E, OAM_PAL_3, $20
    row_sprite $0F, OAM_PAL_3, $28
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_H, $70
    row_sprite $08, OAM_PAL_0 | OAM_FLIP_V, $78
    sprite_row_end

ultimate_sprite_row_33:
    row_sprite $16, OAM_PAL_3, $00
    row_sprite $08, OAM_PAL_3 | OAM_FLIP_V, $08
    sprite_row_end

ultimate_sprite_row_34:
    row_sprite $12, OAM_PAL_0, $90
    row_sprite $13, OAM_PAL_0, $98
    sprite_row_end

ultimate_sprite_row_35:
    sprite_row_end

ultimate_sprite_row_36:
    sprite_row_end

ultimate_sprite_row_37:
    row_sprite $16, OAM_PAL_3, $30
    row_sprite $08, OAM_PAL_3 | OAM_FLIP_V, $38
    row_sprite $08, OAM_PAL_1 | OAM_FLIP_H | OAM_FLIP_V, $70
    sprite_row_end

ultimate_sprite_row_38:
    row_sprite $0E, OAM_PAL_3, $70
    sprite_row_end

ultimate_sprite_row_39:
    sprite_row_end

ultimate_sprite_row_40:
    sprite_row_end

ultimate_sprite_row_41:
    row_sprite $08, OAM_PAL_0 | OAM_FLIP_H, $00
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_V, $08
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $10
    row_sprite $15, OAM_PAL_0, $18
    sprite_row_end

ultimate_sprite_row_42:
    sprite_row_end

ultimate_sprite_row_43:
    sprite_row_end

ultimate_sprite_row_44:
    sprite_row_end

ultimate_sprite_row_45:
    sprite_row_end

ultimate_sprite_row_46:
    row_sprite $16, OAM_PAL_3, $B0
    sprite_row_end

ultimate_sprite_row_47:
    row_sprite $0B, OAM_PAL_3, $B0
    sprite_row_end

ultimate_sprite_row_48:
    row_sprite $0B, OAM_PAL_3, $B0
    row_sprite $08, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $D0
    row_sprite $09, OAM_PAL_0, $D8
    sprite_row_end

ultimate_sprite_row_49:
    row_sprite $0B, OAM_PAL_3, $B0
    sprite_row_end

ultimate_sprite_row_50:
    row_sprite $08, OAM_PAL_3 | OAM_FLIP_V, $A8
    sprite_row_end

ultimate_sprite_row_51:
    sprite_row_end

ultimate_sprite_row_52:
    sprite_row_end

ultimate_sprite_row_53:
    row_sprite $61, OAM_PAL_3, $78
    row_sprite $14, OAM_PAL_3, $B8
    row_sprite $0B, OAM_PAL_1 | OAM_FLIP_H, $B8
    sprite_row_end

ultimate_sprite_row_54:
    row_sprite $0E, OAM_PAL_3, $C0
    row_sprite $0F, OAM_PAL_3, $C8
    sprite_row_end

ultimate_sprite_row_55:
    sprite_row_end

ultimate_sprite_row_56:
    sprite_row_end

ultimate_sprite_row_57:
    sprite_row_end

ultimate_sprite_row_58:
    sprite_row_end

ultimate_sprite_row_59:
    row_sprite $63, OAM_PAL_0, $C0
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_V, $C8
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $D0
    row_sprite $08, OAM_PAL_0, $D8
    sprite_row_end

ultimate_sprite_row_60:
    sprite_row_end

ultimate_sprite_row_61:
    sprite_row_end

ultimate_sprite_row_62:
    sprite_row_end

ultimate_sprite_row_63:
    sprite_row_end

ultimate_sprite_row_64:
    sprite_row_end

ultimate_sprite_row_65:
    sprite_row_end

ultimate_sprite_row_66:
    sprite_row_end

ultimate_sprite_row_67:
    row_sprite $1D, OAM_PAL_0, $B0
    sprite_row_end

ultimate_sprite_row_68:
    sprite_row_end

ultimate_sprite_row_69:
    sprite_row_end

ultimate_sprite_row_70:
    row_sprite $1C, OAM_PAL_0, $E0
    sprite_row_end

ultimate_sprite_row_71:
    sprite_row_end

ultimate_sprite_row_72:
    sprite_row_end

ultimate_sprite_row_73:
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $90
    row_sprite $08, OAM_PAL_0, $98
    sprite_row_end

ultimate_sprite_row_74:
    row_sprite $10, OAM_PAL_0, $70
    row_sprite $10, OAM_PAL_0, $A0
    row_sprite $13, OAM_PAL_0, $A8
    sprite_row_end

ultimate_sprite_row_75:
    sprite_row_end

ultimate_sprite_row_76:
    sprite_row_end

ultimate_sprite_row_77:
    sprite_row_end

ultimate_sprite_row_78:
    sprite_row_end

ultimate_sprite_row_79:
    sprite_row_end

ultimate_sprite_row_80:
    sprite_row_end

ultimate_sprite_row_81:
    sprite_row_end

ultimate_sprite_row_82:
    sprite_row_end

ultimate_sprite_row_83:
    sprite_row_end

ultimate_sprite_row_84:
    sprite_row_end

ultimate_sprite_row_85:
    sprite_row_end

ultimate_sprite_row_86:
    sprite_row_end

ultimate_sprite_row_87:
    sprite_row_end

ultimate_sprite_row_88:
    sprite_row_end

ultimate_sprite_row_89:
    sprite_row_end

ultimate_sprite_row_90:
    sprite_row_end

ultimate_sprite_row_91:
    sprite_row_end

ultimate_sprite_row_92:
    sprite_row_end

ultimate_sprite_row_93:
    sprite_row_end

ultimate_sprite_row_94:
    sprite_row_end

ultimate_sprite_row_95:
    sprite_row_end

ultimate_sprite_row_96:
    sprite_row_end

ultimate_sprite_row_97:
    sprite_row_end

ultimate_sprite_row_98:
    sprite_row_end

ultimate_sprite_row_99:
    sprite_row_end

ultimate_sprite_row_100:
    sprite_row_end

ultimate_sprite_row_101:
    sprite_row_end

ultimate_sprite_row_102:
    sprite_row_end

ultimate_sprite_row_103:
    sprite_row_end

ultimate_sprite_row_104:
    sprite_row_end

ultimate_sprite_row_105:
    sprite_row_end

ultimate_sprite_row_106:
    sprite_row_end

ultimate_sprite_row_107:
    sprite_row_end

ultimate_sprite_row_108:
    sprite_row_end

ultimate_sprite_row_109:
    sprite_row_end

ultimate_sprite_row_110:
    sprite_row_end

ultimate_sprite_row_111:
    sprite_row_end

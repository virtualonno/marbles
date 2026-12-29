; Bank 2: NT, attribute and row-sprite sources and pointers.
; NT pointers use parallel low/high arrays. Attribute words select
; eight-byte windows; sprite rows contain (tile, attributes, X)*, 0.

aerial_nt_rows_lo:  .byte <aerial_nt_row_00, <aerial_nt_row_00, <aerial_nt_row_00, <aerial_nt_row_03
    .byte <aerial_nt_row_04, <aerial_nt_row_05, <aerial_nt_row_06, <aerial_nt_row_07
    .byte <aerial_nt_row_08, <aerial_nt_row_09, <aerial_nt_row_10, <aerial_nt_row_11
    .byte <aerial_nt_row_12, <aerial_nt_row_13, <aerial_nt_row_14, <aerial_nt_row_15
    .byte <aerial_nt_row_16, <aerial_nt_row_17, <aerial_nt_row_18, <aerial_nt_row_19
    .byte <aerial_nt_row_20, <aerial_nt_row_21, <aerial_nt_row_22, <aerial_nt_row_23
    .byte <aerial_nt_row_24, <aerial_nt_row_25, <aerial_nt_row_26, <aerial_nt_row_27
    .byte <aerial_nt_row_28, <aerial_nt_row_29, <aerial_nt_row_30, <aerial_nt_row_31
    .byte <aerial_nt_row_32, <aerial_nt_row_33, <aerial_nt_row_34, <aerial_nt_row_35
    .byte <aerial_nt_row_36, <aerial_nt_row_37, <aerial_nt_row_38, <aerial_nt_row_39
    .byte <aerial_nt_row_40, <aerial_nt_row_41, <aerial_nt_row_42, <aerial_nt_row_43
    .byte <aerial_nt_row_44, <aerial_nt_row_45, <aerial_nt_row_46, <aerial_nt_row_47
    .byte <aerial_nt_row_48, <aerial_nt_row_49, <aerial_nt_row_50, <aerial_nt_row_51
    .byte <aerial_nt_row_52, <aerial_nt_row_53, <aerial_nt_row_54, <aerial_nt_row_55
    .byte <aerial_nt_row_56, <aerial_nt_row_57, <aerial_nt_row_58, <aerial_nt_row_59
    .byte <aerial_nt_row_60, <aerial_nt_row_61, <aerial_nt_row_62, <aerial_nt_row_63
    .byte <aerial_nt_row_64, <aerial_nt_row_65, <aerial_nt_row_66, <aerial_nt_row_67
    .byte <aerial_nt_row_68, <aerial_nt_row_69, <aerial_nt_row_70, <aerial_nt_row_71
    .byte <aerial_nt_row_72, <aerial_nt_row_73, <aerial_nt_row_74, <aerial_nt_row_75
    .byte <aerial_nt_row_76, <aerial_nt_row_77, <aerial_nt_row_78, <aerial_nt_row_79
    .byte <aerial_nt_row_80, <aerial_nt_row_81, <aerial_nt_row_82, <aerial_nt_row_83
    .byte <aerial_nt_row_84, <aerial_nt_row_85, <aerial_nt_row_86, <aerial_nt_row_87
    .byte <aerial_nt_row_88, <aerial_nt_row_89, <aerial_nt_row_90, <aerial_nt_row_91
    .byte <aerial_nt_row_92, <aerial_nt_row_93, <aerial_nt_row_94, <aerial_nt_row_95
    .byte <aerial_nt_row_96, <aerial_nt_row_97, <aerial_nt_row_98, <aerial_nt_row_99
    .byte <aerial_nt_row_100, <aerial_nt_row_101, <aerial_nt_row_102, <aerial_nt_row_103
    .byte <aerial_nt_row_104, <aerial_nt_row_105, <aerial_nt_row_106, <aerial_nt_row_107
    .byte <aerial_nt_row_108, <aerial_nt_row_109, <aerial_nt_row_110, <aerial_nt_row_111
    .byte <aerial_nt_row_112, <aerial_nt_row_113, <aerial_nt_row_114, <aerial_nt_row_115
    .byte <aerial_nt_row_116, <aerial_nt_row_117, <aerial_nt_row_118, <aerial_nt_row_119
    .byte <aerial_nt_row_120, <aerial_nt_row_121, <aerial_nt_row_121, <aerial_nt_row_121
    .byte <aerial_nt_row_121

aerial_nt_rows_hi:  .byte >aerial_nt_row_00, >aerial_nt_row_00, >aerial_nt_row_00, >aerial_nt_row_03
    .byte >aerial_nt_row_04, >aerial_nt_row_05, >aerial_nt_row_06, >aerial_nt_row_07
    .byte >aerial_nt_row_08, >aerial_nt_row_09, >aerial_nt_row_10, >aerial_nt_row_11
    .byte >aerial_nt_row_12, >aerial_nt_row_13, >aerial_nt_row_14, >aerial_nt_row_15
    .byte >aerial_nt_row_16, >aerial_nt_row_17, >aerial_nt_row_18, >aerial_nt_row_19
    .byte >aerial_nt_row_20, >aerial_nt_row_21, >aerial_nt_row_22, >aerial_nt_row_23
    .byte >aerial_nt_row_24, >aerial_nt_row_25, >aerial_nt_row_26, >aerial_nt_row_27
    .byte >aerial_nt_row_28, >aerial_nt_row_29, >aerial_nt_row_30, >aerial_nt_row_31
    .byte >aerial_nt_row_32, >aerial_nt_row_33, >aerial_nt_row_34, >aerial_nt_row_35
    .byte >aerial_nt_row_36, >aerial_nt_row_37, >aerial_nt_row_38, >aerial_nt_row_39
    .byte >aerial_nt_row_40, >aerial_nt_row_41, >aerial_nt_row_42, >aerial_nt_row_43
    .byte >aerial_nt_row_44, >aerial_nt_row_45, >aerial_nt_row_46, >aerial_nt_row_47
    .byte >aerial_nt_row_48, >aerial_nt_row_49, >aerial_nt_row_50, >aerial_nt_row_51
    .byte >aerial_nt_row_52, >aerial_nt_row_53, >aerial_nt_row_54, >aerial_nt_row_55
    .byte >aerial_nt_row_56, >aerial_nt_row_57, >aerial_nt_row_58, >aerial_nt_row_59
    .byte >aerial_nt_row_60, >aerial_nt_row_61, >aerial_nt_row_62, >aerial_nt_row_63
    .byte >aerial_nt_row_64, >aerial_nt_row_65, >aerial_nt_row_66, >aerial_nt_row_67
    .byte >aerial_nt_row_68, >aerial_nt_row_69, >aerial_nt_row_70, >aerial_nt_row_71
    .byte >aerial_nt_row_72, >aerial_nt_row_73, >aerial_nt_row_74, >aerial_nt_row_75
    .byte >aerial_nt_row_76, >aerial_nt_row_77, >aerial_nt_row_78, >aerial_nt_row_79
    .byte >aerial_nt_row_80, >aerial_nt_row_81, >aerial_nt_row_82, >aerial_nt_row_83
    .byte >aerial_nt_row_84, >aerial_nt_row_85, >aerial_nt_row_86, >aerial_nt_row_87
    .byte >aerial_nt_row_88, >aerial_nt_row_89, >aerial_nt_row_90, >aerial_nt_row_91
    .byte >aerial_nt_row_92, >aerial_nt_row_93, >aerial_nt_row_94, >aerial_nt_row_95
    .byte >aerial_nt_row_96, >aerial_nt_row_97, >aerial_nt_row_98, >aerial_nt_row_99
    .byte >aerial_nt_row_100, >aerial_nt_row_101, >aerial_nt_row_102, >aerial_nt_row_103
    .byte >aerial_nt_row_104, >aerial_nt_row_105, >aerial_nt_row_106, >aerial_nt_row_107
    .byte >aerial_nt_row_108, >aerial_nt_row_109, >aerial_nt_row_110, >aerial_nt_row_111
    .byte >aerial_nt_row_112, >aerial_nt_row_113, >aerial_nt_row_114, >aerial_nt_row_115
    .byte >aerial_nt_row_116, >aerial_nt_row_117, >aerial_nt_row_118, >aerial_nt_row_119
    .byte >aerial_nt_row_120, >aerial_nt_row_121, >aerial_nt_row_121, >aerial_nt_row_121
    .byte >aerial_nt_row_121

aerial_nt_row_00:
    row_begin
    row_blank 14
    row_blank 14
    row_blank 4
    row_end

aerial_nt_row_03:
    row_begin
    row_lit $00, $00, $A6, $A7, $A8, $A9
    row_blank 12
    row_blank 14
    row_end

aerial_nt_row_04:
    row_begin
    row_lit $A6, $A7, $AE, $AF, $02, $B0, $B1
    row_blank 9
    row_blank 8
    row_lit $AA, $AB, $AC, $AD
    row_blank 4
    row_end

aerial_nt_row_05:
    row_begin
    row_lit $AE, $AF, $02, $B7, $B8, $02, $B9
    row_blank 9
    row_blank 7
    row_lit $AA, $B3, $B4, $B5, $B6, $AC, $AD, $00, $00
    row_end

aerial_nt_row_06:
    row_begin
    row_lit $BE, $B7, $B8, $02, $BF, $C0, $C4
    row_blank 9
    row_blank 7
    row_lit $BA, $B4, $BB, $BC, $B4, $B5, $B6, $BD, $00
    row_end

aerial_nt_row_07:
    row_begin
    row_lit $20, $BE, $C9, $CA, $CB, $CC, $CD, $CE
    row_blank 8
    row_blank 7
    row_lit $C5, $C6, $C7, $B4, $BB, $BC, $C8, $D7, $00
    row_end

aerial_nt_row_08:
    row_begin
    row_lit $20, $20, $D7, $D5, $D6, $D8, $CB, $D9
    row_blank 14
    row_ascending 6, $CF
    row_lit $C8, $D7, $D7, $00
    row_end

aerial_nt_row_09:
    row_begin
    row_lit $20, $20, $D7, $30, $DE, $CC, $D6, $DF
    row_blank 14
    row_lit $DA, $D2, $DB, $DC, $DD, $24
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_10:
    row_begin
    row_lit $20, $20, $D7, $97, $E2, $E3, $DE, $E4
    row_blank 14
    row_lit $E0, $DC, $D1, $E1, $D7, $30
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_11:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $E2, $F0, $F1
    row_blank 13
    row_lit $E5, $E1, $9B, $E6, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_12:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $30, $D5, $F4, $A9
    row_blank 11
    row_lit $F2, $F3, $E6, $24, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_13:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97, $20, $BE, $B0, $B1
    row_blank 9
    row_lit $AA, $F5, $DD, $D7, $30, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_14:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97, $20, $20, $BE, $F6, $AD
    row_blank 7
    row_lit $AA, $B3, $C8, $D7, $D7, $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_15:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97, $20, $20, $20, $F7, $F8, $AC, $AD
    row_blank 4
    row_lit $A6, $BA, $C8
    row_fill_d7 3
    row_lit $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_16:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97
    row_fill20 5
    row_lit $F7, $F8, $AC, $AD, $A6, $A7, $F9, $FA
    row_fill_d7 4
    row_lit $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_17:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97
    row_fill20 7
    row_lit $FB, $F8, $FB, $FC
    row_fill_d7 6
    row_lit $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_18:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97
    row_fill20 5
    row_lit $FD, $F8, $F9, $FA, $F7, $F8, $FE, $79
    row_fill_d7 4
    row_lit $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_19:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97
    row_fill20 3
    row_lit $FD, $F8, $F9, $FA, $7A, $7B, $7C, $7D, $F7, $FA
    row_fill_d7 4
    row_lit $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_20:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97
    row_fill20 3
    row_lit $F7, $FA, $7A, $7B, $A4, $80, $7E, $78, $7C, $81
    row_fill_d7 4
    row_lit $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_21:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97
    row_fill20 3
    row_lit $82, $7B, $A4, $A5, $9D, $9E, $44, $9C, $83, $78
    row_fill_d7 4
    row_lit $97, $D7, $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_22:
    row_begin
    row_lit $20, $20, $D7, $97, $20, $D7, $97
    row_fill20 3
    row_lit $A4, $A5, $9D, $9E, $D7, $D7, $30, $20, $9B, $9C, $83, $78, $D7, $D7, $EA, $78
    row_lit $D7, $97
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_23:
    row_begin
    row_lit $20, $20, $D7, $97, $A4, $78, $97, $20, $A4, $A5, $9D, $9E
    row_fill_d7 4
    row_lit $97, $24, $20, $20, $9B, $9C, $83, $85, $16, $17, $83, $ED
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_24:
    row_begin
    row_lit $20, $20, $7E, $EB, $16, $17, $EC, $A5, $9D, $9E
    row_fill_d7 6
    row_lit $97, $30, $20, $20, $A4, $A5
    row_alt16 5
    row_lit $E8
    row_fill_d7 3
    row_lit $00
    row_end

aerial_nt_row_25:
    row_begin
    row_lit $20, $20, $E7, $17
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 6
    row_lit $97, $97, $A4, $A5
    row_alt16 8
    row_lit $E9, $D7, $D7, $00
    row_end

aerial_nt_row_26:
    row_begin
    row_lit $20, $91
    row_alt16 7
    row_lit $0C, $06
    row_fill_d7 5
    row_lit $EA, $EB
    row_alt16 4
    row_lit $9D, $9E, $44, $9C, $9D, $9C, $83, $78, $D7, $00
    row_end

aerial_nt_row_27:
    row_begin
    row_lit $A4, $A5, $9D, $9C, $9D, $9E, $44, $4E, $0A, $0B, $1C, $1F
    row_fill_d7 4
    row_lit $9B, $9C
    row_alt16 3
    row_lit $0C, $06, $D7, $30, $20, $D7, $24, $9B, $9E, $D7, $00
    row_end

aerial_nt_row_28:
    row_begin
    row_lit $9B, $9E, $D7, $24, $D7, $D7, $30, $A1, $23, $28, $21, $29, $2C
    row_fill_d7 3
    row_lit $20, $20, $9B, $4E, $0A, $0B, $1C, $1F, $97, $24, $D7, $30, $20, $D7, $D7, $00
    row_end

aerial_nt_row_29:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97, $20, $2D, $22, $1C, $28, $2E
    row_fill_d7 3
    row_lit $24, $20, $20, $A1, $23, $28, $21, $29, $33, $97, $D7, $97, $EF, $D7, $D7, $00
    row_end

aerial_nt_row_30:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97, $20, $20, $32, $21, $22, $17, $83, $78, $D7
    row_lit $30
    row_fill20 3
    row_lit $2D, $22, $1C, $28, $34, $97, $D7, $97, $97, $D7, $D7, $00
    row_end

aerial_nt_row_31:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97, $20, $20, $2F, $9C, $16, $17, $16, $17, $83
    row_lit $ED, $EE, $EF, $20, $20, $32, $21, $22, $17, $EC, $78, $97, $97, $D7, $D7, $00
    row_end

aerial_nt_row_32:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $2F, $9C
    row_alt16 4
    row_lit $EC, $ED, $D7, $D7, $00
    row_end

aerial_nt_row_33:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78, $00
    row_end

aerial_nt_row_34:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97
    row_fill20 8
    row_lit $E7, $17
    row_alt16 4
    row_lit $35, $97, $EE, $EF, $9B, $9C
    row_alt16 4
    row_lit $36
    row_end

aerial_nt_row_35:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97
    row_fill20 6
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $D7
    row_fill97 3
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D
    row_end

aerial_nt_row_36:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 3
    row_lit $97, $EA, $EB
    row_alt16 4
    row_lit $9D, $9E, $D7
    row_end

aerial_nt_row_37:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97, $20, $20, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $7E, $EB
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 3
    row_end

aerial_nt_row_38:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $D7, $97, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $7E, $37
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 5
    row_end

aerial_nt_row_39:
    row_begin
    row_lit $20, $D7, $D7, $97, $D7, $7E, $EB
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $7E, $37
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 7
    row_end

aerial_nt_row_40:
    row_begin
    row_lit $20, $D7, $D7, $EA, $37
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $7E, $37
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 9
    row_end

aerial_nt_row_41:
    row_begin
    row_lit $20, $7E, $37
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $7E, $37
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 11
    row_end

aerial_nt_row_42:
    row_begin
    row_lit $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $7E, $37
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 13
    row_end

aerial_nt_row_43:
    row_begin
    row_lit $9C
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 13
    row_end

aerial_nt_row_44:
    row_begin
    row_lit $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78, $D7, $D7, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 11
    row_end

aerial_nt_row_45:
    row_begin
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78, $EE, $EF, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 9
    row_end

aerial_nt_row_46:
    row_begin
    row_lit $EE, $EF
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 4
    row_lit $38, $83, $2C
    row_end

aerial_nt_row_47:
    row_begin
    row_lit $97, $97, $EE, $EF
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $37, $83, $37, $3A, $3B, $2E
    row_end

aerial_nt_row_48:
    row_begin
    row_lit $ED
    row_fill97 3
    row_lit $EE, $EF
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $20, $20, $9B, $9C, $9D, $9C
    row_alt16 3
    row_lit $1C, $28, $3C, $23
    row_end

aerial_nt_row_49:
    row_begin
    row_lit $17, $EC, $ED
    row_fill97 3
    row_lit $EE, $EF
    row_fill20 3
    row_lit $9B, $3D, $40, $17, $16, $17
    row_ascending 4, $EC
    row_lit $20, $20, $D7, $24, $E7, $1C, $28, $21, $22, $1C, $3E
    row_end

aerial_nt_row_50:
    row_begin
    row_lit $17, $16, $17, $EC, $ED
    row_fill97 3
    row_lit $EE, $EF, $A4, $A5, $16, $17, $41, $40, $17, $16, $17, $35, $97, $EE, $EF, $7E
    row_lit $45, $28, $21, $22, $1C, $28, $21, $3F
    row_end

aerial_nt_row_51:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $EC, $ED, $97, $97, $EA, $42, $9C
    row_alt16 4
    row_lit $43, $16, $17, $83, $ED, $EA, $45, $28, $21, $22, $1C, $28, $21, $22, $1C, $28
    row_end

aerial_nt_row_52:
    row_begin
    row_lit $17
    row_alt16 6
    row_lit $EC, $EB, $16, $17, $3A, $42, $9C, $16, $17, $46
    row_alt16 3
    row_lit $1C, $28, $21, $22, $1C, $28, $21, $22, $1C, $28, $21, $47
    row_end

aerial_nt_row_53:
    row_begin
    row_lit $17
    row_alt16 8
    row_lit $9D, $9C, $16, $17, $3A, $42, $9C, $48, $49, $1C, $28, $21, $22, $1C, $28, $21
    row_lit $22, $1C, $28, $21, $47, $9E, $D7
    row_end

aerial_nt_row_54:
    row_begin
    row_lit $17
    row_alt16 6
    row_lit $9D, $9E, $D7, $24, $E7, $17, $16, $17, $4A, $32, $21, $21, $22, $1C, $28, $21
    row_lit $22, $1C, $28, $21, $22, $E8
    row_fill_d7 3
    row_end

aerial_nt_row_55:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $7E, $EB, $16, $17, $9D, $9E, $D7, $2F, $4B, $4C, $28, $21
    row_lit $22, $1C, $28, $21, $22, $17, $16, $17, $83, $78, $D7
    row_end

aerial_nt_row_56:
    row_begin
    row_lit $17, $16, $17, $9D, $9E, $D7, $D7, $7E, $37, $16, $17, $9D, $9E, $D7, $D7, $7E
    row_lit $A5, $16, $17, $4D, $17, $28, $21, $47, $9E, $44, $9C
    row_alt16 4
    row_lit $83
    row_end

aerial_nt_row_57:
    row_begin
    row_lit $17, $72, $73, $74
    row_fill_d7 3
    row_lit $9B, $9C, $16, $17, $83, $78, $7E, $37, $16, $4F, $50, $41, $40, $17, $4D, $E8
    row_lit $D7, $D7, $30, $20, $E7, $17
    row_alt16 3
    row_end

aerial_nt_row_58:
    row_begin
    row_lit $73, $75, $76, $74
    row_fill_d7 3
    row_lit $20, $20, $9B, $9C
    row_alt16 3
    row_lit $4F, $50, $16, $17, $9D, $53, $17, $16, $4F, $52, $83, $ED, $24, $E7, $17
    row_alt16 3
    row_end

aerial_nt_row_59:
    row_begin
    row_lit $76, $75, $76, $77, $2C, $D7, $D7
    row_fill20 4
    row_lit $9B, $9C, $51, $16, $17, $9D, $9E, $D7, $54, $55, $50, $16, $17, $9D, $9E, $30
    row_lit $E7, $17
    row_alt16 3
    row_end

aerial_nt_row_60:
    row_begin
    row_lit $7F, $84, $86, $28, $2E, $D7, $D7, $EE
    row_fill20 6
    row_lit $9B, $9E, $D7, $D7, $56, $51, $16, $17, $9D, $9E, $D7, $D7, $97, $E7, $17
    row_alt16 3
    row_end

aerial_nt_row_61:
    row_begin
    row_lit $24, $32, $21, $22, $1C, $1F, $D7, $97, $EE, $EF
    row_fill20 5
    row_lit $D7, $D7, $58, $57, $20, $9B, $9E
    row_fill_d7 4
    row_lit $97, $E7, $17, $16, $17, $9D
    row_end

aerial_nt_row_62:
    row_begin
    row_lit $30, $2F, $23, $28, $21, $29, $2C
    row_fill97 3
    row_lit $EE, $EF
    row_fill20 3
    row_lit $D7, $D7, $54, $60, $20, $20
    row_fill_d7 4
    row_lit $7E, $EB, $16, $17, $9D, $9E, $D7
    row_end

aerial_nt_row_63:
    row_begin
    row_lit $97, $20, $2D, $22, $1C, $28, $2E
    row_fill97 5
    row_lit $EF, $20, $20, $D7, $56, $61, $62, $80, $20, $D7, $D7, $7E, $37, $16, $17, $9D
    row_lit $9E
    row_fill_d7 3
    row_end

aerial_nt_row_64:
    row_begin
    row_lit $97, $24, $20, $32, $21, $22, $1C, $63
    row_fill97 5
    row_lit $EE, $20, $58, $57, $64, $65, $66, $5F, $7E, $37, $16, $17, $9D, $9E
    row_fill_d7 5
    row_end

aerial_nt_row_65:
    row_begin
    row_lit $97, $30, $20, $2F, $23, $28, $21, $88, $89
    row_fill97 5
    row_lit $EF, $54, $60, $20, $67, $68, $5E, $42, $9C, $9D, $9E
    row_fill_d7 7
    row_end

aerial_nt_row_66:
    row_begin
    row_lit $97, $97, $20, $20, $2D, $87, $73, $75, $76, $8A, $89, $97, $97, $EA, $EB, $16
    row_lit $69, $20, $6A, $9C, $16, $17, $5D
    row_fill_d7 9
    row_end

aerial_nt_row_67:
    row_begin
    row_lit $97, $97, $24, $20, $20, $8C, $7F, $75, $76, $75, $76, $8B, $ED, $9B, $9C, $16
    row_lit $1C, $8F, $20, $20, $9B, $9E
    row_fill_d7 10
    row_end

aerial_nt_row_68:
    row_begin
    row_lit $97, $97, $30
    row_fill20 4
    row_lit $8C, $7F, $84, $8D, $16, $17, $3A, $80, $32, $21, $6B, $6C, $EF, $20
    row_fill_d7 11
    row_end

aerial_nt_row_69:
    row_begin
    row_fill97 3
    row_lit $24
    row_fill20 5
    row_lit $9B, $9C
    row_alt16 4
    row_lit $6D, $17, $28, $34, $97, $EE
    row_fill_d7 10
    row_lit $0E
    row_end

aerial_nt_row_70:
    row_begin
    row_fill97 3
    row_lit $30, $20
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $22, $1C, $63, $97
    row_fill_d7 8
    row_lit $0E, $0F, $10
    row_end

aerial_nt_row_71:
    row_begin
    row_fill97 4
    row_lit $20, $20, $20, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $59, $21, $6B, $33
    row_fill_d7 6
    row_lit $0E, $0F, $10, $20, $20
    row_end

aerial_nt_row_72:
    row_begin
    row_fill97 4
    row_lit $20, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $5A, $5B, $28, $34
    row_fill_d7 4
    row_lit $0E, $0F, $10
    row_fill20 4
    row_end

aerial_nt_row_73:
    row_begin
    row_fill97 4
    row_lit $91
    row_alt16 5
    row_lit $E8
    row_fill_d7 6
    row_lit $97, $5C, $22, $1C, $1F, $D7, $0E, $0F, $10
    row_fill20 6
    row_end

aerial_nt_row_74:
    row_begin
    row_fill97 4
    row_lit $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 4
    row_lit $97, $97, $59, $21, $29, $CF, $10
    row_fill_d7 8
    row_end

aerial_nt_row_75:
    row_begin
    row_fill97 4
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_lit $95, $92, $D7, $D7, $97, $97, $5A, $96, $16, $17, $3A, $78
    row_fill_d7 7
    row_end

aerial_nt_row_76:
    row_begin
    row_fill97 4
    row_fill20 5
    row_lit $9B, $9C, $72, $73, $75, $76, $90, $92
    row_fill97 4
    row_lit $6E, $96, $16, $17, $83, $78
    row_fill_d7 5
    row_end

aerial_nt_row_77:
    row_begin
    row_fill97 4
    row_fill20 7
    row_lit $8C, $7F, $75, $76, $75, $76, $8E
    row_fill97 5
    row_lit $6E, $96, $16, $17, $83, $78
    row_fill_d7 3
    row_end

aerial_nt_row_78:
    row_begin
    row_fill97 4
    row_fill20 9
    row_lit $8C, $7F, $93, $94, $D7
    row_fill97 7
    row_lit $6E, $96, $16, $17, $83, $78, $D7
    row_end

aerial_nt_row_79:
    row_begin
    row_fill97 4
    row_fill20 11
    row_fill_d7 3
    row_fill97 7
    row_lit $EA, $EB
    row_alt16 4
    row_lit $E9
    row_end

aerial_nt_row_80:
    row_begin
    row_fill97 4
    row_lit $9A, $9F
    row_fill20 9
    row_lit $79, $D7, $D7, $97, $97, $EA, $ED, $97, $EA, $EB
    row_alt16 4
    row_lit $9D, $9E, $D7
    row_end

aerial_nt_row_81:
    row_begin
    row_fill97 4
    row_lit $D7, $A0, $9A, $9F
    row_fill20 8
    row_lit $CB, $79, $EA, $EB, $16, $17, $70, $40, $17, $16, $17, $9D, $9E
    row_fill_d7 3
    row_end

aerial_nt_row_82:
    row_begin
    row_fill97 4
    row_fill_d7 3
    row_lit $A0, $9A, $9F
    row_fill20 5
    row_lit $CA, $CC, $CD, $9B, $9C
    row_alt16 4
    row_lit $41, $71, $9E
    row_fill_d7 5
    row_end

aerial_nt_row_83:
    row_begin
    row_fill97 4
    row_fill_d7 5
    row_lit $A0, $9A, $9F
    row_fill20 3
    row_lit $D7, $D7, $CE, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 4
    row_end

aerial_nt_row_84:
    row_begin
    row_fill97 4
    row_lit $20, $A4, $80, $20
    row_fill_d7 3
    row_lit $A0, $9A, $9F, $20, $7E, $37, $16
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78, $D7, $D7
    row_end

aerial_nt_row_85:
    row_begin
    row_fill97 3
    row_lit $EA, $A5, $16, $17, $3A, $78
    row_fill_d7 4
    row_lit $11, $12, $16, $17, $16
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_end

aerial_nt_row_86:
    row_begin
    row_lit $97, $EA, $EB
    row_alt16 6
    row_lit $3A, $80, $A4, $A5
    row_alt16 4
    row_lit $9D, $9F
    row_fill20 7
    row_lit $9B, $9C
    row_alt16 4
    row_end

aerial_nt_row_87:
    row_begin
    row_lit $EB
    row_alt16 4
    row_lit $9D, $9E, $44, $9C
    row_alt16 6
    row_lit $9D, $9E, $D7, $A0, $9A, $9F
    row_fill20 5
    row_lit $A4, $A5
    row_alt16 4
    row_end

aerial_nt_row_88:
    row_begin
    row_lit $9C
    row_alt16 4
    row_lit $83, $78, $EE, $EF, $9B, $9C, $16, $17, $9D, $9E
    row_fill_d7 3
    row_lit $24, $20
    row_ascending 7, $F0
    row_lit $17
    row_alt16 4
    row_end

aerial_nt_row_89:
    row_begin
    row_lit $20, $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $9B, $9E
    row_fill_d7 5
    row_lit $30, $20, $F7, $9B
    row_ascending 6, $F9
    row_lit $E0, $17, $9D, $9E
    row_end

aerial_nt_row_90:
    row_begin
    row_lit $24, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $EC, $ED, $EE
    row_fill_d7 4
    row_lit $20, $20, $97, $24, $A2, $20, $20
    row_ascending 6, $E1
    row_lit $F8, $D7, $D7
    row_end

aerial_nt_row_91:
    row_begin
    row_lit $30
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $EC, $78
    row_fill_d7 3
    row_lit $A4, $D4
    row_fill97 3
    row_lit $A2, $20, $C2
    row_fill_d7 8
    row_end

aerial_nt_row_92:
    row_begin
    row_lit $97, $24
    row_fill20 5
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $02, $03, $28, $D5, $97, $97, $A3, $D0, $D1
    row_fill_d7 9
    row_end

aerial_nt_row_93:
    row_begin
    row_lit $97, $30
    row_fill20 7
    row_lit $9B, $9C, $16, $17, $01, $28, $21, $22, $17, $EC, $ED, $CA, $D2, $B2, $C1
    row_fill_d7 7
    row_lit $0E
    row_end

aerial_nt_row_94:
    row_begin
    row_lit $97, $97, $EE, $EF
    row_fill20 7
    row_lit $9B, $15, $2D, $22, $17, $16, $04, $05, $D7, $D7, $D3, $EE, $EF
    row_fill_d7 5
    row_lit $0E, $0F, $10
    row_end

aerial_nt_row_95:
    row_begin
    row_fill97 4
    row_lit $EE, $EF
    row_fill20 6
    row_lit $D7, $09, $61, $17, $07
    row_fill_d7 4
    row_fill97 3
    row_fill_d7 3
    row_lit $0E, $0F, $10, $20, $20
    row_end

aerial_nt_row_96:
    row_begin
    row_fill97 6
    row_lit $24
    row_fill20 5
    row_lit $58, $0D, $C3, $1E, $24
    row_fill_d7 4
    row_lit $EC, $ED, $97, $D7, $0E, $0F, $10
    row_fill20 4
    row_end

aerial_nt_row_97:
    row_begin
    row_fill97 6
    row_lit $30
    row_fill20 5
    row_lit $54, $60, $31, $1D, $30
    row_fill_d7 4
    row_lit $16, $17, $EC, $CF, $10
    row_fill20 6
    row_end

aerial_nt_row_98:
    row_begin
    row_fill97 7
    row_lit $24, $20, $20, $D7, $56, $61, $69, $1A, $D7, $97
    row_fill_d7 4
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 5
    row_end

aerial_nt_row_99:
    row_begin
    row_fill97 7
    row_lit $30, $20, $20, $08, $57, $C3, $1E, $D7, $D7, $97, $D7, $D7, $0E, $0F, $6E, $96
    row_alt16 4
    row_lit $83, $78
    row_fill_d7 3
    row_end

aerial_nt_row_100:
    row_begin
    row_fill97 8
    row_lit $24, $20, $54, $60, $31, $1D, $D7, $0E, $97, $0E, $0F, $10, $D7, $97, $97, $9B
    row_lit $9C
    row_alt16 4
    row_lit $83, $78, $D7
    row_end

aerial_nt_row_101:
    row_begin
    row_fill97 8
    row_lit $30, $13, $14, $69, $1A, $0E, $0F, $10, $97, $10, $20, $20, $D7, $97, $97, $20
    row_lit $20, $9B, $9C
    row_alt16 4
    row_lit $83
    row_end

aerial_nt_row_102:
    row_begin
    row_fill97 7
    row_lit $EA, $EB, $16, $18, $19, $0F, $10, $20, $20, $97
    row_fill_d7 4
    row_lit $EA, $EB, $3A, $80, $20, $EF, $9B, $9C
    row_alt16 3
    row_end

aerial_nt_row_103:
    row_begin
    row_fill97 7
    row_lit $9B, $9C, $16, $17, $3A, $80
    row_fill20 3
    row_lit $97, $D7, $D7, $7E, $37
    row_alt16 4
    row_lit $3A, $ED, $EA, $A5, $16, $17, $9D
    row_end

aerial_nt_row_104:
    row_begin
    row_fill97 7
    row_lit $20, $20, $9B, $9C, $16, $17, $83, $78, $D7, $97, $7E, $37, $16, $17, $9D, $9E
    row_lit $44, $9C
    row_alt16 4
    row_lit $9D, $9E, $D7
    row_end

aerial_nt_row_105:
    row_begin
    row_fill97 7
    row_fill20 4
    row_lit $9B, $9C, $16, $17, $83, $EB, $16, $17, $9D, $9E, $D7, $D7, $30, $20
    row_ascending 4, $9B
    row_fill_d7 3
    row_end

aerial_nt_row_106:
    row_begin
    row_fill97 6
    row_lit $97
    row_fill20 6
    row_lit $9B, $9C, $16, $17, $16, $E8
    row_fill_d7 4
    row_lit $97, $24, $20, $20
    row_fill_d7 5
    row_end

aerial_nt_row_107:
    row_begin
    row_fill97 7
    row_lit $20, $20, $A4, $A5, $3A, $80, $20, $EF, $9B, $9C, $16, $17, $83, $78, $D7, $D7
    row_lit $97, $30, $20, $20
    row_fill_d7 5
    row_end

aerial_nt_row_108:
    row_begin
    row_fill97 7
    row_lit $A4, $A5
    row_alt16 4
    row_lit $3A, $ED, $EE, $EF, $9B, $9C, $16, $17, $83, $78, $97, $97, $EE, $EF
    row_fill_d7 5
    row_end

aerial_nt_row_109:
    row_begin
    row_fill97 5
    row_lit $EA, $EB, $16, $17, $9D, $9E, $44, $9C, $16, $17
    row_ascending 4, $EC
    row_lit $9B, $9C, $16, $17, $EC, $ED, $97, $97
    row_fill_d7 5
    row_end

aerial_nt_row_110:
    row_begin
    row_fill97 3
    row_lit $EA, $EB, $16, $17, $9D, $9E, $D7, $D7, $30, $20, $9B, $9C, $16, $17
    row_ascending 4, $EC
    row_lit $9B, $9C, $16, $17, $EC, $ED
    row_fill_d7 5
    row_end

aerial_nt_row_111:
    row_begin
    row_lit $97, $EA, $EB, $16, $17, $9D, $9E
    row_fill_d7 4
    row_lit $97, $24, $20, $20, $9B, $9C, $16, $17, $EC, $ED, $EA, $A5, $16, $17, $9D, $9E
    row_fill_d7 5
    row_end

aerial_nt_row_112:
    row_begin
    row_lit $38
    row_alt16 3
    row_lit $E8
    row_fill_d7 6
    row_lit $97, $30
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 7
    row_end

aerial_nt_row_113:
    row_begin
    row_lit $20, $9B, $9C, $16, $17, $83, $78, $7E, $78, $D7, $D7, $97, $97, $24
    row_fill20 5
    row_ascending 4, $9B
    row_fill_d7 9
    row_end

aerial_nt_row_114:
    row_begin
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill97 3
    row_lit $24
    row_fill20 6
    row_fill_d7 11
    row_end

aerial_nt_row_115:
    row_begin
    row_fill20 4
    row_lit $91
    row_alt16 6
    row_lit $EC, $ED, $97, $97, $EE, $EF, $EF
    row_fill20 3
    row_fill_d7 11
    row_end

aerial_nt_row_116:
    row_begin
    row_fill20 5
    row_lit $9B, $9C
    row_alt16 6
    row_lit $EC, $ED
    row_fill97 3
    row_lit $EE, $EF, $20
    row_fill_d7 11
    row_end

aerial_nt_row_117:
    row_begin
    row_fill20 7
    row_lit $9B, $9C
    row_alt16 6
    row_lit $EC, $ED
    row_fill97 3
    row_lit $EE
    row_fill_d7 11
    row_end

aerial_nt_row_118:
    row_begin
    row_fill20 9
    row_lit $9B, $9C
    row_alt16 6
    row_lit $35
    row_fill97 3
    row_fill_d7 11
    row_end

aerial_nt_row_119:
    row_begin
    row_fill20 11
    row_lit $9B, $9C, $16, $17, $9D, $9E, $D7
    row_fill97 3
    row_fill_d7 11
    row_end

aerial_nt_row_120:
    row_begin
    row_fill20 13
    row_lit $9B, $9E
    row_fill_d7 3
    row_fill97 3
    row_fill_d7 11
    row_end

aerial_nt_row_121:
    row_begin
    row_fill20 14
    row_fill_d7 4
    row_fill97 3
    row_fill_d7 11
    row_end

aerial_attr_rows:  .word aerial_attr_row_00, aerial_attr_row_00, aerial_attr_row_00, aerial_attr_row_00
    .word aerial_attr_row_00, aerial_attr_row_05, aerial_attr_row_05, aerial_attr_row_05
    .word aerial_attr_row_05, aerial_attr_row_05, aerial_attr_row_05, aerial_attr_row_05
    .word aerial_attr_row_05, aerial_attr_row_05, aerial_attr_row_05, aerial_attr_row_05
    .word aerial_attr_row_05, aerial_attr_row_17, aerial_attr_row_18, aerial_attr_row_19
    .word aerial_attr_row_20, aerial_attr_row_21, aerial_attr_row_22, aerial_attr_row_23
    .word aerial_attr_row_24, aerial_attr_row_25, aerial_attr_row_26, aerial_attr_row_26
    .word aerial_attr_row_26, aerial_attr_row_26, aerial_attr_row_26

aerial_attr_row_00:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1

aerial_attr_row_05:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

aerial_attr_row_17:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1

aerial_attr_row_18:
    attr_quad 2, 2, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 2
    attr_quad 0, 1, 2, 1
    attr_quad 1, 1, 2, 2
    attr_quad 1, 1, 2, 2

aerial_attr_row_19:
    attr_quad 2, 2, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2

aerial_attr_row_20:
    attr_quad 2, 2, 2, 2
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 0
    attr_quad 2, 2, 0, 0
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2

aerial_attr_row_21:
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 3, 3, 2, 2
    attr_quad 3, 3, 2, 2
    attr_quad 0, 0, 2, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 2, 2, 2, 2

aerial_attr_row_22:
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 1, 2
    attr_quad 3, 3, 0, 0
    attr_quad 3, 3, 0, 0
    attr_quad 0, 0, 0, 0

aerial_attr_row_23:
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 0, 2, 3, 3
    attr_quad 1, 2, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1

aerial_attr_row_24:
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 3
    attr_quad 3, 0, 0, 0
    attr_quad 0, 0, 0, 1
    attr_quad 0, 0, 1, 2
    attr_quad 1, 1, 2, 2
    attr_quad 1, 1, 2, 2

aerial_attr_row_25:
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 3, 2, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2

aerial_attr_row_26:
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2

aerial_sprite_rows_lo:  .byte <aerial_sprite_row_00, <aerial_sprite_row_01, <aerial_sprite_row_02, <aerial_sprite_row_03
    .byte <aerial_sprite_row_04, <aerial_sprite_row_05, <aerial_sprite_row_06, <aerial_sprite_row_07
    .byte <aerial_sprite_row_08, <aerial_sprite_row_09, <aerial_sprite_row_10, <aerial_sprite_row_11
    .byte <aerial_sprite_row_12, <aerial_sprite_row_13, <aerial_sprite_row_14, <aerial_sprite_row_15
    .byte <aerial_sprite_row_16, <aerial_sprite_row_17, <aerial_sprite_row_18, <aerial_sprite_row_19
    .byte <aerial_sprite_row_20, <aerial_sprite_row_21, <aerial_sprite_row_22, <aerial_sprite_row_23
    .byte <aerial_sprite_row_24, <aerial_sprite_row_25, <aerial_sprite_row_26, <aerial_sprite_row_27
    .byte <aerial_sprite_row_28, <aerial_sprite_row_29, <aerial_sprite_row_30, <aerial_sprite_row_31
    .byte <aerial_sprite_row_32, <aerial_sprite_row_33, <aerial_sprite_row_34, <aerial_sprite_row_35
    .byte <aerial_sprite_row_36, <aerial_sprite_row_37, <aerial_sprite_row_38, <aerial_sprite_row_39
    .byte <aerial_sprite_row_40, <aerial_sprite_row_41, <aerial_sprite_row_42, <aerial_sprite_row_43
    .byte <aerial_sprite_row_44, <aerial_sprite_row_45, <aerial_sprite_row_46, <aerial_sprite_row_47
    .byte <aerial_sprite_row_48, <aerial_sprite_row_49, <aerial_sprite_row_50, <aerial_sprite_row_51
    .byte <aerial_sprite_row_52, <aerial_sprite_row_53, <aerial_sprite_row_54, <aerial_sprite_row_55
    .byte <aerial_sprite_row_56, <aerial_sprite_row_57, <aerial_sprite_row_58, <aerial_sprite_row_59
    .byte <aerial_sprite_row_60, <aerial_sprite_row_61, <aerial_sprite_row_62, <aerial_sprite_row_63
    .byte <aerial_sprite_row_64, <aerial_sprite_row_65, <aerial_sprite_row_66, <aerial_sprite_row_67
    .byte <aerial_sprite_row_68, <aerial_sprite_row_69, <aerial_sprite_row_70, <aerial_sprite_row_71
    .byte <aerial_sprite_row_72, <aerial_sprite_row_73, <aerial_sprite_row_74, <aerial_sprite_row_75
    .byte <aerial_sprite_row_76, <aerial_sprite_row_77, <aerial_sprite_row_78, <aerial_sprite_row_79
    .byte <aerial_sprite_row_80, <aerial_sprite_row_81, <aerial_sprite_row_82, <aerial_sprite_row_83
    .byte <aerial_sprite_row_84, <aerial_sprite_row_85, <aerial_sprite_row_86, <aerial_sprite_row_87
    .byte <aerial_sprite_row_88, <aerial_sprite_row_89, <aerial_sprite_row_90, <aerial_sprite_row_91
    .byte <aerial_sprite_row_92, <aerial_sprite_row_93, <aerial_sprite_row_94, <aerial_sprite_row_95
    .byte <aerial_sprite_row_96, <aerial_sprite_row_97, <aerial_sprite_row_98, <aerial_sprite_row_99
    .byte <aerial_sprite_row_100, <aerial_sprite_row_101, <aerial_sprite_row_102, <aerial_sprite_row_103
    .byte <aerial_sprite_row_104, <aerial_sprite_row_105, <aerial_sprite_row_106, <aerial_sprite_row_107
    .byte <aerial_sprite_row_108, <aerial_sprite_row_109, <aerial_sprite_row_110, <aerial_sprite_row_111
    .byte <aerial_sprite_row_112, <aerial_sprite_row_113, <aerial_sprite_row_114, <aerial_sprite_row_115
    .byte <aerial_sprite_row_116, <aerial_sprite_row_117, <aerial_sprite_row_118, <aerial_sprite_row_119
    .byte <aerial_sprite_row_120, <aerial_sprite_row_121, <aerial_sprite_row_122, <aerial_sprite_row_123
    .byte <aerial_sprite_row_124, <aerial_sprite_row_125, <aerial_sprite_row_126, <aerial_sprite_row_127

aerial_sprite_rows_hi:  .byte >aerial_sprite_row_00, >aerial_sprite_row_01, >aerial_sprite_row_02, >aerial_sprite_row_03
    .byte >aerial_sprite_row_04, >aerial_sprite_row_05, >aerial_sprite_row_06, >aerial_sprite_row_07
    .byte >aerial_sprite_row_08, >aerial_sprite_row_09, >aerial_sprite_row_10, >aerial_sprite_row_11
    .byte >aerial_sprite_row_12, >aerial_sprite_row_13, >aerial_sprite_row_14, >aerial_sprite_row_15
    .byte >aerial_sprite_row_16, >aerial_sprite_row_17, >aerial_sprite_row_18, >aerial_sprite_row_19
    .byte >aerial_sprite_row_20, >aerial_sprite_row_21, >aerial_sprite_row_22, >aerial_sprite_row_23
    .byte >aerial_sprite_row_24, >aerial_sprite_row_25, >aerial_sprite_row_26, >aerial_sprite_row_27
    .byte >aerial_sprite_row_28, >aerial_sprite_row_29, >aerial_sprite_row_30, >aerial_sprite_row_31
    .byte >aerial_sprite_row_32, >aerial_sprite_row_33, >aerial_sprite_row_34, >aerial_sprite_row_35
    .byte >aerial_sprite_row_36, >aerial_sprite_row_37, >aerial_sprite_row_38, >aerial_sprite_row_39
    .byte >aerial_sprite_row_40, >aerial_sprite_row_41, >aerial_sprite_row_42, >aerial_sprite_row_43
    .byte >aerial_sprite_row_44, >aerial_sprite_row_45, >aerial_sprite_row_46, >aerial_sprite_row_47
    .byte >aerial_sprite_row_48, >aerial_sprite_row_49, >aerial_sprite_row_50, >aerial_sprite_row_51
    .byte >aerial_sprite_row_52, >aerial_sprite_row_53, >aerial_sprite_row_54, >aerial_sprite_row_55
    .byte >aerial_sprite_row_56, >aerial_sprite_row_57, >aerial_sprite_row_58, >aerial_sprite_row_59
    .byte >aerial_sprite_row_60, >aerial_sprite_row_61, >aerial_sprite_row_62, >aerial_sprite_row_63
    .byte >aerial_sprite_row_64, >aerial_sprite_row_65, >aerial_sprite_row_66, >aerial_sprite_row_67
    .byte >aerial_sprite_row_68, >aerial_sprite_row_69, >aerial_sprite_row_70, >aerial_sprite_row_71
    .byte >aerial_sprite_row_72, >aerial_sprite_row_73, >aerial_sprite_row_74, >aerial_sprite_row_75
    .byte >aerial_sprite_row_76, >aerial_sprite_row_77, >aerial_sprite_row_78, >aerial_sprite_row_79
    .byte >aerial_sprite_row_80, >aerial_sprite_row_81, >aerial_sprite_row_82, >aerial_sprite_row_83
    .byte >aerial_sprite_row_84, >aerial_sprite_row_85, >aerial_sprite_row_86, >aerial_sprite_row_87
    .byte >aerial_sprite_row_88, >aerial_sprite_row_89, >aerial_sprite_row_90, >aerial_sprite_row_91
    .byte >aerial_sprite_row_92, >aerial_sprite_row_93, >aerial_sprite_row_94, >aerial_sprite_row_95
    .byte >aerial_sprite_row_96, >aerial_sprite_row_97, >aerial_sprite_row_98, >aerial_sprite_row_99
    .byte >aerial_sprite_row_100, >aerial_sprite_row_101, >aerial_sprite_row_102, >aerial_sprite_row_103
    .byte >aerial_sprite_row_104, >aerial_sprite_row_105, >aerial_sprite_row_106, >aerial_sprite_row_107
    .byte >aerial_sprite_row_108, >aerial_sprite_row_109, >aerial_sprite_row_110, >aerial_sprite_row_111
    .byte >aerial_sprite_row_112, >aerial_sprite_row_113, >aerial_sprite_row_114, >aerial_sprite_row_115
    .byte >aerial_sprite_row_116, >aerial_sprite_row_117, >aerial_sprite_row_118, >aerial_sprite_row_119
    .byte >aerial_sprite_row_120, >aerial_sprite_row_121, >aerial_sprite_row_122, >aerial_sprite_row_123
    .byte >aerial_sprite_row_124, >aerial_sprite_row_125, >aerial_sprite_row_126, >aerial_sprite_row_127

aerial_sprite_row_00:
    sprite_row_end

aerial_sprite_row_01:
    sprite_row_end

aerial_sprite_row_02:
    sprite_row_end

aerial_sprite_row_03:
    sprite_row_end

aerial_sprite_row_04:
    sprite_row_end

aerial_sprite_row_05:
    sprite_row_end

aerial_sprite_row_06:
    sprite_row_end

aerial_sprite_row_07:
    sprite_row_end

aerial_sprite_row_08:
    sprite_row_end

aerial_sprite_row_09:
    sprite_row_end

aerial_sprite_row_10:
    sprite_row_end

aerial_sprite_row_11:
    sprite_row_end

aerial_sprite_row_12:
    sprite_row_end

aerial_sprite_row_13:
    sprite_row_end

aerial_sprite_row_14:
    sprite_row_end

aerial_sprite_row_15:
    sprite_row_end

aerial_sprite_row_16:
    sprite_row_end

aerial_sprite_row_17:
    sprite_row_end

aerial_sprite_row_18:
    sprite_row_end

aerial_sprite_row_19:
    sprite_row_end

aerial_sprite_row_20:
    sprite_row_end

aerial_sprite_row_21:
    sprite_row_end

aerial_sprite_row_22:
    sprite_row_end

aerial_sprite_row_23:
    sprite_row_end

aerial_sprite_row_24:
    sprite_row_end

aerial_sprite_row_25:
    sprite_row_end

aerial_sprite_row_26:
    sprite_row_end

aerial_sprite_row_27:
    sprite_row_end

aerial_sprite_row_28:
    sprite_row_end

aerial_sprite_row_29:
    sprite_row_end

aerial_sprite_row_30:
    sprite_row_end

aerial_sprite_row_31:
    sprite_row_end

aerial_sprite_row_32:
    sprite_row_end

aerial_sprite_row_33:
    sprite_row_end

aerial_sprite_row_34:
    sprite_row_end

aerial_sprite_row_35:
    sprite_row_end

aerial_sprite_row_36:
    sprite_row_end

aerial_sprite_row_37:
    sprite_row_end

aerial_sprite_row_38:
    sprite_row_end

aerial_sprite_row_39:
    sprite_row_end

aerial_sprite_row_40:
    sprite_row_end

aerial_sprite_row_41:
    sprite_row_end

aerial_sprite_row_42:
    sprite_row_end

aerial_sprite_row_43:
    sprite_row_end

aerial_sprite_row_44:
    sprite_row_end

aerial_sprite_row_45:
    sprite_row_end

aerial_sprite_row_46:
    sprite_row_end

aerial_sprite_row_47:
    sprite_row_end

aerial_sprite_row_48:
    sprite_row_end

aerial_sprite_row_49:
    sprite_row_end

aerial_sprite_row_50:
    sprite_row_end

aerial_sprite_row_51:
    sprite_row_end

aerial_sprite_row_52:
    sprite_row_end

aerial_sprite_row_53:
    sprite_row_end

aerial_sprite_row_54:
    sprite_row_end

aerial_sprite_row_55:
    sprite_row_end

aerial_sprite_row_56:
    sprite_row_end

aerial_sprite_row_57:
    sprite_row_end

aerial_sprite_row_58:
    sprite_row_end

aerial_sprite_row_59:
    sprite_row_end

aerial_sprite_row_60:
    sprite_row_end

aerial_sprite_row_61:
    sprite_row_end

aerial_sprite_row_62:
    sprite_row_end

aerial_sprite_row_63:
    sprite_row_end

aerial_sprite_row_64:
    sprite_row_end

aerial_sprite_row_65:
    sprite_row_end

aerial_sprite_row_66:
    sprite_row_end

aerial_sprite_row_67:
    sprite_row_end

aerial_sprite_row_68:
    sprite_row_end

aerial_sprite_row_69:
    sprite_row_end

aerial_sprite_row_70:
    sprite_row_end

aerial_sprite_row_71:
    row_sprite $14, OAM_PAL_1, $00
    row_sprite $0F, OAM_PAL_1, $08
    sprite_row_end

aerial_sprite_row_72:
    row_sprite $10, OAM_PAL_0, $10
    row_sprite $12, OAM_PAL_0, $18
    sprite_row_end

aerial_sprite_row_73:
    sprite_row_end

aerial_sprite_row_74:
    sprite_row_end

aerial_sprite_row_75:
    sprite_row_end

aerial_sprite_row_76:
    sprite_row_end

aerial_sprite_row_77:
    sprite_row_end

aerial_sprite_row_78:
    sprite_row_end

aerial_sprite_row_79:
    row_sprite $05, OAM_PAL_0, $90
    row_sprite $06, OAM_PAL_0, $98
    sprite_row_end

aerial_sprite_row_80:
    row_sprite $07, OAM_PAL_0, $90
    row_sprite $08, OAM_PAL_0, $98
    row_sprite $09, OAM_PAL_0, $A0
    sprite_row_end

aerial_sprite_row_81:
    sprite_row_end

aerial_sprite_row_82:
    sprite_row_end

aerial_sprite_row_83:
    sprite_row_end

aerial_sprite_row_84:
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $77
    sprite_row_end

aerial_sprite_row_85:
    sprite_row_end

aerial_sprite_row_86:
    sprite_row_end

aerial_sprite_row_87:
    sprite_row_end

aerial_sprite_row_88:
    sprite_row_end

aerial_sprite_row_89:
    sprite_row_end

aerial_sprite_row_90:
    row_sprite $0B, OAM_PAL_0, $90
    row_sprite $0C, OAM_PAL_0, $98
    sprite_row_end

aerial_sprite_row_91:
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_H | OAM_FLIP_V, $8F
    row_sprite $0C, OAM_PAL_0 | OAM_FLIP_V, $98
    sprite_row_end

aerial_sprite_row_92:
    row_sprite $0B, OAM_PAL_1 | OAM_FLIP_V, $68
    sprite_row_end

aerial_sprite_row_93:
    row_sprite $0B, OAM_PAL_0, $98
    sprite_row_end

aerial_sprite_row_94:
    sprite_row_end

aerial_sprite_row_95:
    sprite_row_end

aerial_sprite_row_96:
    sprite_row_end

aerial_sprite_row_97:
    sprite_row_end

aerial_sprite_row_98:
    sprite_row_end

aerial_sprite_row_99:
    row_sprite $11, OAM_PAL_0, $80
    row_sprite $14, OAM_PAL_1, $A8
    sprite_row_end

aerial_sprite_row_100:
    row_sprite $0F, OAM_PAL_1, $80
    row_sprite $11, OAM_PAL_0, $80
    sprite_row_end

aerial_sprite_row_101:
    row_sprite $11, OAM_PAL_1, $80
    sprite_row_end

aerial_sprite_row_102:
    sprite_row_end

aerial_sprite_row_103:
    sprite_row_end

aerial_sprite_row_104:
    sprite_row_end

aerial_sprite_row_105:
    sprite_row_end

aerial_sprite_row_106:
    sprite_row_end

aerial_sprite_row_107:
    sprite_row_end

aerial_sprite_row_108:
    sprite_row_end

aerial_sprite_row_109:
    sprite_row_end

aerial_sprite_row_110:
    sprite_row_end

aerial_sprite_row_111:
    sprite_row_end

aerial_sprite_row_112:
    row_sprite $16, OAM_PAL_1, $00
    sprite_row_end

aerial_sprite_row_113:
    sprite_row_end

aerial_sprite_row_114:
    sprite_row_end

aerial_sprite_row_115:
    sprite_row_end

aerial_sprite_row_116:
    sprite_row_end

aerial_sprite_row_117:
    sprite_row_end

aerial_sprite_row_118:
    sprite_row_end

aerial_sprite_row_119:
    sprite_row_end

aerial_sprite_row_120:
    sprite_row_end

aerial_sprite_row_121:
    sprite_row_end

aerial_sprite_row_122:
    sprite_row_end

aerial_sprite_row_123:
    sprite_row_end

aerial_sprite_row_124:
    sprite_row_end

aerial_sprite_row_125:
    sprite_row_end

aerial_sprite_row_126:
    sprite_row_end

aerial_sprite_row_127:
    sprite_row_end

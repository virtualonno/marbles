; Bank 2: NT, attribute and row-sprite sources and pointers.
; NT pointers use parallel low/high arrays. Attribute words select
; eight-byte windows; sprite rows contain (tile, attributes, X)*, 0.

intermediate_nt_rows_lo:  .byte <intermediate_nt_row_00, <intermediate_nt_row_01, <intermediate_nt_row_02, <intermediate_nt_row_03
    .byte <intermediate_nt_row_04, <intermediate_nt_row_05, <intermediate_nt_row_06, <intermediate_nt_row_07
    .byte <intermediate_nt_row_08, <intermediate_nt_row_09, <intermediate_nt_row_10, <intermediate_nt_row_11
    .byte <intermediate_nt_row_12, <intermediate_nt_row_13, <intermediate_nt_row_14, <intermediate_nt_row_15
    .byte <intermediate_nt_row_16, <intermediate_nt_row_17, <intermediate_nt_row_18, <intermediate_nt_row_19
    .byte <intermediate_nt_row_20, <intermediate_nt_row_21, <intermediate_nt_row_22, <intermediate_nt_row_23
    .byte <intermediate_nt_row_24, <intermediate_nt_row_25, <intermediate_nt_row_26, <intermediate_nt_row_27
    .byte <intermediate_nt_row_28, <intermediate_nt_row_29, <intermediate_nt_row_30, <intermediate_nt_row_31
    .byte <intermediate_nt_row_32, <intermediate_nt_row_33, <intermediate_nt_row_34, <intermediate_nt_row_35
    .byte <intermediate_nt_row_36, <intermediate_nt_row_37, <intermediate_nt_row_38, <intermediate_nt_row_39
    .byte <intermediate_nt_row_40, <intermediate_nt_row_41, <intermediate_nt_row_42, <intermediate_nt_row_43
    .byte <intermediate_nt_row_44, <intermediate_nt_row_45, <intermediate_nt_row_46, <intermediate_nt_row_47
    .byte <intermediate_nt_row_48, <intermediate_nt_row_49, <intermediate_nt_row_50, <intermediate_nt_row_51
    .byte <intermediate_nt_row_52, <intermediate_nt_row_53, <intermediate_nt_row_54, <intermediate_nt_row_55
    .byte <intermediate_nt_row_56, <intermediate_nt_row_57, <intermediate_nt_row_58, <intermediate_nt_row_59
    .byte <intermediate_nt_row_60, <intermediate_nt_row_61, <intermediate_nt_row_62, <intermediate_nt_row_63
    .byte <intermediate_nt_row_64, <intermediate_nt_row_65, <intermediate_nt_row_66, <intermediate_nt_row_67
    .byte <intermediate_nt_row_68, <intermediate_nt_row_69, <intermediate_nt_row_70, <intermediate_nt_row_71
    .byte <intermediate_nt_row_72, <intermediate_nt_row_73, <intermediate_nt_row_74, <intermediate_nt_row_75
    .byte <intermediate_nt_row_76, <intermediate_nt_row_77, <intermediate_nt_row_78, <intermediate_nt_row_79
    .byte <intermediate_nt_row_80, <intermediate_nt_row_81, <intermediate_nt_row_82, <intermediate_nt_row_83
    .byte <intermediate_nt_row_84, <intermediate_nt_row_85, <intermediate_nt_row_86, <intermediate_nt_row_87
    .byte <intermediate_nt_row_88, <intermediate_nt_row_89, <intermediate_nt_row_90, <intermediate_nt_row_91
    .byte <intermediate_nt_row_92, <intermediate_nt_row_93, <intermediate_nt_row_94, <intermediate_nt_row_95
    .byte <intermediate_nt_row_96, <intermediate_nt_row_97, <intermediate_nt_row_98, <intermediate_nt_row_99
    .byte <intermediate_nt_row_100, <intermediate_nt_row_101, <intermediate_nt_row_102, <intermediate_nt_row_103
    .byte <intermediate_nt_row_104, <intermediate_nt_row_105, <intermediate_nt_row_106, <intermediate_nt_row_107
    .byte <intermediate_nt_row_108, <intermediate_nt_row_109, <intermediate_nt_row_110, <intermediate_nt_row_111
    .byte <intermediate_nt_row_112, <intermediate_nt_row_113, <intermediate_nt_row_114, <intermediate_nt_row_115
    .byte <intermediate_nt_row_116, <intermediate_nt_row_117, <intermediate_nt_row_118, <intermediate_nt_row_119
    .byte <intermediate_nt_row_120, <intermediate_nt_row_121, <intermediate_nt_row_122, <intermediate_nt_row_123
    .byte <intermediate_nt_row_124, <intermediate_nt_row_125, <intermediate_nt_row_126, <intermediate_nt_row_127
    .byte <intermediate_nt_row_128, <intermediate_nt_row_128, <intermediate_nt_row_128, <intermediate_nt_row_128
    .byte <intermediate_nt_row_128, <intermediate_nt_row_128, <intermediate_nt_row_128, <intermediate_nt_row_128
    .byte <intermediate_nt_row_128

intermediate_nt_rows_hi:  .byte >intermediate_nt_row_00, >intermediate_nt_row_01, >intermediate_nt_row_02, >intermediate_nt_row_03
    .byte >intermediate_nt_row_04, >intermediate_nt_row_05, >intermediate_nt_row_06, >intermediate_nt_row_07
    .byte >intermediate_nt_row_08, >intermediate_nt_row_09, >intermediate_nt_row_10, >intermediate_nt_row_11
    .byte >intermediate_nt_row_12, >intermediate_nt_row_13, >intermediate_nt_row_14, >intermediate_nt_row_15
    .byte >intermediate_nt_row_16, >intermediate_nt_row_17, >intermediate_nt_row_18, >intermediate_nt_row_19
    .byte >intermediate_nt_row_20, >intermediate_nt_row_21, >intermediate_nt_row_22, >intermediate_nt_row_23
    .byte >intermediate_nt_row_24, >intermediate_nt_row_25, >intermediate_nt_row_26, >intermediate_nt_row_27
    .byte >intermediate_nt_row_28, >intermediate_nt_row_29, >intermediate_nt_row_30, >intermediate_nt_row_31
    .byte >intermediate_nt_row_32, >intermediate_nt_row_33, >intermediate_nt_row_34, >intermediate_nt_row_35
    .byte >intermediate_nt_row_36, >intermediate_nt_row_37, >intermediate_nt_row_38, >intermediate_nt_row_39
    .byte >intermediate_nt_row_40, >intermediate_nt_row_41, >intermediate_nt_row_42, >intermediate_nt_row_43
    .byte >intermediate_nt_row_44, >intermediate_nt_row_45, >intermediate_nt_row_46, >intermediate_nt_row_47
    .byte >intermediate_nt_row_48, >intermediate_nt_row_49, >intermediate_nt_row_50, >intermediate_nt_row_51
    .byte >intermediate_nt_row_52, >intermediate_nt_row_53, >intermediate_nt_row_54, >intermediate_nt_row_55
    .byte >intermediate_nt_row_56, >intermediate_nt_row_57, >intermediate_nt_row_58, >intermediate_nt_row_59
    .byte >intermediate_nt_row_60, >intermediate_nt_row_61, >intermediate_nt_row_62, >intermediate_nt_row_63
    .byte >intermediate_nt_row_64, >intermediate_nt_row_65, >intermediate_nt_row_66, >intermediate_nt_row_67
    .byte >intermediate_nt_row_68, >intermediate_nt_row_69, >intermediate_nt_row_70, >intermediate_nt_row_71
    .byte >intermediate_nt_row_72, >intermediate_nt_row_73, >intermediate_nt_row_74, >intermediate_nt_row_75
    .byte >intermediate_nt_row_76, >intermediate_nt_row_77, >intermediate_nt_row_78, >intermediate_nt_row_79
    .byte >intermediate_nt_row_80, >intermediate_nt_row_81, >intermediate_nt_row_82, >intermediate_nt_row_83
    .byte >intermediate_nt_row_84, >intermediate_nt_row_85, >intermediate_nt_row_86, >intermediate_nt_row_87
    .byte >intermediate_nt_row_88, >intermediate_nt_row_89, >intermediate_nt_row_90, >intermediate_nt_row_91
    .byte >intermediate_nt_row_92, >intermediate_nt_row_93, >intermediate_nt_row_94, >intermediate_nt_row_95
    .byte >intermediate_nt_row_96, >intermediate_nt_row_97, >intermediate_nt_row_98, >intermediate_nt_row_99
    .byte >intermediate_nt_row_100, >intermediate_nt_row_101, >intermediate_nt_row_102, >intermediate_nt_row_103
    .byte >intermediate_nt_row_104, >intermediate_nt_row_105, >intermediate_nt_row_106, >intermediate_nt_row_107
    .byte >intermediate_nt_row_108, >intermediate_nt_row_109, >intermediate_nt_row_110, >intermediate_nt_row_111
    .byte >intermediate_nt_row_112, >intermediate_nt_row_113, >intermediate_nt_row_114, >intermediate_nt_row_115
    .byte >intermediate_nt_row_116, >intermediate_nt_row_117, >intermediate_nt_row_118, >intermediate_nt_row_119
    .byte >intermediate_nt_row_120, >intermediate_nt_row_121, >intermediate_nt_row_122, >intermediate_nt_row_123
    .byte >intermediate_nt_row_124, >intermediate_nt_row_125, >intermediate_nt_row_126, >intermediate_nt_row_127
    .byte >intermediate_nt_row_128, >intermediate_nt_row_128, >intermediate_nt_row_128, >intermediate_nt_row_128
    .byte >intermediate_nt_row_128, >intermediate_nt_row_128, >intermediate_nt_row_128, >intermediate_nt_row_128
    .byte >intermediate_nt_row_128

intermediate_nt_row_00:
    row_begin
    row_lit $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    row_lit $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    row_end

intermediate_nt_row_01:
    row_begin
    row_lit $00, $00, $04, $B2
    row_blank 12
    row_blank 12
    row_lit $04, $B2, $00, $00
    row_end

intermediate_nt_row_02:
    row_begin
    row_lit $04, $82, $16, $17, $B1, $B2
    row_blank 10
    row_blank 10
    row_lit $04, $82, $16, $17, $B1, $B2
    row_end

intermediate_nt_row_03:
    row_begin
    row_alt16 6
    row_lit $B3
    row_blank 9
    row_blank 9
    row_lit $B4
    row_alt16 6
    row_end

intermediate_nt_row_04:
    row_begin
    row_lit $6B, $6C
    row_alt16 4
    row_lit $B6, $B7
    row_blank 8
    row_blank 8
    row_lit $B5, $B8
    row_alt16 4
    row_lit $0C, $0D
    row_end

intermediate_nt_row_05:
    row_begin
    row_lit $6D, $6E, $6F, $70, $71, $4E, $0A, $B9, $BB
    row_blank 14
    row_lit $BD, $BA, $03, $8F
    row_ascending 5, $90
    row_end

intermediate_nt_row_06:
    row_begin
    row_lit $00
    row_ascending 6, $72
    row_lit $C5, $BC
    row_blank 6
    row_lit $04, $B2
    row_blank 6
    row_lit $BE, $BF, $FE, $95, $96, $98, $99, $9A, $00
    row_end

intermediate_nt_row_07:
    row_begin
    row_lit $00, $89, $79, $7A, $7A, $7B, $7C, $C7, $C8, $C9
    row_blank 3
    row_lit $04, $82, $16, $17, $B1, $B2
    row_blank 3
    row_lit $CA, $CB, $CC, $9F, $A0, $A1, $A2, $A3, $C0, $00
    row_end

intermediate_nt_row_08:
    row_begin
    row_lit $00, $7D, $7E, $7A, $7A, $00, $7F, $80, $CD, $D6, $B7, $00, $D4
    row_alt16 6
    row_lit $D5, $00, $B5, $CF, $D0, $C1, $C2, $00, $87, $C3, $C4, $01, $00
    row_end

intermediate_nt_row_09:
    row_begin
    row_lit $00, $81, $84, $7A, $7A, $00, $00, $85, $86, $D2, $CE, $B2, $20, $9B, $9C, $16
    row_lit $17, $9D, $9E, $C6, $04, $D1, $D3, $02, $06, $00, $00, $87, $07, $08, $09, $00
    row_end

intermediate_nt_row_10:
    row_begin
    row_lit $00, $87, $87, $7A, $7A, $00, $00, $88, $E1, $16, $17, $D7, $83, $78, $20, $E7
    row_lit $E8, $C6, $A4, $A5, $DC, $16, $17, $B1, $0B, $00, $00, $87, $87, $7A, $7A, $00
    row_end

intermediate_nt_row_11:
    row_begin
    row_lit $00, $87, $87, $7A, $7A, $04, $82, $16, $17, $9D, $9E, $C6, $16, $DA, $DB, $16
    row_lit $17, $D8, $D9, $17, $20, $9B, $9C, $16, $17, $B1, $B2, $87, $87, $7A, $7A, $00
    row_end

intermediate_nt_row_12:
    row_begin
    row_lit $00, $87, $87, $8A, $8B, $16, $17, $9D, $9E, $C6, $A4, $DD, $E2
    row_alt16 6
    row_lit $DE, $DF, $78, $20, $9B, $9C, $16, $17, $83, $0E, $7A, $7A, $00
    row_end

intermediate_nt_row_13:
    row_begin
    row_lit $00, $8C, $8D, $16, $17, $9D, $9E, $C6, $A4, $DD, $E2
    row_alt16 10
    row_lit $DE, $DF, $78, $20, $9B, $9C, $16, $17, $0F, $10, $00
    row_end

intermediate_nt_row_14:
    row_begin
    row_lit $82, $16, $17, $9D, $9E, $C6, $A4, $DD, $E2
    row_alt16 14
    row_lit $DE, $DF, $78, $20, $9B, $9C, $16, $17, $B1
    row_end

intermediate_nt_row_15:
    row_begin
    row_lit $17, $9D, $9E, $C6, $A4, $DD, $E2, $16, $17, $9D, $9C
    row_alt16 10
    row_lit $9D, $9C, $16, $17, $DE, $DF, $78, $20, $9B, $9C, $16
    row_end

intermediate_nt_row_16:
    row_begin
    row_lit $17, $E3, $E5, $A5, $16, $9B, $9C, $9D, $9E, $C6, $20, $9B, $9C
    row_alt16 6
    row_lit $9D, $9E, $C6, $20, $9B, $9C, $9D, $9E, $17, $83, $E6, $E1, $16
    row_end

intermediate_nt_row_17:
    row_begin
    row_lit $17, $16, $17, $DE, $D9, $78, $20, $C6, $A4, $DD, $DF, $78, $20, $9B, $9C, $16
    row_lit $17, $9D, $9E, $C6, $A4, $DD, $DF, $78, $20, $C6, $A4, $DA, $E2, $16, $17, $16
    row_end

intermediate_nt_row_18:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $DE, $DF, $DD, $E2, $16, $17, $D7, $83, $78, $20, $E7, $E8, $C6, $A4, $A5, $F0
    row_lit $16, $17, $DE, $DF, $DD, $E2
    row_alt16 5
    row_end

intermediate_nt_row_19:
    row_begin
    row_lit $17
    row_alt16 8
    row_lit $9D, $9E, $C6, $16, $DA, $DB, $16, $17, $D8, $D9, $17, $20, $9B, $9C
    row_alt16 9
    row_end

intermediate_nt_row_20:
    row_begin
    row_lit $17
    row_alt16 6
    row_lit $9D, $9E, $C6, $A4, $DD, $E2
    row_alt16 6
    row_lit $DE, $DF, $78, $20, $9B, $9C
    row_alt16 7
    row_end

intermediate_nt_row_21:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $9D, $9E, $C6, $A4, $DD, $E2
    row_alt16 10
    row_lit $DE, $DF, $78, $20, $9B, $9C
    row_alt16 5
    row_end

intermediate_nt_row_22:
    row_begin
    row_lit $17, $16, $17, $9D, $9E, $C6, $A4, $DD, $E2
    row_alt16 6
    row_lit $9D, $9C
    row_alt16 6
    row_lit $DE, $DF, $78, $20, $9B, $9C
    row_alt16 3
    row_end

intermediate_nt_row_23:
    row_begin
    row_lit $17, $9D, $9E, $C6, $A4, $DD, $E2
    row_alt16 6
    row_lit $9D, $9E, $C6, $24, $9B, $9C
    row_alt16 6
    row_lit $DE, $DF, $78, $20, $9B, $9C, $16
    row_end

intermediate_nt_row_24:
    row_begin
    row_lit $17, $E3, $E5, $A5, $16, $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $C6, $30, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $17, $83, $E6, $E1, $16
    row_end

intermediate_nt_row_25:
    row_begin
    row_lit $17, $9D, $9E, $17, $16, $E6, $E1, $16, $17, $9D, $9E
    row_repeat 5, $C6
    row_lit $97, $24
    row_fill20 3
    row_lit $9B, $9C, $16, $17, $E3, $E5, $17, $16, $9B, $9C, $16
    row_end

intermediate_nt_row_26:
    row_begin
    row_lit $17, $E3, $E4, $17, $16, $9B, $9C, $9D, $9E
    row_repeat 7, $C6
    row_lit $97, $30
    row_fill20 5
    row_lit $9B, $9C, $9D, $9E, $17, $16, $E6, $E1, $16
    row_end

intermediate_nt_row_27:
    row_begin
    row_lit $17, $16, $17, $DE, $D9, $F2, $20
    row_repeat 9, $C6
    row_lit $97, $97, $24
    row_fill20 6
    row_lit $C6, $F1, $DA, $E2
    row_alt16 3
    row_end

intermediate_nt_row_28:
    row_begin
    row_lit $17, $16, $17, $9D, $9E, $F3, $FB
    row_repeat 9, $C6
    row_lit $97, $97, $30
    row_fill20 6
    row_lit $C6, $F6, $9B, $9C
    row_alt16 3
    row_end

intermediate_nt_row_29:
    row_begin
    row_lit $17, $9D, $9E, $C6, $C6, $C8, $F4
    row_repeat 7, $C6
    row_lit $A4, $A5, $EC, $ED, $97, $24
    row_fill20 5
    row_lit $F7, $CB, $20, $20, $9B, $9C, $16
    row_end

intermediate_nt_row_30:
    row_begin
    row_lit $9E
    row_repeat 4, $C6
    row_lit $CD, $F5, $FA
    row_repeat 4, $C6
    row_lit $A4, $A5
    row_alt16 4
    row_lit $EC, $ED
    row_fill20 4
    row_lit $F9, $F8, $D0
    row_fill20 4
    row_lit $9B
    row_end

intermediate_nt_row_31:
    row_begin
    row_repeat 5, $C6
    row_lit $AC, $C5, $F3
    row_repeat 4, $C6
    row_lit $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $24
    row_fill20 3
    row_lit $FD, $BF, $11
    row_fill20 5
    row_end

intermediate_nt_row_32:
    row_begin
    row_repeat 5, $C6
    row_lit $A6, $C7, $C8, $F4, $C6, $C6, $C6, $EE, $EF
    row_ascending 4, $9B
    row_lit $C6, $C6, $30, $20, $20, $A7, $CB, $CC, $A8, $24
    row_fill20 4
    row_end

intermediate_nt_row_33:
    row_begin
    row_repeat 5, $C6
    row_lit $97, $A9, $CD, $F5, $FA, $C6, $C6, $97, $97, $EA, $E1, $E3, $E4, $C6, $C6, $97
    row_lit $24, $F9, $F8, $D0, $AA, $C6, $30
    row_fill20 4
    row_end

intermediate_nt_row_34:
    row_begin
    row_repeat 5, $C6
    row_lit $97, $AB, $AC, $C5, $F3, $C6, $C6, $EA, $EB
    row_alt16 4
    row_lit $E3, $E4, $97, $97, $FD, $BF, $11, $FC, $C6, $97, $24
    row_fill20 3
    row_end

intermediate_nt_row_35:
    row_begin
    row_repeat 4, $C6
    row_lit $A4, $ED, $97, $A6, $C7, $C8, $F4, $C6, $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $97, $AE, $CB, $CC, $A8, $C6, $A4, $ED, $30
    row_fill20 3
    row_end

intermediate_nt_row_36:
    row_begin
    row_lit $C6, $C6, $A4, $A5, $16, $17, $EC, $ED, $A9, $CD, $D6, $E4, $EE, $EF, $9B, $9C
    row_lit $9D, $9E, $C6, $C6, $EA, $AD, $D0, $AA, $A4, $A5, $16, $17, $EC, $78, $20, $20
    row_end

intermediate_nt_row_37:
    row_begin
    row_lit $A4, $A5, $16, $17
    row_alt16 4
    row_lit $AF, $8E, $16, $17
    row_ascending 4, $EC
    row_lit $C6, $C6, $A4, $A5, $16, $17, $12, $B0
    row_alt16 6
    row_lit $83, $78
    row_end

intermediate_nt_row_38:
    row_begin
    row_alt16 12
    row_lit $9D, $9E, $97, $97, $C6, $C6, $9B, $9C
    row_alt16 12
    row_end

intermediate_nt_row_39:
    row_begin
    row_alt16 10
    row_lit $9D, $9E, $C6, $C6, $EA, $EB, $E3, $E4, $EE, $EF, $9B, $9C
    row_alt16 10
    row_end

intermediate_nt_row_40:
    row_begin
    row_lit $9B, $9C
    row_alt16 6
    row_lit $9D, $9E, $C6, $C6, $A4, $A5
    row_alt16 4
    row_ascending 4, $EC
    row_lit $9B, $9C
    row_alt16 6
    row_lit $9D, $9E
    row_end

intermediate_nt_row_41:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 4
    row_lit $E3, $E4, $C6, $C6, $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $97, $97, $EA, $E1
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6
    row_end

intermediate_nt_row_42:
    row_begin
    row_lit $61
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_lit $E3, $E4, $EE, $EF, $9B, $9C, $9D, $9E, $C6, $C6, $EA, $EB
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $C6, $3F
    row_end

intermediate_nt_row_43:
    row_begin
    row_lit $63, $60, $61
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $C6, $C6, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $C6, $3F, $40, $41
    row_end

intermediate_nt_row_44:
    row_begin
    row_lit $63, $62, $63, $60, $61
    row_fill20 3
    row_lit $9B, $9C, $16, $17, $16, $17, $EC, $ED, $C6, $C6, $9B, $9C
    row_alt16 4
    row_lit $E3, $E4, $C6, $3F, $40, $41, $C6, $41
    row_end

intermediate_nt_row_45:
    row_begin
    row_lit $63, $62, $63, $62, $63, $60, $61
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_lit $E3, $E4, $EE, $EF, $9B, $9C
    row_alt16 4
    row_lit $44, $46, $C6, $41, $C6, $41
    row_end

intermediate_nt_row_46:
    row_begin
    row_lit $63, $62, $63, $62, $63, $62, $63, $60, $61
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $9B, $9C
    row_alt16 4
    row_lit $E3, $46, $C6, $41
    row_end

intermediate_nt_row_47:
    row_begin
    row_lit $65, $62, $63, $62, $63, $62, $63, $62, $63, $60, $61
    row_fill20 3
    row_lit $E7, $17
    row_alt16 4
    row_lit $66, $97, $EE, $EF, $E7, $17
    row_alt16 4
    row_lit $45, $42
    row_end

intermediate_nt_row_48:
    row_begin
    row_lit $20, $64, $65, $62, $63, $62, $63, $62, $63, $62, $63, $60, $67, $E1
    row_alt16 4
    row_lit $9D, $9E, $C6, $97, $EA, $EB
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6
    row_end

intermediate_nt_row_49:
    row_begin
    row_fill20 3
    row_lit $64, $65, $62, $63, $62, $63, $62, $69, $68
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $A4, $EB
    row_alt16 4
    row_lit $9D, $9E
    row_repeat 4, $C6
    row_end

intermediate_nt_row_50:
    row_begin
    row_fill20 5
    row_lit $64, $65, $62, $69, $68
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $3F, $40, $C6, $C6
    row_end

intermediate_nt_row_51:
    row_begin
    row_fill20 6
    row_lit $E0, $6A
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $3F, $40, $41, $C6, $C6, $C6
    row_end

intermediate_nt_row_52:
    row_begin
    row_fill20 4
    row_lit $E0, $E1
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $3F, $40, $41, $C6, $41, $C6, $C6, $C6
    row_end

intermediate_nt_row_53:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $E3, $E4, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $3F, $40, $41, $C6, $41, $C6, $41, $C6, $C6, $C6
    row_end

intermediate_nt_row_54:
    row_begin
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 8
    row_lit $9D, $9E, $C6, $C6, $3F, $40, $41, $C6, $41, $C6, $41, $C6, $41, $C6, $C6, $C6
    row_end

intermediate_nt_row_55:
    row_begin
    row_fill20 8
    row_lit $E7, $17
    row_alt16 6
    row_lit $E3, $E4, $3F, $40, $41, $C6, $41, $C6, $41, $C6, $41, $C6, $42, $43, $C6, $C6
    row_end

intermediate_nt_row_56:
    row_begin
    row_fill20 5
    row_lit $60, $67, $E1
    row_alt16 10
    row_lit $49, $E4, $41, $C6, $41, $C6, $41, $C6, $42, $43, $C6, $C6, $C6, $C6
    row_end

intermediate_nt_row_57:
    row_begin
    row_fill20 4
    row_lit $E0, $68
    row_alt16 6
    row_lit $4B, $4C
    row_alt16 6
    row_lit $49, $E4, $41, $C6, $42, $43
    row_repeat 6, $C6
    row_end

intermediate_nt_row_58:
    row_begin
    row_lit $20, $20, $E0, $E1
    row_alt16 6
    row_lit $4B, $4D, $17, $4F, $50, $4C
    row_alt16 6
    row_lit $47, $48
    row_repeat 8, $C6
    row_end

intermediate_nt_row_59:
    row_begin
    row_lit $E0, $E1
    row_alt16 8
    row_lit $38
    row_alt16 4
    row_lit $4F, $50, $4C
    row_alt16 6
    row_lit $E3, $E4
    row_repeat 6, $C6
    row_end

intermediate_nt_row_60:
    row_begin
    row_alt16 10
    row_lit $38
    row_alt16 4
    row_lit $33, $34, $52
    row_alt16 6
    row_lit $9D, $9E
    row_repeat 6, $C6
    row_end

intermediate_nt_row_61:
    row_begin
    row_lit $9B, $9C
    row_alt16 8
    row_lit $36, $19, $15, $33, $34, $37, $35, $8E
    row_alt16 5
    row_lit $E8
    row_repeat 8, $C6
    row_end

intermediate_nt_row_62:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 6
    row_lit $12, $13, $36, $37, $35, $8E
    row_alt16 8
    row_lit $E3, $E4
    row_repeat 6, $C6
    row_end

intermediate_nt_row_63:
    row_begin
    row_lit $61
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 6
    row_lit $12, $8E
    row_alt16 12
    row_lit $E3, $E4
    row_repeat 4, $C6
    row_end

intermediate_nt_row_64:
    row_begin
    row_lit $63, $60, $61
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 12
    row_lit $4B, $4C
    row_alt16 6
    row_lit $E3, $E4, $C6, $C6
    row_end

intermediate_nt_row_65:
    row_begin
    row_lit $63, $62, $63, $60, $61
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 8
    row_lit $4B, $4D, $17, $4F, $50, $4C
    row_alt16 6
    row_lit $E3, $E4
    row_end

intermediate_nt_row_66:
    row_begin
    row_lit $63, $62, $63, $62, $63, $60, $61
    row_fill20 3
    row_lit $E7, $17
    row_alt16 4
    row_lit $4B, $4D, $17
    row_alt16 4
    row_lit $51
    row_alt16 8
    row_end

intermediate_nt_row_67:
    row_begin
    row_lit $63, $62, $63, $62, $63, $62, $63, $60, $67, $E1
    row_alt16 6
    row_lit $53, $19, $15
    row_alt16 3
    row_lit $17, $51
    row_alt16 8
    row_end

intermediate_nt_row_68:
    row_begin
    row_lit $65, $62, $63, $62, $63, $62, $63, $62, $9B, $9C
    row_alt16 6
    row_lit $12, $13, $36, $19, $15, $33, $34, $52
    row_alt16 8
    row_end

intermediate_nt_row_69:
    row_begin
    row_lit $20, $64, $65, $62, $63, $62, $63, $62, $20, $20, $9B, $9C
    row_alt16 6
    row_lit $12, $13, $36, $37, $35, $8E
    row_alt16 6
    row_lit $9D, $9E
    row_end

intermediate_nt_row_70:
    row_begin
    row_fill20 3
    row_lit $64, $65, $62, $63, $62
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 6
    row_lit $12, $8E
    row_alt16 6
    row_lit $9D, $9E, $C6, $C6
    row_end

intermediate_nt_row_71:
    row_begin
    row_fill20 5
    row_lit $64, $65, $62, $20, $60, $61
    row_fill20 3
    row_lit $E7, $17
    row_alt16 10
    row_lit $9D, $9E, $C6, $C6, $3F, $40
    row_end

intermediate_nt_row_72:
    row_begin
    row_fill20 7
    row_lit $64, $20, $62, $63, $60, $67, $E1
    row_alt16 10
    row_lit $9D, $9E, $C6, $C6, $3F, $40, $41, $C6
    row_end

intermediate_nt_row_73:
    row_begin
    row_fill20 9
    row_lit $62, $63, $62, $9B, $9C
    row_alt16 3
    row_lit $14, $18, $15
    row_alt16 4
    row_lit $E3, $E4, $3F, $40, $41, $C6, $41, $C6
    row_end

intermediate_nt_row_74:
    row_begin
    row_fill20 9
    row_lit $62, $63, $62, $20, $20, $9B, $1D, $1A, $1B, $1C, $1C, $18, $15
    row_alt16 4
    row_lit $49, $E4, $41, $C6, $41, $C6
    row_end

intermediate_nt_row_75:
    row_begin
    row_fill20 9
    row_lit $62, $63, $62
    row_fill20 3
    row_lit $1E, $1F, $21, $1C, $1C, $22, $2A
    row_alt16 4
    row_lit $9D, $9E, $41, $C6, $41, $C6
    row_end

intermediate_nt_row_76:
    row_begin
    row_fill20 9
    row_lit $64, $65, $62
    row_fill20 3
    row_lit $C6, $23, $25, $26, $27
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $41, $C6, $42, $43
    row_end

intermediate_nt_row_77:
    row_begin
    row_fill20 11
    row_lit $64
    row_fill20 3
    row_lit $C6, $C6, $28, $29, $20, $9B, $9C, $9D, $9E
    row_repeat 4, $C6
    row_lit $42, $43, $C6, $C6
    row_end

intermediate_nt_row_78:
    row_begin
    row_fill20 15
    row_lit $C6, $C6, $28, $29, $20, $20, $20, $C6, $C6, $C6, $3F, $40
    row_repeat 5, $C6
    row_end

intermediate_nt_row_79:
    row_begin
    row_lit $E0, $78
    row_fill20 13
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_lit $C6, $3F, $40, $41
    row_repeat 6, $C6
    row_end

intermediate_nt_row_80:
    row_begin
    row_lit $16, $17, $83, $78
    row_fill20 11
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_lit $C6, $41, $C6, $41
    row_repeat 6, $C6
    row_end

intermediate_nt_row_81:
    row_begin
    row_alt16 4
    row_lit $83, $78
    row_fill20 9
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_lit $C6, $41, $C6, $41
    row_repeat 6, $C6
    row_end

intermediate_nt_row_82:
    row_begin
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill20 7
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_lit $C6, $41, $C6, $41
    row_repeat 6, $C6
    row_end

intermediate_nt_row_83:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 4
    row_fill20 7
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_lit $C6, $41, $C6, $42, $43
    row_repeat 5, $C6
    row_end

intermediate_nt_row_84:
    row_begin
    row_lit $78
    row_fill20 3
    row_lit $9B, $9C, $16, $17
    row_fill20 7
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_lit $C6, $42, $43
    row_repeat 7, $C6
    row_end

intermediate_nt_row_85:
    row_begin
    row_lit $17, $83, $78
    row_fill20 3
    row_lit $9B, $9C
    row_fill20 7
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_repeat 10, $C6
    row_end

intermediate_nt_row_86:
    row_begin
    row_lit $17, $16, $17, $83, $78
    row_fill20 10
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_repeat 10, $C6
    row_end

intermediate_nt_row_87:
    row_begin
    row_lit $17, $16, $17, $2B, $2C, $2D, $2D, $2D, $2E, $2F, $83, $05
    row_fill20 3
    row_lit $C6, $C6, $28, $29
    row_fill20 3
    row_repeat 8, $C6
    row_lit $A4, $A5
    row_end

intermediate_nt_row_88:
    row_begin
    row_lit $17, $33, $31
    row_repeat 4, $32
    row_lit $39, $16, $17, $16, $54
    row_fill20 3
    row_lit $C6, $57, $58, $29
    row_fill20 3
    row_repeat 6, $C6
    row_lit $A4, $A5, $16, $17
    row_end

intermediate_nt_row_89:
    row_begin
    row_lit $34, $37, $3A, $3B
    row_fill20 4
    row_lit $9B, $9C, $16, $54
    row_fill20 3
    row_lit $C6, $5A, $5B, $5C
    row_fill20 3
    row_repeat 6, $C6
    row_alt16 4
    row_end

intermediate_nt_row_90:
    row_begin
    row_lit $3C, $3D, $37, $3A, $3B
    row_fill20 5
    row_lit $9B, $55
    row_fill20 3
    row_lit $C6, $5D, $56, $59
    row_fill20 3
    row_repeat 6, $C6
    row_alt16 4
    row_end

intermediate_nt_row_91:
    row_begin
    row_lit $3E, $3C, $3D, $37, $3A, $3B
    row_fill20 4
    row_lit $E0, $E1, $83, $78, $20, $C6, $A4, $A5, $E3
    row_fill20 3
    row_repeat 6, $C6
    row_alt16 4
    row_end

intermediate_nt_row_92:
    row_begin
    row_lit $20, $3E, $3C, $3D, $37, $3A, $3B
    row_fill20 3
    row_lit $9B, $9C, $16, $17, $83, $A5
    row_alt16 3
    row_fill20 3
    row_repeat 6, $C6
    row_alt16 4
    row_end

intermediate_nt_row_93:
    row_begin
    row_lit $20, $20, $3E, $3C, $3D, $37, $4A, $78
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 5
    row_fill20 3
    row_repeat 4, $C6
    row_lit $A4, $A5
    row_alt16 4
    row_end

intermediate_nt_row_94:
    row_begin
    row_fill20 3
    row_lit $3E, $35, $8E, $16, $17, $83, $78
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 3
    row_lit $78, $20, $20, $C6, $C6, $A4, $A5
    row_alt16 6
    row_end

intermediate_nt_row_95:
    row_begin
    row_lit $20, $20, $E0, $E1, $16, $17, $16, $17, $9D, $9E
    row_fill20 6
    row_lit $9B, $9C, $16, $17, $83, $78, $A4, $A5
    row_alt16 8
    row_end

intermediate_nt_row_96:
    row_begin
    row_lit $E0, $E1
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 12
    row_end

intermediate_nt_row_97:
    row_begin
    row_alt16 4
    row_lit $9D, $9E, $C6, $C6, $A4, $03, $04, $78
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 10
    row_end

intermediate_nt_row_98:
    row_begin
    row_alt16 3
    row_lit $E8, $C6, $C6, $A4, $03
    row_repeat 4, $1A
    row_lit $04, $78
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 8
    row_end

intermediate_nt_row_99:
    row_begin
    row_alt16 4
    row_lit $E9, $C6, $9B, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 6
    row_end

intermediate_nt_row_100:
    row_begin
    row_alt16 3
    row_lit $E8, $C6, $C6, $EE, $20, $9B, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 4
    row_end

intermediate_nt_row_101:
    row_begin
    row_lit $9B, $9C, $16, $17, $E3, $E4, $97, $EF, $20, $20, $9B, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_fill20 8
    row_lit $9B, $9C, $16, $17
    row_end

intermediate_nt_row_102:
    row_begin
    row_lit $20, $20, $9B, $9C, $16, $17, $EC, $ED, $20, $20, $E0, $E1, $16, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_fill20 8
    row_lit $9B, $9C
    row_end

intermediate_nt_row_103:
    row_begin
    row_fill20 4
    row_lit $9B, $9C, $16, $17, $83, $E1, $16, $17, $9D, $9E, $5E, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_fill20 8
    row_end

intermediate_nt_row_104:
    row_begin
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 3
    row_lit $E8, $C6, $C6, $30, $20, $9B, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_fill20 6
    row_end

intermediate_nt_row_105:
    row_begin
    row_fill20 8
    row_lit $9B, $9C, $16, $17, $E3, $E4, $97, $EE, $20, $20, $9B, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_fill20 4
    row_end

intermediate_nt_row_106:
    row_begin
    row_fill20 5
    row_lit $01, $02
    row_fill20 3
    row_lit $9B, $9C, $16, $17, $EC, $ED
    row_fill20 3
    row_lit $01, $CA, $44
    row_repeat 6, $1A
    row_lit $04, $78, $20, $20
    row_end

intermediate_nt_row_107:
    row_begin
    row_fill20 4
    row_lit $01, $66, $81
    row_fill20 3
    row_lit $E0, $E1, $16, $17, $9D, $9E, $20, $20, $01, $66, $81, $20, $9B, $44
    row_repeat 6, $1A
    row_lit $04, $78
    row_end

intermediate_nt_row_108:
    row_begin
    row_fill20 3
    row_lit $A7, $FE, $81, $C6, $20, $E0, $E1, $16, $17, $9D, $9E, $C6, $C6, $20, $A7, $FE
    row_lit $81, $C6, $20, $E0, $E1, $16, $44
    row_repeat 4, $1A
    row_lit $46, $9E
    row_end

intermediate_nt_row_109:
    row_begin
    row_lit $20, $20, $F9, $F8, $A8, $C6, $AC, $AB, $16, $17, $9D, $9E
    row_repeat 4, $C6
    row_lit $F9, $F8, $A8, $C6, $AC, $AB, $16, $17, $9D, $9E, $5E, $44, $46, $9E, $C6, $C6
    row_end

intermediate_nt_row_110:
    row_begin
    row_lit $20, $20, $FD, $AA, $C6, $AC, $AE, $36, $A6, $9E
    row_repeat 6, $C6
    row_lit $FD, $AA, $C6, $AC, $AE, $36, $A6, $9E, $C6, $C6, $30, $20
    row_repeat 4, $C6
    row_end

intermediate_nt_row_111:
    row_begin
    row_lit $E0, $E1, $4E, $FC, $F1, $AE, $36, $CE, $9A
    row_repeat 5, $C6
    row_lit $A4, $A5, $4E, $FC, $F1, $AE, $36, $CE, $9A, $C6, $C6, $C6, $97, $24
    row_repeat 4, $C6
    row_end

intermediate_nt_row_112:
    row_begin
    row_lit $9B, $9E, $C6, $C6, $F6, $0A, $0B, $9A
    row_repeat 5, $C6
    row_lit $CF, $CA, $9E, $C6, $C6, $F6, $0A, $0B, $9A
    row_repeat 4, $C6
    row_lit $97, $30
    row_repeat 4, $C6
    row_end

intermediate_nt_row_113:
    row_begin
    row_lit $20, $C6, $C6, $F7, $CB, $E2, $0C, $0D
    row_repeat 4, $C6
    row_lit $CF, $66, $81, $C6, $C6, $F7, $CB, $E2, $0C, $0D
    row_repeat 4, $C6
    row_lit $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_114:
    row_begin
    row_lit $20, $C6, $A4, $AD, $D0, $20, $E2, $77, $F4, $C6, $C6, $F7, $FE, $81, $C6, $C6
    row_lit $A4, $AF, $D0, $20, $E2, $77, $F4, $C6, $C6, $C6, $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_115:
    row_begin
    row_lit $20, $C9, $16, $17, $A9, $3B, $20, $E6, $F5, $69, $6A, $6B, $A8, $C6, $AC, $70
    row_lit $16, $17, $A9, $3B, $20, $E6, $F5, $FA, $C6, $C6, $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_116:
    row_begin
    row_lit $20, $20, $9B, $82, $37, $3A, $3B, $20, $80, $6C, $6D, $6E, $C6, $AC, $AE, $36
    row_lit $A6, $82, $37, $3A, $3B, $20, $80, $F3, $C6, $C6, $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_117:
    row_begin
    row_fill20 3
    row_lit $98, $99, $37, $3A, $F2, $EA, $6F, $0E, $0F, $F1, $AE, $36, $CE, $9A, $5F, $99
    row_lit $37, $3A, $F2, $EA, $F0, $E3, $E4, $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_118:
    row_begin
    row_fill20 4
    row_lit $98, $E5, $C5, $FB, $20, $20, $C6, $C6, $F6, $BF, $11, $9A, $C6, $30, $98, $E5
    row_lit $A4, $B2, $20, $20, $9B, $9E, $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_119:
    row_begin
    row_fill20 5
    row_lit $E6, $C7, $C8, $06, $20, $C6, $F7, $CB, $CC, $A8, $C6, $C6, $97, $20, $E6, $9B
    row_lit $9C, $45, $20, $EF, $C6, $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_120:
    row_begin
    row_fill20 6
    row_lit $80, $CD, $EB, $78, $A4, $AF, $D0, $AA, $C6, $C6, $C6, $97, $24
    row_fill20 3
    row_lit $C6, $09, $97, $C6, $97, $97
    row_repeat 4, $C6
    row_end

intermediate_nt_row_121:
    row_begin
    row_fill20 6
    row_lit $EA, $F0
    row_alt16 4
    row_lit $4E, $FC, $C6, $C6, $C6, $97, $30
    row_fill20 3
    row_lit $C6, $07, $08, $A5, $EC, $ED
    row_repeat 4, $C6
    row_end

intermediate_nt_row_122:
    row_begin
    row_fill20 8
    row_ascending 4, $9B
    row_repeat 4, $C6
    row_lit $C6, $97, $97
    row_fill20 3
    row_lit $A4, $8E
    row_alt16 4
    row_lit $E3, $E4, $C6, $C6
    row_end

intermediate_nt_row_123:
    row_begin
    row_fill20 10
    row_repeat 6, $C6
    row_lit $C6, $97, $97, $EE, $20, $20, $9B, $9C
    row_alt16 6
    row_lit $E3, $E4
    row_end

intermediate_nt_row_124:
    row_begin
    row_fill20 10
    row_repeat 6, $C6
    row_lit $C6
    row_fill97 3
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 6
    row_end

intermediate_nt_row_125:
    row_begin
    row_fill20 10
    row_repeat 6, $C6
    row_lit $C6
    row_fill97 3
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 4
    row_end

intermediate_nt_row_126:
    row_begin
    row_fill20 10
    row_repeat 6, $C6
    row_lit $C6
    row_fill97 3
    row_fill20 8
    row_lit $9B, $9C, $16, $17
    row_end

intermediate_nt_row_127:
    row_begin
    row_fill20 10
    row_repeat 6, $C6
    row_lit $C6
    row_fill97 3
    row_fill20 10
    row_lit $9B, $9C
    row_end

intermediate_nt_row_128:
    row_begin
    row_fill20 10
    row_repeat 6, $C6
    row_lit $C6
    row_fill97 3
    row_fill20 12
    row_end

intermediate_attr_rows:  .word intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00
    .word intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00
    .word intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00
    .word intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_00
    .word intermediate_attr_row_00, intermediate_attr_row_00, intermediate_attr_row_18, intermediate_attr_row_18
    .word intermediate_attr_row_18, intermediate_attr_row_21, intermediate_attr_row_21, intermediate_attr_row_23
    .word intermediate_attr_row_24, intermediate_attr_row_25, intermediate_attr_row_26, intermediate_attr_row_27
    .word intermediate_attr_row_28, intermediate_attr_row_29, intermediate_attr_row_30, intermediate_attr_row_30
    .word intermediate_attr_row_30, intermediate_attr_row_30

intermediate_attr_row_00:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

intermediate_attr_row_18:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

intermediate_attr_row_21:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

intermediate_attr_row_23:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 2, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

intermediate_attr_row_24:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 0, 2, 2
    attr_quad 0, 0, 2, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

intermediate_attr_row_25:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 0, 0
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 0, 2, 2
    attr_quad 0, 0, 2, 0

intermediate_attr_row_26:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2

intermediate_attr_row_27:
    attr_quad 2, 2, 2, 2
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 2
    attr_quad 2, 2, 2, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 0, 0
    attr_quad 2, 2, 2, 2

intermediate_attr_row_28:
    attr_quad 2, 0, 0, 0
    attr_quad 3, 3, 0, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 0
    attr_quad 0, 3, 0, 0
    attr_quad 3, 0, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

; 7-byte prefix; remaining 1 byte(s) fall through into intermediate_attr_row_30.
intermediate_attr_row_29:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 2, 2
    attr_quad 2, 2, 2, 2
    .assert intermediate_attr_row_30 - intermediate_attr_row_29 = 7, error, "intermediate_attr_row_29 shares tail with intermediate_attr_row_30"

intermediate_attr_row_30:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

intermediate_sprite_rows_lo:  .byte <intermediate_sprite_row_00, <intermediate_sprite_row_01, <intermediate_sprite_row_02
    .byte <intermediate_sprite_row_03, <intermediate_sprite_row_04, <intermediate_sprite_row_05
    .byte <intermediate_sprite_row_06, <intermediate_sprite_row_07, <intermediate_sprite_row_08
    .byte <intermediate_sprite_row_09, <intermediate_sprite_row_10, <intermediate_sprite_row_11
    .byte <intermediate_sprite_row_12, <intermediate_sprite_row_13, <intermediate_sprite_row_14
    .byte <intermediate_sprite_row_15, <intermediate_sprite_row_16, <intermediate_sprite_row_17
    .byte <intermediate_sprite_row_18, <intermediate_sprite_row_19, <intermediate_sprite_row_20
    .byte <intermediate_sprite_row_21, <intermediate_sprite_row_22, <intermediate_sprite_row_23
    .byte <intermediate_sprite_row_24, <intermediate_sprite_row_25, <intermediate_sprite_row_26
    .byte <intermediate_sprite_row_27, <intermediate_sprite_row_28, <intermediate_sprite_row_29
    .byte <intermediate_sprite_row_30, <intermediate_sprite_row_31, <intermediate_sprite_row_32
    .byte <intermediate_sprite_row_33, <intermediate_sprite_row_34, <intermediate_sprite_row_35
    .byte <intermediate_sprite_row_36, <intermediate_sprite_row_37, <intermediate_sprite_row_38
    .byte <intermediate_sprite_row_39, <intermediate_sprite_row_40, <intermediate_sprite_row_41
    .byte <intermediate_sprite_row_42, <intermediate_sprite_row_43, <intermediate_sprite_row_44
    .byte <intermediate_sprite_row_45, <intermediate_sprite_row_46, <intermediate_sprite_row_47
    .byte <intermediate_sprite_row_48, <intermediate_sprite_row_49, <intermediate_sprite_row_50
    .byte <intermediate_sprite_row_51, <intermediate_sprite_row_52, <intermediate_sprite_row_53
    .byte <intermediate_sprite_row_54, <intermediate_sprite_row_55, <intermediate_sprite_row_56
    .byte <intermediate_sprite_row_57, <intermediate_sprite_row_58, <intermediate_sprite_row_59
    .byte <intermediate_sprite_row_60, <intermediate_sprite_row_61, <intermediate_sprite_row_62
    .byte <intermediate_sprite_row_63, <intermediate_sprite_row_64, <intermediate_sprite_row_65
    .byte <intermediate_sprite_row_66, <intermediate_sprite_row_67, <intermediate_sprite_row_68
    .byte <intermediate_sprite_row_69, <intermediate_sprite_row_70, <intermediate_sprite_row_71
    .byte <intermediate_sprite_row_72, <intermediate_sprite_row_73, <intermediate_sprite_row_74
    .byte <intermediate_sprite_row_75, <intermediate_sprite_row_76, <intermediate_sprite_row_77
    .byte <intermediate_sprite_row_78, <intermediate_sprite_row_79, <intermediate_sprite_row_80
    .byte <intermediate_sprite_row_81, <intermediate_sprite_row_82, <intermediate_sprite_row_83
    .byte <intermediate_sprite_row_84, <intermediate_sprite_row_85, <intermediate_sprite_row_86
    .byte <intermediate_sprite_row_87, <intermediate_sprite_row_88, <intermediate_sprite_row_89
    .byte <intermediate_sprite_row_90, <intermediate_sprite_row_91, <intermediate_sprite_row_92
    .byte <intermediate_sprite_row_93, <intermediate_sprite_row_94, <intermediate_sprite_row_95
    .byte <intermediate_sprite_row_96, <intermediate_sprite_row_97, <intermediate_sprite_row_98
    .byte <intermediate_sprite_row_99, <intermediate_sprite_row_100, <intermediate_sprite_row_101
    .byte <intermediate_sprite_row_102, <intermediate_sprite_row_103, <intermediate_sprite_row_104
    .byte <intermediate_sprite_row_105, <intermediate_sprite_row_106, <intermediate_sprite_row_107
    .byte <intermediate_sprite_row_108, <intermediate_sprite_row_109, <intermediate_sprite_row_110
    .byte <intermediate_sprite_row_111, <intermediate_sprite_row_112, <intermediate_sprite_row_113
    .byte <intermediate_sprite_row_114, <intermediate_sprite_row_115, <intermediate_sprite_row_116
    .byte <intermediate_sprite_row_117, <intermediate_sprite_row_118, <intermediate_sprite_row_119
    .byte <intermediate_sprite_row_120, <intermediate_sprite_row_121, <intermediate_sprite_row_122
    .byte <intermediate_sprite_row_123, <intermediate_sprite_row_124, <intermediate_sprite_row_125
    .byte <intermediate_sprite_row_126, <intermediate_sprite_row_127, <intermediate_sprite_row_128
    .byte <intermediate_sprite_row_129, <intermediate_sprite_row_130, <intermediate_sprite_row_131
    .byte <intermediate_sprite_row_132, <intermediate_sprite_row_133, <intermediate_sprite_row_134
    .byte <intermediate_sprite_row_135, <intermediate_sprite_row_136, <intermediate_sprite_row_137
    .byte <intermediate_sprite_row_138, <intermediate_sprite_row_139

intermediate_sprite_rows_hi:  .byte >intermediate_sprite_row_00, >intermediate_sprite_row_01, >intermediate_sprite_row_02
    .byte >intermediate_sprite_row_03, >intermediate_sprite_row_04, >intermediate_sprite_row_05
    .byte >intermediate_sprite_row_06, >intermediate_sprite_row_07, >intermediate_sprite_row_08
    .byte >intermediate_sprite_row_09, >intermediate_sprite_row_10, >intermediate_sprite_row_11
    .byte >intermediate_sprite_row_12, >intermediate_sprite_row_13, >intermediate_sprite_row_14
    .byte >intermediate_sprite_row_15, >intermediate_sprite_row_16, >intermediate_sprite_row_17
    .byte >intermediate_sprite_row_18, >intermediate_sprite_row_19, >intermediate_sprite_row_20
    .byte >intermediate_sprite_row_21, >intermediate_sprite_row_22, >intermediate_sprite_row_23
    .byte >intermediate_sprite_row_24, >intermediate_sprite_row_25, >intermediate_sprite_row_26
    .byte >intermediate_sprite_row_27, >intermediate_sprite_row_28, >intermediate_sprite_row_29
    .byte >intermediate_sprite_row_30, >intermediate_sprite_row_31, >intermediate_sprite_row_32
    .byte >intermediate_sprite_row_33, >intermediate_sprite_row_34, >intermediate_sprite_row_35
    .byte >intermediate_sprite_row_36, >intermediate_sprite_row_37, >intermediate_sprite_row_38
    .byte >intermediate_sprite_row_39, >intermediate_sprite_row_40, >intermediate_sprite_row_41
    .byte >intermediate_sprite_row_42, >intermediate_sprite_row_43, >intermediate_sprite_row_44
    .byte >intermediate_sprite_row_45, >intermediate_sprite_row_46, >intermediate_sprite_row_47
    .byte >intermediate_sprite_row_48, >intermediate_sprite_row_49, >intermediate_sprite_row_50
    .byte >intermediate_sprite_row_51, >intermediate_sprite_row_52, >intermediate_sprite_row_53
    .byte >intermediate_sprite_row_54, >intermediate_sprite_row_55, >intermediate_sprite_row_56
    .byte >intermediate_sprite_row_57, >intermediate_sprite_row_58, >intermediate_sprite_row_59
    .byte >intermediate_sprite_row_60, >intermediate_sprite_row_61, >intermediate_sprite_row_62
    .byte >intermediate_sprite_row_63, >intermediate_sprite_row_64, >intermediate_sprite_row_65
    .byte >intermediate_sprite_row_66, >intermediate_sprite_row_67, >intermediate_sprite_row_68
    .byte >intermediate_sprite_row_69, >intermediate_sprite_row_70, >intermediate_sprite_row_71
    .byte >intermediate_sprite_row_72, >intermediate_sprite_row_73, >intermediate_sprite_row_74
    .byte >intermediate_sprite_row_75, >intermediate_sprite_row_76, >intermediate_sprite_row_77
    .byte >intermediate_sprite_row_78, >intermediate_sprite_row_79, >intermediate_sprite_row_80
    .byte >intermediate_sprite_row_81, >intermediate_sprite_row_82, >intermediate_sprite_row_83
    .byte >intermediate_sprite_row_84, >intermediate_sprite_row_85, >intermediate_sprite_row_86
    .byte >intermediate_sprite_row_87, >intermediate_sprite_row_88, >intermediate_sprite_row_89
    .byte >intermediate_sprite_row_90, >intermediate_sprite_row_91, >intermediate_sprite_row_92
    .byte >intermediate_sprite_row_93, >intermediate_sprite_row_94, >intermediate_sprite_row_95
    .byte >intermediate_sprite_row_96, >intermediate_sprite_row_97, >intermediate_sprite_row_98
    .byte >intermediate_sprite_row_99, >intermediate_sprite_row_100, >intermediate_sprite_row_101
    .byte >intermediate_sprite_row_102, >intermediate_sprite_row_103, >intermediate_sprite_row_104
    .byte >intermediate_sprite_row_105, >intermediate_sprite_row_106, >intermediate_sprite_row_107
    .byte >intermediate_sprite_row_108, >intermediate_sprite_row_109, >intermediate_sprite_row_110
    .byte >intermediate_sprite_row_111, >intermediate_sprite_row_112, >intermediate_sprite_row_113
    .byte >intermediate_sprite_row_114, >intermediate_sprite_row_115, >intermediate_sprite_row_116
    .byte >intermediate_sprite_row_117, >intermediate_sprite_row_118, >intermediate_sprite_row_119
    .byte >intermediate_sprite_row_120, >intermediate_sprite_row_121, >intermediate_sprite_row_122
    .byte >intermediate_sprite_row_123, >intermediate_sprite_row_124, >intermediate_sprite_row_125
    .byte >intermediate_sprite_row_126, >intermediate_sprite_row_127, >intermediate_sprite_row_128
    .byte >intermediate_sprite_row_129, >intermediate_sprite_row_130, >intermediate_sprite_row_131
    .byte >intermediate_sprite_row_132, >intermediate_sprite_row_133, >intermediate_sprite_row_134
    .byte >intermediate_sprite_row_135, >intermediate_sprite_row_136, >intermediate_sprite_row_137
    .byte >intermediate_sprite_row_138, >intermediate_sprite_row_139

intermediate_sprite_row_00:
    sprite_row_end

intermediate_sprite_row_01:
    sprite_row_end

intermediate_sprite_row_02:
    sprite_row_end

intermediate_sprite_row_03:
    sprite_row_end

intermediate_sprite_row_04:
    sprite_row_end

intermediate_sprite_row_05:
    sprite_row_end

intermediate_sprite_row_06:
    sprite_row_end

intermediate_sprite_row_07:
    sprite_row_end

intermediate_sprite_row_08:
    sprite_row_end

intermediate_sprite_row_09:
    sprite_row_end

intermediate_sprite_row_10:
    sprite_row_end

intermediate_sprite_row_11:
    sprite_row_end

intermediate_sprite_row_12:
    sprite_row_end

intermediate_sprite_row_13:
    sprite_row_end

intermediate_sprite_row_14:
    sprite_row_end

intermediate_sprite_row_15:
    sprite_row_end

intermediate_sprite_row_16:
    sprite_row_end

intermediate_sprite_row_17:
    sprite_row_end

intermediate_sprite_row_18:
    sprite_row_end

intermediate_sprite_row_19:
    sprite_row_end

intermediate_sprite_row_20:
    sprite_row_end

intermediate_sprite_row_21:
    sprite_row_end

intermediate_sprite_row_22:
    sprite_row_end

intermediate_sprite_row_23:
    sprite_row_end

intermediate_sprite_row_24:
    sprite_row_end

intermediate_sprite_row_25:
    sprite_row_end

intermediate_sprite_row_26:
    sprite_row_end

intermediate_sprite_row_27:
    sprite_row_end

intermediate_sprite_row_28:
    sprite_row_end

intermediate_sprite_row_29:
    sprite_row_end

intermediate_sprite_row_30:
    sprite_row_end

intermediate_sprite_row_31:
    sprite_row_end

intermediate_sprite_row_32:
    sprite_row_end

intermediate_sprite_row_33:
    sprite_row_end

intermediate_sprite_row_34:
    sprite_row_end

intermediate_sprite_row_35:
    sprite_row_end

intermediate_sprite_row_36:
    sprite_row_end

intermediate_sprite_row_37:
    sprite_row_end

intermediate_sprite_row_38:
    sprite_row_end

intermediate_sprite_row_39:
    sprite_row_end

intermediate_sprite_row_40:
    sprite_row_end

intermediate_sprite_row_41:
    sprite_row_end

intermediate_sprite_row_42:
    sprite_row_end

intermediate_sprite_row_43:
    sprite_row_end

intermediate_sprite_row_44:
    sprite_row_end

intermediate_sprite_row_45:
    sprite_row_end

intermediate_sprite_row_46:
    sprite_row_end

intermediate_sprite_row_47:
    sprite_row_end

intermediate_sprite_row_48:
    sprite_row_end

intermediate_sprite_row_49:
    sprite_row_end

intermediate_sprite_row_50:
    sprite_row_end

intermediate_sprite_row_51:
    sprite_row_end

intermediate_sprite_row_52:
    sprite_row_end

intermediate_sprite_row_53:
    sprite_row_end

intermediate_sprite_row_54:
    sprite_row_end

intermediate_sprite_row_55:
    sprite_row_end

intermediate_sprite_row_56:
    sprite_row_end

intermediate_sprite_row_57:
    sprite_row_end

intermediate_sprite_row_58:
    sprite_row_end

intermediate_sprite_row_59:
    sprite_row_end

intermediate_sprite_row_60:
    sprite_row_end

intermediate_sprite_row_61:
    sprite_row_end

intermediate_sprite_row_62:
    sprite_row_end

intermediate_sprite_row_63:
    sprite_row_end

intermediate_sprite_row_64:
    sprite_row_end

intermediate_sprite_row_65:
    sprite_row_end

intermediate_sprite_row_66:
    sprite_row_end

intermediate_sprite_row_67:
    sprite_row_end

intermediate_sprite_row_68:
    sprite_row_end

intermediate_sprite_row_69:
    sprite_row_end

intermediate_sprite_row_70:
    sprite_row_end

intermediate_sprite_row_71:
    sprite_row_end

intermediate_sprite_row_72:
    sprite_row_end

intermediate_sprite_row_73:
    sprite_row_end

intermediate_sprite_row_74:
    sprite_row_end

intermediate_sprite_row_75:
    sprite_row_end

intermediate_sprite_row_76:
    sprite_row_end

intermediate_sprite_row_77:
    sprite_row_end

intermediate_sprite_row_78:
    sprite_row_end

intermediate_sprite_row_79:
    sprite_row_end

intermediate_sprite_row_80:
    sprite_row_end

intermediate_sprite_row_81:
    sprite_row_end

intermediate_sprite_row_82:
    sprite_row_end

intermediate_sprite_row_83:
    sprite_row_end

intermediate_sprite_row_84:
    sprite_row_end

intermediate_sprite_row_85:
    sprite_row_end

intermediate_sprite_row_86:
    sprite_row_end

intermediate_sprite_row_87:
    sprite_row_end

intermediate_sprite_row_88:
    sprite_row_end

intermediate_sprite_row_89:
    sprite_row_end

intermediate_sprite_row_90:
    sprite_row_end

intermediate_sprite_row_91:
    sprite_row_end

intermediate_sprite_row_92:
    sprite_row_end

intermediate_sprite_row_93:
    sprite_row_end

intermediate_sprite_row_94:
    sprite_row_end

intermediate_sprite_row_95:
    sprite_row_end

intermediate_sprite_row_96:
    sprite_row_end

intermediate_sprite_row_97:
    sprite_row_end

intermediate_sprite_row_98:
    sprite_row_end

intermediate_sprite_row_99:
    sprite_row_end

intermediate_sprite_row_100:
    sprite_row_end

intermediate_sprite_row_101:
    sprite_row_end

intermediate_sprite_row_102:
    row_sprite $03, OAM_PAL_0, $60
    row_sprite $04, OAM_PAL_0, $68
    sprite_row_end

intermediate_sprite_row_103:
    row_sprite $03, OAM_PAL_0 | OAM_FLIP_V, $60
    row_sprite $04, OAM_PAL_0 | OAM_FLIP_V, $68
    row_sprite $06, OAM_PAL_0, $70
    sprite_row_end

intermediate_sprite_row_104:
    sprite_row_end

intermediate_sprite_row_105:
    sprite_row_end

intermediate_sprite_row_106:
    row_sprite $05, OAM_PAL_1, $A0
    sprite_row_end

intermediate_sprite_row_107:
    sprite_row_end

intermediate_sprite_row_108:
    row_sprite $03, OAM_PAL_0, $C0
    row_sprite $04, OAM_PAL_0, $C8
    sprite_row_end

intermediate_sprite_row_109:
    row_sprite $03, OAM_PAL_0 | OAM_FLIP_V, $C0
    row_sprite $04, OAM_PAL_0 | OAM_FLIP_V, $C8
    row_sprite $06, OAM_PAL_0, $D0
    sprite_row_end

intermediate_sprite_row_110:
    sprite_row_end

intermediate_sprite_row_111:
    sprite_row_end

intermediate_sprite_row_112:
    sprite_row_end

intermediate_sprite_row_113:
    sprite_row_end

intermediate_sprite_row_114:
    sprite_row_end

intermediate_sprite_row_115:
    sprite_row_end

intermediate_sprite_row_116:
    sprite_row_end

intermediate_sprite_row_117:
    sprite_row_end

intermediate_sprite_row_118:
    row_sprite $01, OAM_PAL_0, $A0
    row_sprite $02, OAM_PAL_0, $A8
    sprite_row_end

intermediate_sprite_row_119:
    sprite_row_end

intermediate_sprite_row_120:
    sprite_row_end

intermediate_sprite_row_121:
    sprite_row_end

intermediate_sprite_row_122:
    sprite_row_end

intermediate_sprite_row_123:
    sprite_row_end

intermediate_sprite_row_124:
    sprite_row_end

intermediate_sprite_row_125:
    sprite_row_end

intermediate_sprite_row_126:
    sprite_row_end

intermediate_sprite_row_127:
    sprite_row_end

intermediate_sprite_row_128:
    sprite_row_end

intermediate_sprite_row_129:
    sprite_row_end

intermediate_sprite_row_130:
    sprite_row_end

intermediate_sprite_row_131:
    sprite_row_end

intermediate_sprite_row_132:
    sprite_row_end

intermediate_sprite_row_133:
    sprite_row_end

intermediate_sprite_row_134:
    sprite_row_end

intermediate_sprite_row_135:
    sprite_row_end

intermediate_sprite_row_136:
    sprite_row_end

intermediate_sprite_row_137:
    sprite_row_end

intermediate_sprite_row_138:
    sprite_row_end

intermediate_sprite_row_139:
    sprite_row_end

; Bank 2: NT, attribute and row-sprite sources and pointers.
; NT pointers use parallel low/high arrays. Attribute words select
; eight-byte windows; sprite rows contain (tile, attributes, X)*, 0.

silly_nt_rows_lo:  .byte <silly_nt_row_00, <silly_nt_row_01, <silly_nt_row_02, <silly_nt_row_03
    .byte <silly_nt_row_04, <silly_nt_row_05, <silly_nt_row_06, <silly_nt_row_07
    .byte <silly_nt_row_08, <silly_nt_row_09, <silly_nt_row_10, <silly_nt_row_11
    .byte <silly_nt_row_12, <silly_nt_row_13, <silly_nt_row_14, <silly_nt_row_15
    .byte <silly_nt_row_16, <silly_nt_row_17, <silly_nt_row_18, <silly_nt_row_19
    .byte <silly_nt_row_20, <silly_nt_row_21, <silly_nt_row_22, <silly_nt_row_23
    .byte <silly_nt_row_24, <silly_nt_row_25, <silly_nt_row_26, <silly_nt_row_27
    .byte <silly_nt_row_28, <silly_nt_row_29, <silly_nt_row_30, <silly_nt_row_31
    .byte <silly_nt_row_32, <silly_nt_row_33, <silly_nt_row_34, <silly_nt_row_35
    .byte <silly_nt_row_36, <silly_nt_row_37, <silly_nt_row_38, <silly_nt_row_39
    .byte <silly_nt_row_40, <silly_nt_row_41, <silly_nt_row_42, <silly_nt_row_43
    .byte <silly_nt_row_44, <silly_nt_row_45, <silly_nt_row_46, <silly_nt_row_47
    .byte <silly_nt_row_48, <silly_nt_row_49, <silly_nt_row_50, <silly_nt_row_51
    .byte <silly_nt_row_52, <silly_nt_row_53, <silly_nt_row_54, <silly_nt_row_55
    .byte <silly_nt_row_56, <silly_nt_row_57, <silly_nt_row_58, <silly_nt_row_59
    .byte <silly_nt_row_60, <silly_nt_row_61, <silly_nt_row_62, <silly_nt_row_63
    .byte <silly_nt_row_64, <silly_nt_row_65, <silly_nt_row_66, <silly_nt_row_67
    .byte <silly_nt_row_68, <silly_nt_row_69, <silly_nt_row_70, <silly_nt_row_71
    .byte <silly_nt_row_72, <silly_nt_row_73, <silly_nt_row_74, <silly_nt_row_75
    .byte <silly_nt_row_76, <silly_nt_row_77, <silly_nt_row_78, <silly_nt_row_79
    .byte <silly_nt_row_80, <silly_nt_row_81, <silly_nt_row_82, <silly_nt_row_83
    .byte <silly_nt_row_84, <silly_nt_row_85, <silly_nt_row_86, <silly_nt_row_87
    .byte <silly_nt_row_88, <silly_nt_row_89, <silly_nt_row_90, <silly_nt_row_91
    .byte <silly_nt_row_92, <silly_nt_row_93, <silly_nt_row_94, <silly_nt_row_95
    .byte <silly_nt_row_96, <silly_nt_row_97, <silly_nt_row_98, <silly_nt_row_99
    .byte <silly_nt_row_100, <silly_nt_row_101, <silly_nt_row_102, <silly_nt_row_103
    .byte <silly_nt_row_104, <silly_nt_row_105, <silly_nt_row_106, <silly_nt_row_107
    .byte <silly_nt_row_108, <silly_nt_row_109, <silly_nt_row_110, <silly_nt_row_111
    .byte <silly_nt_row_112, <silly_nt_row_113, <silly_nt_row_114, <silly_nt_row_115
    .byte <silly_nt_row_116, <silly_nt_row_117, <silly_nt_row_118, <silly_nt_row_119
    .byte <silly_nt_row_120, <silly_nt_row_121, <silly_nt_row_122, <silly_nt_row_123
    .byte <silly_nt_row_124, <silly_nt_row_125, <silly_nt_row_126, <silly_nt_row_127
    .byte <silly_nt_row_128, <silly_nt_row_129, <silly_nt_row_130, <silly_nt_row_131
    .byte <silly_nt_row_132, <silly_nt_row_133, <silly_nt_row_134, <silly_nt_row_135
    .byte <silly_nt_row_136, <silly_nt_row_137, <silly_nt_row_138, <silly_nt_row_139
    .byte <silly_nt_row_139, <silly_nt_row_139

silly_nt_rows_hi:  .byte >silly_nt_row_00, >silly_nt_row_01, >silly_nt_row_02, >silly_nt_row_03
    .byte >silly_nt_row_04, >silly_nt_row_05, >silly_nt_row_06, >silly_nt_row_07
    .byte >silly_nt_row_08, >silly_nt_row_09, >silly_nt_row_10, >silly_nt_row_11
    .byte >silly_nt_row_12, >silly_nt_row_13, >silly_nt_row_14, >silly_nt_row_15
    .byte >silly_nt_row_16, >silly_nt_row_17, >silly_nt_row_18, >silly_nt_row_19
    .byte >silly_nt_row_20, >silly_nt_row_21, >silly_nt_row_22, >silly_nt_row_23
    .byte >silly_nt_row_24, >silly_nt_row_25, >silly_nt_row_26, >silly_nt_row_27
    .byte >silly_nt_row_28, >silly_nt_row_29, >silly_nt_row_30, >silly_nt_row_31
    .byte >silly_nt_row_32, >silly_nt_row_33, >silly_nt_row_34, >silly_nt_row_35
    .byte >silly_nt_row_36, >silly_nt_row_37, >silly_nt_row_38, >silly_nt_row_39
    .byte >silly_nt_row_40, >silly_nt_row_41, >silly_nt_row_42, >silly_nt_row_43
    .byte >silly_nt_row_44, >silly_nt_row_45, >silly_nt_row_46, >silly_nt_row_47
    .byte >silly_nt_row_48, >silly_nt_row_49, >silly_nt_row_50, >silly_nt_row_51
    .byte >silly_nt_row_52, >silly_nt_row_53, >silly_nt_row_54, >silly_nt_row_55
    .byte >silly_nt_row_56, >silly_nt_row_57, >silly_nt_row_58, >silly_nt_row_59
    .byte >silly_nt_row_60, >silly_nt_row_61, >silly_nt_row_62, >silly_nt_row_63
    .byte >silly_nt_row_64, >silly_nt_row_65, >silly_nt_row_66, >silly_nt_row_67
    .byte >silly_nt_row_68, >silly_nt_row_69, >silly_nt_row_70, >silly_nt_row_71
    .byte >silly_nt_row_72, >silly_nt_row_73, >silly_nt_row_74, >silly_nt_row_75
    .byte >silly_nt_row_76, >silly_nt_row_77, >silly_nt_row_78, >silly_nt_row_79
    .byte >silly_nt_row_80, >silly_nt_row_81, >silly_nt_row_82, >silly_nt_row_83
    .byte >silly_nt_row_84, >silly_nt_row_85, >silly_nt_row_86, >silly_nt_row_87
    .byte >silly_nt_row_88, >silly_nt_row_89, >silly_nt_row_90, >silly_nt_row_91
    .byte >silly_nt_row_92, >silly_nt_row_93, >silly_nt_row_94, >silly_nt_row_95
    .byte >silly_nt_row_96, >silly_nt_row_97, >silly_nt_row_98, >silly_nt_row_99
    .byte >silly_nt_row_100, >silly_nt_row_101, >silly_nt_row_102, >silly_nt_row_103
    .byte >silly_nt_row_104, >silly_nt_row_105, >silly_nt_row_106, >silly_nt_row_107
    .byte >silly_nt_row_108, >silly_nt_row_109, >silly_nt_row_110, >silly_nt_row_111
    .byte >silly_nt_row_112, >silly_nt_row_113, >silly_nt_row_114, >silly_nt_row_115
    .byte >silly_nt_row_116, >silly_nt_row_117, >silly_nt_row_118, >silly_nt_row_119
    .byte >silly_nt_row_120, >silly_nt_row_121, >silly_nt_row_122, >silly_nt_row_123
    .byte >silly_nt_row_124, >silly_nt_row_125, >silly_nt_row_126, >silly_nt_row_127
    .byte >silly_nt_row_128, >silly_nt_row_129, >silly_nt_row_130, >silly_nt_row_131
    .byte >silly_nt_row_132, >silly_nt_row_133, >silly_nt_row_134, >silly_nt_row_135
    .byte >silly_nt_row_136, >silly_nt_row_137, >silly_nt_row_138, >silly_nt_row_139
    .byte >silly_nt_row_139, >silly_nt_row_139

silly_nt_row_00:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 14
    row_alt16 4
    row_lit $42, $43, $16
    row_end

silly_nt_row_01:
    row_begin
    row_lit $9C
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 7
    row_lit $0C, $E3, $9C
    row_alt16 4
    row_lit $45, $46, $47, $48, $49
    row_end

silly_nt_row_02:
    row_begin
    row_lit $20, $9B, $9C
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 5
    row_lit $33, $0C, $25, $9B, $9C, $16, $17, $4B, $4C, $4D, $4F, $50
    row_end

silly_nt_row_03:
    row_begin
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $34, $17, $35, $EF, $9B, $9C, $20, $9B, $52, $53, $9E
    row_end

silly_nt_row_04:
    row_begin
    row_lit $1C
    row_fill_d7 3
    row_lit $20, $9B, $9C
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $36, $37, $EE, $EF
    row_fill20 3
    row_lit $D7, $A2
    row_end

silly_nt_row_05:
    row_begin
    row_lit $1F, $D7, $21, $D7, $20, $A4, $A5
    row_alt16 8
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $A4, $85, $16
    row_end

silly_nt_row_06:
    row_begin
    row_fill20 3
    row_lit $A4, $A5, $16, $17, $9D, $9E, $44, $9C
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $EC, $EB
    row_alt16 3
    row_end

silly_nt_row_07:
    row_begin
    row_lit $78, $A4, $A5, $16, $17, $9D, $9E, $D7, $D7, $30, $20, $9B, $9C
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 7
    row_end

silly_nt_row_08:
    row_begin
    row_lit $17, $16, $17, $9D, $9E, $D7, $A6, $A7, $A8, $97, $24, $20, $20, $9B, $9C
    row_alt16 6
    row_lit $83, $78, $20, $20, $9B, $9C
    row_alt16 5
    row_end

silly_nt_row_09:
    row_begin
    row_lit $17, $16, $17, $12, $AE, $38, $20, $AA, $97, $97, $30
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $9D, $9E, $EF, $20, $20, $20, $9B, $9C, $16, $17, $16
    row_end

silly_nt_row_10:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $83, $78, $20, $AA, $97, $97, $24, $1C
    row_fill_d7 3
    row_lit $20, $9B, $9C, $9D, $9E, $D7, $D7, $ED, $EE, $EF
    row_fill20 3
    row_lit $9B, $9C, $16
    row_end

silly_nt_row_11:
    row_begin
    row_lit $17
    row_alt16 6
    row_lit $83, $78, $97, $97, $30, $1F, $D7, $22, $23
    row_fill20 3
    row_fill_d7 4
    row_lit $17, $EC, $ED, $EE
    row_fill20 4
    row_lit $9B
    row_end

silly_nt_row_12:
    row_begin
    row_lit $17
    row_alt16 8
    row_lit $EC, $ED, $97, $24, $20, $59, $5A, $D7, $21, $20
    row_fill_d7 3
    row_lit $AB, $17, $16, $17, $EC, $78, $20, $20, $D7, $1C
    row_end

silly_nt_row_13:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $40, $41
    row_alt16 4
    row_lit $EC, $ED, $20, $5B, $5C, $D7, $D7, $20, $D7, $D7, $2F, $B0, $C4, $01, $36, $55
    row_lit $17, $83, $78, $D7, $1F
    row_end

silly_nt_row_14:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $42, $43
    row_alt16 6
    row_lit $83, $78
    row_fill20 4
    row_lit $D7, $D7, $2E, $28, $14, $24, $9B, $9C, $36, $55, $17, $83, $78
    row_end

silly_nt_row_15:
    row_begin
    row_lit $17, $16, $17
    row_ascending 6, $45
    row_alt16 6
    row_lit $83, $78, $20, $20, $D7, $0F, $3B, $3C, $13, $30, $A4, $A5, $9D, $6E, $17, $16
    row_lit $17
    row_end

silly_nt_row_16:
    row_begin
    row_lit $17, $16, $17, $4B, $4C, $4D, $4F, $50, $51
    row_alt16 8
    row_lit $83, $78, $A2, $11, $18, $19, $A2, $ED, $9B, $9C, $88, $55, $17, $16, $17
    row_end

silly_nt_row_17:
    row_begin
    row_lit $17, $16, $17, $20, $9B, $52, $53, $9E, $D7
    row_alt16 13
    row_lit $03, $16, $17, $20, $20, $7A, $17, $87, $16, $17
    row_end

silly_nt_row_18:
    row_begin
    row_lit $17, $16, $17, $83, $78, $20, $D7, $D7, $B8, $A9, $17
    row_alt16 14
    row_lit $20, $56, $14, $6E, $85, $16, $6F
    row_end

silly_nt_row_19:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $BD, $D7, $B8, $A9, $BC, $17
    row_alt16 14
    row_lit $8D, $8E, $04, $3B, $8F, $BA, $9D
    row_end

silly_nt_row_20:
    row_begin
    row_lit $17, $16, $17, $9D, $9E, $D7, $B8, $16, $BB
    row_alt16 15
    row_lit $17, $95, $57, $11, $18, $18, $19, $D7
    row_end

silly_nt_row_21:
    row_begin
    row_lit $17, $9D, $9E, $D7, $D7, $B9, $BA
    row_alt16 10
    row_alt16 7
    row_lit $0D, $14, $92, $28, $94, $14, $1E, $D7
    row_end

silly_nt_row_22:
    row_begin
    row_lit $9E, $D7, $D7, $A2, $85, $40, $41
    row_alt16 10
    row_lit $9D, $9C
    row_alt16 5
    row_lit $3C, $04, $3B, $05, $3C, $13, $D7, $A2
    row_end

silly_nt_row_23:
    row_begin
    row_lit $AE, $A2, $85, $16, $17, $42, $43
    row_alt16 8
    row_lit $9D, $9E, $D7, $24, $9B, $9C, $16, $17, $9D, $09, $11, $18, $18, $19, $A2, $85
    row_lit $16
    row_end

silly_nt_row_24:
    row_begin
    row_lit $17, $16, $17
    row_ascending 6, $45
    row_alt16 4
    row_lit $9D, $9E, $D7, $21, $D7, $30, $20, $20, $9B, $9E, $D7, $2E, $02, $BA, $16, $03
    row_alt16 3
    row_end

silly_nt_row_25:
    row_begin
    row_lit $17, $16, $17, $4B, $4C, $4D, $4F, $50, $51, $16, $17, $9D, $9E
    row_fill_d7 5
    row_lit $97, $24, $20, $20, $D7, $0F, $01
    row_alt16 7
    row_end

silly_nt_row_26:
    row_begin
    row_lit $17, $16, $17, $20, $9B, $52, $53, $9E, $D7, $9D, $9E
    row_fill_d7 5
    row_lit $A2, $85, $EC, $ED, $20, $20, $2F, $11, $20, $9B, $9C
    row_alt16 5
    row_end

silly_nt_row_27:
    row_begin
    row_lit $17, $16, $17, $83, $78, $20
    row_fill_d7 6
    row_lit $21, $D7, $A2, $85
    row_alt16 4
    row_lit $83, $78, $2E, $28
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 3
    row_end

silly_nt_row_28:
    row_begin
    row_lit $17
    row_alt16 4
    row_lit $BD, $D7, $1C
    row_fill_d7 4
    row_lit $A2, $85
    row_alt16 9
    row_lit $3C, $20, $20, $D7, $21, $20, $9B, $9C, $16
    row_end

silly_nt_row_29:
    row_begin
    row_lit $17, $16, $17, $9D, $9E, $D7, $D7, $1F, $D7, $D7, $A2, $85
    row_alt16 12
    row_lit $83, $78, $D7, $D7
    row_fill20 3
    row_lit $9B
    row_end

silly_nt_row_30:
    row_begin
    row_lit $17, $9D, $9E, $D7, $1C
    row_fill_d7 4
    row_lit $F0
    row_alt16 6
    row_lit $D0, $D1
    row_alt16 8
    row_lit $83, $78
    row_fill20 4
    row_end

silly_nt_row_31:
    row_begin
    row_lit $9E
    row_fill_d7 3
    row_lit $1F, $D7, $A2, $AE, $D7, $97, $B3, $B4
    row_alt16 3
    row_lit $D2, $D3, $D4, $D5, $17
    row_alt16 8
    row_lit $83, $78, $20, $F2
    row_end

silly_nt_row_32:
    row_begin
    row_fill_d7 4
    row_lit $A2, $85, $16, $17, $12, $ED, $97, $97, $44, $9C, $16, $D6, $D8, $D9, $DA, $17
    row_alt16 10
    row_lit $83, $F1
    row_end

silly_nt_row_33:
    row_begin
    row_lit $D7, $D7, $A2, $85
    row_alt16 6
    row_ascending 4, $EC
    row_lit $DB
    row_ascending 5, $DD
    row_alt16 6
    row_lit $D0, $D1, $16, $17, $DB, $DD
    row_end

silly_nt_row_34:
    row_begin
    row_lit $A2, $85
    row_alt16 10
    row_lit $EC, $ED, $20, $E2, $E4, $E5, $E6, $D7
    row_alt16 5
    row_ascending 4, $D2
    row_lit $17, $20, $E2
    row_end

silly_nt_row_35:
    row_begin
    row_alt16 5
    row_lit $0C, $E3, $9C
    row_alt16 6
    row_lit $83, $78, $20, $D7, $A2, $85
    row_alt16 5
    row_lit $D6, $D8, $D9, $DA, $17, $83, $78
    row_end

silly_nt_row_36:
    row_begin
    row_alt16 5
    row_lit $33, $0C, $25, $9B, $9C
    row_alt16 6
    row_lit $83, $85
    row_alt16 6
    row_lit $DB
    row_ascending 5, $DD
    row_lit $16, $17
    row_end

silly_nt_row_37:
    row_begin
    row_alt16 6
    row_lit $34, $17, $35, $EF, $9B, $9C
    row_alt16 6
    row_lit $D0, $D1
    row_alt16 4
    row_lit $20, $E2, $E4, $E5, $E6, $D7, $9D, $9E
    row_end

silly_nt_row_38:
    row_begin
    row_alt16 8
    row_lit $36, $37, $EE, $EF, $9B, $9C
    row_alt16 3
    row_ascending 4, $D2
    row_lit $17, $16, $17, $83, $78, $20, $D7, $1C
    row_fill_d7 3
    row_end

silly_nt_row_39:
    row_begin
    row_alt16 10
    row_ascending 4, $EC
    row_lit $9B, $9C, $16, $D6, $D8, $D9, $DA, $17
    row_alt16 4
    row_lit $BD, $D7, $1F, $D7, $A2, $85
    row_end

silly_nt_row_40:
    row_begin
    row_alt16 12
    row_ascending 4, $EC
    row_lit $DB
    row_ascending 5, $DD
    row_lit $16, $17, $9D, $9E, $D7, $D7, $A2, $85, $16, $17
    row_end

silly_nt_row_41:
    row_begin
    row_alt16 10
    row_lit $D0, $D1, $16, $17, $EC, $ED, $20, $E2, $E4, $E5, $E6, $D7, $9D, $9E, $D7, $D7
    row_lit $A2, $85
    row_alt16 4
    row_end

silly_nt_row_42:
    row_begin
    row_alt16 8
    row_lit $16
    row_ascending 4, $D2
    row_lit $17, $16, $17, $83, $78, $20
    row_fill_d7 5
    row_lit $A2, $85
    row_alt16 6
    row_end

silly_nt_row_43:
    row_begin
    row_alt16 9
    row_lit $D6, $D8, $D9, $DA, $17
    row_alt16 4
    row_lit $83, $BE, $C2, $C2, $C3, $85
    row_alt16 8
    row_end

silly_nt_row_44:
    row_begin
    row_alt16 8
    row_lit $DB
    row_ascending 5, $DD
    row_alt16 6
    row_lit $B2, $B7
    row_alt16 4
    row_lit $9D, $9E, $44, $9C, $16, $17
    row_end

silly_nt_row_45:
    row_begin
    row_alt16 8
    row_lit $20, $E2, $E4, $E5, $E6, $D7
    row_alt16 10
    row_lit $9D, $9E, $D7, $D7, $EA, $A5, $16, $17
    row_end

silly_nt_row_46:
    row_begin
    row_alt16 8
    row_lit $83, $78, $20, $D7, $D7, $B8, $A9, $17
    row_alt16 6
    row_lit $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 4
    row_end

silly_nt_row_47:
    row_begin
    row_alt16 10
    row_lit $BD, $D7, $B8, $A9, $BC, $17
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 6
    row_end

silly_nt_row_48:
    row_begin
    row_alt16 8
    row_lit $9D, $9E, $D7, $B8, $16, $BB
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 8
    row_end

silly_nt_row_49:
    row_begin
    row_alt16 6
    row_lit $9D, $9E, $D7, $D7, $B9, $BA
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 8
    row_lit $9D, $9E
    row_end

silly_nt_row_50:
    row_begin
    row_lit $9B, $9C, $16, $17, $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 8
    row_lit $9D, $9E, $D7, $D7
    row_end

silly_nt_row_51:
    row_begin
    row_lit $20, $20, $9B, $9E, $D7, $D7, $A2, $85
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 8
    row_lit $9D, $9E
    row_fill_d7 4
    row_end

silly_nt_row_52:
    row_begin
    row_lit $D7, $1C, $20, $D7, $D7, $39
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $A2, $85
    row_alt16 8
    row_lit $9D, $9E, $D7, $D7, $D7, $1C, $D7, $D7
    row_end

silly_nt_row_53:
    row_begin
    row_lit $D7, $1F, $20, $D7, $D7, $20, $9B, $9C, $16, $17, $B2, $B5, $B6, $B7
    row_alt16 4
    row_lit $9D, $B1, $3B, $17, $9D, $9E
    row_fill_d7 5
    row_lit $1F, $D7, $21
    row_end

silly_nt_row_54:
    row_begin
    row_fill20 3
    row_lit $D7, $D7
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 6
    row_lit $9D, $9E, $2F, $11, $18, $19, $D7, $D7, $22, $23
    row_fill_d7 6
    row_end

silly_nt_row_55:
    row_begin
    row_fill20 3
    row_lit $D7, $B8
    row_fill20 5
    row_lit $9B, $9C, $16, $17, $9D, $9E, $D7, $D7, $2E, $28, $14, $1E, $D7, $D7, $59, $5A
    row_fill_d7 6
    row_end

silly_nt_row_56:
    row_begin
    row_lit $D7, $D7, $20, $B8, $A9, $20, $70, $71, $73, $D7, $20, $20, $9B, $9E
    row_fill_d7 3
    row_lit $0F, $3B, $3C, $13
    row_fill_d7 3
    row_lit $5B, $5C
    row_fill_d7 6
    row_end

silly_nt_row_57:
    row_begin
    row_lit $22, $23, $20, $9B, $DC, $20, $76, $65, $77, $D7
    row_fill20 3
    row_fill_d7 3
    row_lit $2F, $11, $18, $19
    row_fill_d7 12
    row_end

silly_nt_row_58:
    row_begin
    row_lit $59, $5A
    row_fill20 4
    row_lit $59, $65, $5A, $D7, $1C, $D7, $20
    row_fill_d7 3
    row_lit $2E, $28, $14, $1E
    row_fill_d7 8
    row_lit $81, $5D, $62, $D7
    row_end

silly_nt_row_59:
    row_begin
    row_lit $5B, $5C
    row_fill20 4
    row_lit $7B, $65, $7C, $D7, $1F, $D7, $20, $D7, $A2, $85, $16, $3C, $13
    row_fill_d7 9
    row_lit $63, $65, $66, $D7
    row_end

silly_nt_row_60:
    row_begin
    row_fill20 6
    row_lit $7D, $7E, $80, $D7, $20, $20, $20, $39
    row_alt16 4
    row_lit $12, $AE
    row_fill_d7 4
    row_lit $22, $23, $D7, $D7, $67, $65, $68, $D7
    row_end

silly_nt_row_61:
    row_begin
    row_fill20 6
    row_fill_d7 4
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $12, $AE, $D7, $D7, $59, $5A, $D7, $D7, $69, $6A, $6B, $D7
    row_end

silly_nt_row_62:
    row_begin
    row_lit $20, $20, $D7, $D7
    row_fill20 5
    row_lit $A4, $08, $25, $20, $20, $EF, $20, $9B, $9C
    row_alt16 4
    row_lit $12, $AE, $5B, $5C
    row_fill_d7 6
    row_end

silly_nt_row_63:
    row_begin
    row_lit $20, $20, $21, $D7
    row_fill20 3
    row_lit $A4, $08, $0A, $0B, $07, $F5, $17, $EC, $ED, $EA, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill_d7 8
    row_end

silly_nt_row_64:
    row_begin
    row_fill20 5
    row_lit $A4, $08, $0A, $0B, $07, $F6, $32
    row_alt16 8
    row_lit $9D, $9E
    row_fill_d7 10
    row_end

silly_nt_row_65:
    row_begin
    row_fill20 3
    row_lit $A4, $08, $0A, $0B, $07, $F6, $2D, $D7, $30, $9B, $9C
    row_alt16 5
    row_lit $E8
    row_fill_d7 4
    row_lit $A2, $FB, $FA
    row_fill_d7 5
    row_end

silly_nt_row_66:
    row_begin
    row_lit $20, $A4, $08, $0A, $0B, $07, $F6, $2D, $D7, $1C, $D7, $97, $24, $20, $9B, $9C
    row_alt16 4
    row_lit $12, $AE, $A2, $F3, $3D, $0A, $1A, $FA
    row_fill_d7 4
    row_end

silly_nt_row_67:
    row_begin
    row_lit $0E, $0A, $0B, $07, $F5, $2C, $12, $FA, $D7, $1F, $D7, $97, $30
    row_fill20 3
    row_lit $9B, $9C
    row_alt16 3
    row_lit $07, $3D
    row_cycle_abc 4
    row_lit $1A, $AE
    row_fill_d7 3
    row_end

silly_nt_row_68:
    row_begin
    row_lit $A1, $29, $F9, $32, $16, $0C, $0A, $1A, $AE, $D7, $D7, $97, $97, $24, $21, $D7
    row_lit $20, $20, $9B, $29, $F8
    row_cycle_abc 5
    row_lit $17, $16, $17, $12, $FB, $FA
    row_end

silly_nt_row_69:
    row_begin
    row_fill20 4
    row_lit $31, $0B, $17, $16, $17, $E9, $D7, $97, $97, $30, $D7, $D7, $A4, $FC, $75, $20
    row_lit $A1, $4E, $0A, $54, $9E, $44, $9C, $16, $07, $3D, $0A, $1A
    row_end

silly_nt_row_70:
    row_begin
    row_fill20 3
    row_lit $A4, $A5, $16, $17, $9D, $9E, $D7, $D7
    row_fill97 3
    row_lit $A4, $FE, $3D, $0A, $74, $75, $20, $A1, $9E, $D7, $D7, $EA, $FE, $3D
    row_cycle_abc 4
    row_end

silly_nt_row_71:
    row_begin
    row_lit $20, $A4, $A5, $16, $17, $9D, $9E
    row_fill_d7 4
    row_lit $97, $EA, $F4, $3D
    row_cycle_abc 4
    row_lit $74, $ED, $EE, $D7, $A2, $F3, $3D
    row_cycle_abc 4
    row_lit $54, $9E
    row_end

silly_nt_row_72:
    row_begin
    row_lit $A5, $16, $17, $9D, $9E
    row_fill_d7 5
    row_lit $A2, $F4, $3D
    row_cycle_abc 5
    row_lit $17, $16, $17, $EC, $F3, $3D
    row_cycle_abc 4
    row_lit $54, $9E, $D7, $D7
    row_end

silly_nt_row_73:
    row_begin
    row_lit $17, $16, $0C, $06
    row_fill_d7 4
    row_lit $A2, $F3, $3D
    row_cycle_abc 4
    row_lit $54, $9E, $9B, $9C, $16, $07, $3D
    row_cycle_abc 4
    row_lit $54, $9E
    row_fill_d7 4
    row_end

silly_nt_row_74:
    row_begin
    row_lit $0C, $0A, $0B, $07, $F6, $9E, $D7, $F7, $F8
    row_cycle_abc 4
    row_lit $54, $9E, $00, $00, $20, $20, $20, $31, $0B, $0C, $0A, $54, $9E
    row_fill_d7 6
    row_end

silly_nt_row_75:
    row_begin
    row_lit $0B, $07, $F6, $2D
    row_fill_d7 3
    row_lit $20, $A1, $4E, $0A, $0B, $17, $12, $A3, $3F, $D7, $00
    row_fill20 3
    row_lit $31, $54, $9E
    row_fill_d7 8
    row_end

silly_nt_row_76:
    row_begin
    row_lit $F5, $2C, $12, $AE
    row_fill_d7 3
    row_lit $20, $20, $A1, $9C, $16, $17, $10, $55, $48, $58, $82, $84, $86, $20, $20
    row_fill_d7 3
    row_lit $70, $71, $73
    row_fill_d7 3
    row_lit $21
    row_end

silly_nt_row_77:
    row_begin
    row_alt16 4
    row_lit $12, $AE, $D7, $20, $20, $01, $02, $9B, $9C, $05, $48, $57, $5E, $91, $93, $56
    row_lit $9F, $20
    row_fill_d7 3
    row_lit $76, $65, $77
    row_fill_d7 4
    row_end

silly_nt_row_78:
    row_begin
    row_lit $9B, $9C
    row_alt16 4
    row_lit $12, $03, $92, $94, $95, $96, $20
    row_fill_d7 3
    row_lit $61, $64, $99, $7F, $A0, $20
    row_fill_d7 3
    row_lit $59, $65, $5A
    row_fill_d7 4
    row_end

silly_nt_row_79:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 3
    row_lit $04, $8D, $8E, $8F, $90, $96, $20, $A4, $27, $6C, $6D, $20, $9A, $3A, $20
    row_fill_d7 3
    row_lit $7B, $65, $7C
    row_fill_d7 4
    row_end

silly_nt_row_80:
    row_begin
    row_lit $D7, $70, $71, $73, $9B, $9C, $16, $05, $48, $6F, $7A, $87, $88, $89, $9D, $9E
    row_lit $9B, $1D, $26, $78, $2A, $20
    row_fill_d7 3
    row_lit $7D, $7E, $80
    row_fill_d7 4
    row_end

silly_nt_row_81:
    row_begin
    row_lit $D7, $76, $65, $77, $20, $20, $9B, $09, $8A, $8B
    row_repeat 4, $8C
    row_lit $3E
    row_ascending 4, $4A
    row_lit $4F, $50, $20
    row_fill_d7 10
    row_end

silly_nt_row_82:
    row_begin
    row_lit $D7, $59, $65, $5A
    row_fill20 3
    row_fill_d7 3
    row_lit $A2, $85, $9D, $9E, $D7, $E7, $51, $52, $53, $72, $12, $78
    row_fill_d7 6
    row_lit $1C, $D7, $22, $23
    row_end

silly_nt_row_83:
    row_begin
    row_lit $D7, $7B, $65, $7C
    row_fill20 3
    row_lit $D7, $A2, $85, $9D, $9E
    row_fill_d7 3
    row_lit $0D, $79
    row_fill20 3
    row_lit $9B, $9C, $12, $AE
    row_fill_d7 4
    row_lit $1F, $D7, $59, $5A
    row_end

silly_nt_row_84:
    row_begin
    row_lit $1C, $7D, $7E, $80, $20, $20, $A4, $85, $9D, $9E
    row_fill_d7 4
    row_lit $6E, $60, $00, $15, $20, $20, $D7, $D7, $9B, $9C, $12, $AE
    row_fill_d7 4
    row_lit $5B, $5C
    row_end

silly_nt_row_85:
    row_begin
    row_lit $1F
    row_fill_d7 3
    row_lit $A4, $A5, $9D, $9E
    row_fill_d7 6
    row_lit $5F, $00, $00, $1B, $20, $20, $22, $23, $20, $20, $9B, $9C, $12, $AE
    row_fill_d7 4
    row_end

silly_nt_row_86:
    row_begin
    row_lit $20, $20, $A4, $A5, $9D, $9E
    row_fill_d7 4
    row_lit $1C
    row_fill_d7 3
    row_lit $40, $41, $42, $43, $20, $20, $59, $5A
    row_fill20 4
    row_lit $9B, $9C, $12, $AE, $D7, $D7
    row_end

silly_nt_row_87:
    row_begin
    row_lit $A4, $A5, $9D, $9E
    row_fill_d7 6
    row_lit $1F
    row_fill_d7 3
    row_lit $45, $46, $47, $48, $20, $20, $5B, $5C
    row_fill20 6
    row_lit $9B, $9C, $12, $AE
    row_end

silly_nt_row_88:
    row_begin
    row_lit $9D, $9E
    row_fill_d7 14
    row_lit $49, $98
    row_fill20 6
    row_lit $70, $71, $73, $D7, $20, $20, $9B, $9C
    row_end

silly_nt_row_89:
    row_begin
    row_fill_d7 14
    row_lit $A2, $85, $83, $78
    row_fill20 6
    row_lit $76, $65, $77, $D7
    row_fill20 4
    row_end

silly_nt_row_90:
    row_begin
    row_lit $71, $73
    row_fill_d7 12
    row_alt16 4
    row_fill20 6
    row_lit $59, $65, $5A
    row_fill_d7 3
    row_lit $21, $D7
    row_end

silly_nt_row_91:
    row_begin
    row_lit $65, $77
    row_fill_d7 4
    row_lit $22, $23
    row_fill_d7 4
    row_lit $A2, $85
    row_alt16 4
    row_lit $83, $78
    row_fill20 4
    row_lit $7B, $65, $7C, $D7, $1C
    row_fill_d7 3
    row_end

silly_nt_row_92:
    row_begin
    row_lit $65, $5A
    row_fill_d7 4
    row_lit $59, $5A, $D7, $D7, $A2, $85, $16, $17, $9D, $9E, $9B, $9C, $16, $17, $83, $78
    row_lit $20, $20, $7D, $7E, $80, $D7, $1F
    row_fill_d7 3
    row_end

silly_nt_row_93:
    row_begin
    row_lit $65, $7C
    row_fill_d7 4
    row_lit $5B, $5C, $A2, $85, $16, $17, $9D, $9E, $D2, $D3, $D0, $D1, $9B, $9C, $16, $17
    row_lit $83, $78
    row_fill_d7 6
    row_lit $22, $23
    row_end

silly_nt_row_94:
    row_begin
    row_lit $7E, $80, $D7, $1C, $D7, $D7, $A2, $85, $16, $17, $9D, $9E, $D2, $F2, $C9, $C8
    row_lit $C8, $C8, $D0, $D8, $D9, $DA, $16, $17, $83, $78, $20, $20, $D7, $D7, $59, $5A
    row_end

silly_nt_row_95:
    row_begin
    row_fill_d7 3
    row_lit $1F, $A2, $85, $16, $17, $9D, $9E, $D2, $D3, $C8, $D1, $D2, $C8, $C8, $C8, $D6
    row_lit $33, $34, $35, $9B, $9C, $16, $17, $83, $78, $D7, $D7, $5B, $5C
    row_end

silly_nt_row_96:
    row_begin
    row_lit $D7, $D7, $A2, $85, $16, $17, $9D, $9E, $D2, $D3, $E4, $E5
    row_repeat 6, $C8
    row_lit $36, $37, $38, $D3, $D0, $D1, $9B, $9C, $16, $17, $83, $78, $20, $20
    row_end

silly_nt_row_97:
    row_begin
    row_lit $A2, $85, $16, $17, $9D, $9E, $D2, $D3, $E6, $F0, $E0, $E1
    row_repeat 12, $C8
    row_lit $D0, $D1, $9B, $9C, $16, $17, $83, $78
    row_end

silly_nt_row_98:
    row_begin
    row_lit $16, $17, $9D, $9E, $D2, $D3, $C8, $C8, $D0, $D1, $D2, $D3
    row_repeat 7, $C8
    row_lit $DF, $E4, $E5
    row_repeat 4, $C8
    row_lit $D0, $D1, $9B, $9C, $16, $17
    row_end

silly_nt_row_99:
    row_begin
    row_lit $16, $17, $12, $D4
    row_repeat 9, $C8
    row_lit $DF, $C9
    row_repeat 4, $C8
    row_lit $D1, $F1, $C8, $C9
    row_repeat 5, $C8
    row_lit $D5, $A5, $16, $17
    row_end

silly_nt_row_100:
    row_begin
    row_lit $A9, $17, $16, $17, $C6, $C7
    row_repeat 7, $C8
    row_lit $D1, $D2, $C8, $C8, $C8, $DD, $DE, $E0, $E1, $D2, $C8, $C8, $C8, $CB, $CC
    row_alt16 3
    row_lit $0C
    row_end

silly_nt_row_101:
    row_begin
    row_lit $A6, $C4, $A9, $17, $16, $17, $C6, $C7
    row_repeat 9, $C8
    row_lit $DF, $E0, $E1, $D2, $D3, $C8, $C8, $CB, $CC
    row_alt16 3
    row_lit $0C, $0A, $0B
    row_end

silly_nt_row_102:
    row_begin
    row_lit $C4, $A9, $A6, $C4, $A9, $17, $16, $17, $C6, $C7
    row_repeat 7, $C8
    row_lit $D1, $D2, $D3, $C8, $C8, $CB, $CC
    row_alt16 3
    row_lit $0C
    row_cycle_abc 4
    row_end

silly_nt_row_103:
    row_begin
    row_lit $A9, $A6, $C4, $A9, $A6, $C4, $CF, $9C, $16, $17, $C6, $C7
    row_repeat 8, $C8
    row_lit $CB, $CC, $16, $17, $9D, $CE, $CD, $0B, $0C
    row_cycle_abc 3
    row_end

silly_nt_row_104:
    row_begin
    row_lit $A6, $C4, $A9, $A6, $B2, $B2, $B7, $C5, $9B, $9C, $16, $17, $C6, $C7
    row_repeat 4, $C8
    row_lit $CB, $CC, $16, $17, $9D, $9E, $CA, $B2, $B7, $CD, $0B, $0C, $0A, $0B
    row_end

silly_nt_row_105:
    row_begin
    row_lit $C4, $A9, $A6, $B2, $B2, $B2, $B7, $B7, $C5, $20, $9B, $9C, $16, $17, $C6, $C7
    row_lit $CB, $CC, $16, $17, $9D, $9E, $D7, $CA, $B2, $B2, $B7, $B7, $CD, $0B, $0C, $0A
    row_end

silly_nt_row_106:
    row_begin
    row_lit $A9, $A6
    row_repeat 4, $B2
    row_lit $B7, $B7, $B7, $C5, $A4, $A5
    row_alt16 8
    row_lit $12, $AE, $CA, $B2, $B2, $B2, $B7, $B7, $B7, $CD, $0B, $0C
    row_end

silly_nt_row_107:
    row_begin
    row_lit $DC
    row_repeat 5, $B2
    row_lit $B7, $B7, $B5, $B6, $16, $17, $9D, $E2, $A9, $17, $16, $0C, $E3, $9C, $16, $17
    row_lit $BA, $BB, $B2, $B2
    row_repeat 4, $B7
    row_lit $CD, $54
    row_end

silly_nt_row_108:
    row_begin
    row_lit $20, $C3
    row_repeat 4, $B2
    row_lit $B5, $B6, $16, $17, $9D, $9E, $B8, $A9, $A6, $AB, $2B, $0B, $0C, $B9, $9B, $9C
    row_lit $16, $17, $BA, $BB
    row_repeat 4, $B7
    row_lit $DB, $D7
    row_end

silly_nt_row_109:
    row_begin
    row_lit $BC, $BD, $BD, $BD, $BE, $17, $16, $17, $9D, $9E, $A2, $85, $16, $A6, $AB, $D7
    row_lit $30, $31, $0B, $17, $83, $78, $9B, $9C, $16, $17, $BF, $C0, $C1, $C1, $C1, $C2
    row_end

silly_nt_row_110:
    row_begin
    row_lit $BD, $BD, $BE, $17, $16, $17, $9D, $9E, $D7, $D7, $B3, $9C, $16, $0C, $06, $D7
    row_lit $97, $AC, $A9, $17, $9D, $9E, $24, $20, $9B, $9C, $16, $17, $BF, $C0, $C1, $C1
    row_end

silly_nt_row_111:
    row_begin
    row_lit $BE, $17, $16, $17, $9D, $9E
    row_fill_d7 4
    row_lit $97, $24, $31, $0B, $0C, $06, $B1, $A9, $A6, $AB, $D7, $D7, $30
    row_fill20 3
    row_lit $9B, $9C, $16, $17, $BF, $C0
    row_end

silly_nt_row_112:
    row_begin
    row_lit $16, $17, $9D, $9E
    row_fill_d7 4
    row_lit $22, $23, $97, $97, $24, $31, $0B, $17, $16, $A6, $AB
    row_fill_d7 3
    row_lit $97, $24, $D7, $1C, $20, $20, $9B, $9C, $16, $17
    row_end

silly_nt_row_113:
    row_begin
    row_lit $9D, $9E
    row_fill_d7 6
    row_lit $59, $5A, $97, $97, $30, $AC, $A9, $17, $16, $0C, $06
    row_fill_d7 3
    row_lit $97, $30, $D7, $1F
    row_fill20 4
    row_lit $9B, $9C
    row_end

silly_nt_row_114:
    row_begin
    row_fill_d7 8
    row_lit $5B, $5C, $97, $97, $B1, $A9, $A6, $AB, $2B, $0B, $0C, $06, $D7, $D7, $97, $97
    row_fill20 4
    row_lit $D7, $21, $D7, $D7
    row_end

silly_nt_row_115:
    row_begin
    row_fill_d7 4
    row_lit $A2, $85, $12, $AE, $D7, $D7, $97, $B1, $A9, $A6, $AB, $D7, $30, $31, $0B, $0C
    row_lit $06, $D7, $97, $97, $A4, $A5, $83, $78, $D7, $D7, $22, $23
    row_end

silly_nt_row_116:
    row_begin
    row_lit $D7, $D7, $1C, $D7, $B3, $B4, $16, $17, $12, $AE, $B1, $A9, $A6, $AB, $D7, $D7
    row_lit $97, $24, $31, $0B, $0C, $06, $EA, $EB, $16, $17, $9D, $9E, $24, $20, $59, $5A
    row_end

silly_nt_row_117:
    row_begin
    row_lit $D7, $D7, $1F, $D7, $97, $97, $B3, $9C
    row_alt16 3
    row_lit $A6, $AB
    row_fill_d7 3
    row_lit $97, $30, $20, $31, $0B, $17, $16, $17, $9D, $9E, $D7, $D7, $30, $20, $5B, $5C
    row_end

silly_nt_row_118:
    row_begin
    row_fill_d7 4
    row_fill97 3
    row_lit $24, $9B, $9C, $16, $0C, $06
    row_fill_d7 3
    row_lit $97, $97, $20, $AC, $A9, $17, $9D, $9E, $D7, $D7, $D7, $D7, $97, $24, $20, $20
    row_end

silly_nt_row_119:
    row_begin
    row_fill_d7 4
    row_fill97 3
    row_lit $30, $20, $20, $31, $0B, $0C, $06, $D7, $D7, $97, $97, $AC, $A9, $A6, $AB, $D7
    row_lit $D7, $22, $23, $D7, $D7, $97, $30, $20, $20
    row_end

silly_nt_row_120:
    row_begin
    row_fill_d7 4
    row_fill97 4
    row_lit $D7, $21, $20, $31, $0B, $0C, $06, $D7, $97, $B1, $A9, $A6, $AB
    row_fill_d7 3
    row_lit $59, $5A, $D7, $D7, $97, $97, $24, $20
    row_end

silly_nt_row_121:
    row_begin
    row_lit $D7, $D7, $A2, $85, $EC, $ED, $97, $97, $D7, $D7, $20, $20, $31, $0B, $0C, $06
    row_lit $B1, $A9, $A6, $AB
    row_fill_d7 4
    row_lit $5B, $5C, $A2, $85, $EC, $ED, $30, $20
    row_end

silly_nt_row_122:
    row_begin
    row_lit $A2, $85
    row_alt16 4
    row_lit $EC, $ED
    row_fill20 5
    row_lit $31, $0B, $17, $16, $A6, $AB
    row_fill_d7 5
    row_lit $A2, $85
    row_alt16 4
    row_lit $EC, $78
    row_end

silly_nt_row_123:
    row_begin
    row_alt16 8
    row_lit $83, $78, $20, $20, $20, $AC, $A9, $17, $16, $0C, $06
    row_fill_d7 3
    row_lit $A2, $85
    row_alt16 8
    row_end

silly_nt_row_124:
    row_begin
    row_alt16 10
    row_lit $83, $78, $AC, $A9, $A6, $AB, $2B, $0B, $0C, $06, $A2, $85
    row_alt16 10
    row_end

silly_nt_row_125:
    row_begin
    row_alt16 11
    row_lit $B0, $A9, $A6, $AB, $D7, $30, $31, $0B, $0C, $AD, $17
    row_alt16 10
    row_end

silly_nt_row_126:
    row_begin
    row_alt16 10
    row_lit $A8, $A9, $A6, $AB, $D7, $D7, $97, $20, $31, $0B, $0C, $AF
    row_alt16 10
    row_end

silly_nt_row_127:
    row_begin
    row_alt16 9
    row_lit $B0, $A9, $A6, $AB, $D7, $A2, $85, $EC, $78, $20, $31, $0B, $0C, $AD, $17
    row_alt16 8
    row_end

silly_nt_row_128:
    row_begin
    row_alt16 8
    row_lit $A8, $A9, $A6, $AB, $A2, $85
    row_alt16 4
    row_lit $83, $78, $31, $0B, $0C, $AF
    row_alt16 8
    row_end

silly_nt_row_129:
    row_begin
    row_alt16 9
    row_lit $A6, $A7, $85, $16, $17, $9D, $9E, $44, $9C, $16, $17, $83, $AA, $0B, $17
    row_alt16 8
    row_end

silly_nt_row_130:
    row_begin
    row_alt16 12
    row_lit $9D, $9E, $D7, $D7, $30, $20, $9B, $9C
    row_alt16 12
    row_end

silly_nt_row_131:
    row_begin
    row_alt16 10
    row_lit $9D, $9E
    row_fill_d7 4
    row_lit $97, $24, $20, $20, $9B, $9C
    row_alt16 10
    row_end

silly_nt_row_132:
    row_begin
    row_alt16 10
    row_lit $12, $AE
    row_fill_d7 4
    row_lit $97, $30, $20, $20, $A4, $A5
    row_alt16 10
    row_end

silly_nt_row_133:
    row_begin
    row_alt16 6
    row_lit $9D, $9E, $44, $9C, $16, $17, $12, $AE, $A2, $85, $EC, $ED, $A4, $A5, $16, $17
    row_lit $9D, $9E, $44, $9C
    row_alt16 6
    row_end

silly_nt_row_134:
    row_begin
    row_alt16 4
    row_lit $9D, $9E, $D7, $D7, $30, $20, $9B, $9C
    row_alt16 8
    row_lit $9D, $9E, $D7, $D7, $30, $20, $9B, $9C
    row_alt16 4
    row_end

silly_nt_row_135:
    row_begin
    row_lit $16, $17, $9D, $9E
    row_fill_d7 4
    row_lit $97, $24, $A4, $A5
    row_alt16 8
    row_lit $12, $AE, $D7, $D7, $97, $EF, $20, $20, $9B, $9C, $16, $17
    row_end

silly_nt_row_136:
    row_begin
    row_lit $9D, $9E, $D7, $81, $5D, $62, $D7, $D7, $97, $30, $9B, $9C
    row_alt16 8
    row_lit $9D, $9E, $D7, $D7, $97, $97, $24, $20, $D7, $D7, $9B, $9C
    row_end

silly_nt_row_137:
    row_begin
    row_fill_d7 3
    row_lit $63, $65, $66, $D7, $D7, $97, $97, $20, $20, $9B, $9C, $16, $17, $16, $17, $9D
    row_lit $9E
    row_fill_d7 4
    row_lit $97, $97, $30, $20, $D7, $21, $20, $20
    row_end

silly_nt_row_138:
    row_begin
    row_fill_d7 3
    row_lit $67, $65, $68, $D7, $D7, $97, $97
    row_fill_d7 4
    row_lit $9B, $9C, $9D, $9E
    row_fill_d7 6
    row_fill97 3
    row_lit $EE, $EF
    row_fill20 3
    row_end

silly_nt_row_139:
    row_begin
    row_fill_d7 3
    row_lit $69, $6A, $6B, $D7, $D7, $97, $97, $D7, $22, $23, $D7, $20, $20
    row_fill_d7 3
    row_lit $22, $23
    row_fill_d7 3
    row_fill97 5
    row_lit $24, $20, $20
    row_end

silly_attr_rows:  .word silly_attr_row_00, silly_attr_row_01, silly_attr_row_02, silly_attr_row_03
    .word silly_attr_row_04, silly_attr_row_05, silly_attr_row_06, silly_attr_row_07
    .word silly_attr_row_08, silly_attr_row_09, silly_attr_row_10, silly_attr_row_10
    .word silly_attr_row_10, silly_attr_row_13, silly_attr_row_14, silly_attr_row_15
    .word silly_attr_row_16, silly_attr_row_17, silly_attr_row_18, silly_attr_row_19
    .word silly_attr_row_20, silly_attr_row_21, silly_attr_row_22, silly_attr_row_23
    .word silly_attr_row_24, silly_attr_row_24, silly_attr_row_24, silly_attr_row_27
    .word silly_attr_row_28, silly_attr_row_29, silly_attr_row_30, silly_attr_row_31
    .word silly_attr_row_31, silly_attr_row_31, silly_attr_row_34

silly_attr_row_00:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_01:
    attr_quad 2, 2, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_02:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_03:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 0
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 0

silly_attr_row_04:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_05:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_06:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0
    attr_quad 1, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_07:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_08:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_09:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0

silly_attr_row_10:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_13:
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0
    attr_quad 1, 1, 0, 0

silly_attr_row_14:
    attr_quad 2, 0, 2, 0
    attr_quad 0, 2, 0, 2
    attr_quad 2, 0, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 0, 0
    attr_quad 1, 1, 1, 1

silly_attr_row_15:
    attr_quad 0, 0, 0, 2
    attr_quad 0, 2, 0, 0
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 0
    attr_quad 1, 1, 0, 0

silly_attr_row_16:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_17:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 2, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_18:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 3
    attr_quad 0, 0, 3, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_19:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 3
    attr_quad 0, 0, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 0, 3, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1

silly_attr_row_20:
    attr_quad 2, 2, 2, 2
    attr_quad 0, 3, 0, 0
    attr_quad 3, 3, 0, 0
    attr_quad 3, 3, 0, 1
    attr_quad 3, 3, 3, 3
    attr_quad 3, 0, 0, 0
    attr_quad 1, 1, 0, 0
    attr_quad 0, 0, 1, 1

silly_attr_row_21:
    attr_quad 2, 2, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 1
    attr_quad 0, 1, 0, 3
    attr_quad 3, 0, 3, 0
    attr_quad 2, 0, 2, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 0

silly_attr_row_22:
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 3, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 2, 2
    attr_quad 0, 0, 2, 2

silly_attr_row_23:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 1, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 0, 0
    attr_quad 2, 2, 2, 2

silly_attr_row_24:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_27:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_28:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 2, 2

silly_attr_row_29:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0
    attr_quad 0, 2, 0, 0

silly_attr_row_30:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_31:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

silly_attr_row_34:
    attr_quad 0, 1, 0, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 2
    attr_quad 0, 0, 2, 0
    attr_quad 0, 0, 0, 1
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 0, 0, 0

silly_sprite_rows_lo:  .byte <silly_sprite_row_00, <silly_sprite_row_01, <silly_sprite_row_02, <silly_sprite_row_03
    .byte <silly_sprite_row_04, <silly_sprite_row_05, <silly_sprite_row_06, <silly_sprite_row_07
    .byte <silly_sprite_row_08, <silly_sprite_row_09, <silly_sprite_row_10, <silly_sprite_row_11
    .byte <silly_sprite_row_12, <silly_sprite_row_13, <silly_sprite_row_14, <silly_sprite_row_15
    .byte <silly_sprite_row_16, <silly_sprite_row_17, <silly_sprite_row_18, <silly_sprite_row_19
    .byte <silly_sprite_row_20, <silly_sprite_row_21, <silly_sprite_row_22, <silly_sprite_row_23
    .byte <silly_sprite_row_24, <silly_sprite_row_25, <silly_sprite_row_26, <silly_sprite_row_27
    .byte <silly_sprite_row_28, <silly_sprite_row_29, <silly_sprite_row_30, <silly_sprite_row_31
    .byte <silly_sprite_row_32, <silly_sprite_row_33, <silly_sprite_row_34, <silly_sprite_row_35
    .byte <silly_sprite_row_36, <silly_sprite_row_37, <silly_sprite_row_38, <silly_sprite_row_39
    .byte <silly_sprite_row_40, <silly_sprite_row_41, <silly_sprite_row_42, <silly_sprite_row_43
    .byte <silly_sprite_row_44, <silly_sprite_row_45, <silly_sprite_row_46, <silly_sprite_row_47
    .byte <silly_sprite_row_48, <silly_sprite_row_49, <silly_sprite_row_50, <silly_sprite_row_51
    .byte <silly_sprite_row_52, <silly_sprite_row_53, <silly_sprite_row_54, <silly_sprite_row_55
    .byte <silly_sprite_row_56, <silly_sprite_row_57, <silly_sprite_row_58, <silly_sprite_row_59
    .byte <silly_sprite_row_60, <silly_sprite_row_61, <silly_sprite_row_62, <silly_sprite_row_63
    .byte <silly_sprite_row_64, <silly_sprite_row_65, <silly_sprite_row_66, <silly_sprite_row_67
    .byte <silly_sprite_row_68, <silly_sprite_row_69, <silly_sprite_row_70, <silly_sprite_row_71
    .byte <silly_sprite_row_72, <silly_sprite_row_73, <silly_sprite_row_74, <silly_sprite_row_75
    .byte <silly_sprite_row_76, <silly_sprite_row_77, <silly_sprite_row_78, <silly_sprite_row_79
    .byte <silly_sprite_row_80, <silly_sprite_row_81, <silly_sprite_row_82, <silly_sprite_row_83
    .byte <silly_sprite_row_84, <silly_sprite_row_85, <silly_sprite_row_86, <silly_sprite_row_87
    .byte <silly_sprite_row_88, <silly_sprite_row_89, <silly_sprite_row_90, <silly_sprite_row_91
    .byte <silly_sprite_row_92, <silly_sprite_row_93, <silly_sprite_row_94, <silly_sprite_row_95
    .byte <silly_sprite_row_96, <silly_sprite_row_97, <silly_sprite_row_98, <silly_sprite_row_99
    .byte <silly_sprite_row_100, <silly_sprite_row_101, <silly_sprite_row_102, <silly_sprite_row_103
    .byte <silly_sprite_row_104, <silly_sprite_row_105, <silly_sprite_row_106, <silly_sprite_row_107
    .byte <silly_sprite_row_108, <silly_sprite_row_109, <silly_sprite_row_110, <silly_sprite_row_111
    .byte <silly_sprite_row_112, <silly_sprite_row_113, <silly_sprite_row_114, <silly_sprite_row_115
    .byte <silly_sprite_row_116, <silly_sprite_row_117, <silly_sprite_row_118, <silly_sprite_row_119
    .byte <silly_sprite_row_120, <silly_sprite_row_121, <silly_sprite_row_122, <silly_sprite_row_123
    .byte <silly_sprite_row_124, <silly_sprite_row_125, <silly_sprite_row_126, <silly_sprite_row_127
    .byte <silly_sprite_row_128, <silly_sprite_row_129, <silly_sprite_row_130, <silly_sprite_row_131
    .byte <silly_sprite_row_132, <silly_sprite_row_133, <silly_sprite_row_134, <silly_sprite_row_135
    .byte <silly_sprite_row_136, <silly_sprite_row_137, <silly_sprite_row_138, <silly_sprite_row_139
    .byte <silly_sprite_row_140, <silly_sprite_row_141, <silly_sprite_row_142, <silly_sprite_row_143

silly_sprite_rows_hi:  .byte >silly_sprite_row_00, >silly_sprite_row_01, >silly_sprite_row_02, >silly_sprite_row_03
    .byte >silly_sprite_row_04, >silly_sprite_row_05, >silly_sprite_row_06, >silly_sprite_row_07
    .byte >silly_sprite_row_08, >silly_sprite_row_09, >silly_sprite_row_10, >silly_sprite_row_11
    .byte >silly_sprite_row_12, >silly_sprite_row_13, >silly_sprite_row_14, >silly_sprite_row_15
    .byte >silly_sprite_row_16, >silly_sprite_row_17, >silly_sprite_row_18, >silly_sprite_row_19
    .byte >silly_sprite_row_20, >silly_sprite_row_21, >silly_sprite_row_22, >silly_sprite_row_23
    .byte >silly_sprite_row_24, >silly_sprite_row_25, >silly_sprite_row_26, >silly_sprite_row_27
    .byte >silly_sprite_row_28, >silly_sprite_row_29, >silly_sprite_row_30, >silly_sprite_row_31
    .byte >silly_sprite_row_32, >silly_sprite_row_33, >silly_sprite_row_34, >silly_sprite_row_35
    .byte >silly_sprite_row_36, >silly_sprite_row_37, >silly_sprite_row_38, >silly_sprite_row_39
    .byte >silly_sprite_row_40, >silly_sprite_row_41, >silly_sprite_row_42, >silly_sprite_row_43
    .byte >silly_sprite_row_44, >silly_sprite_row_45, >silly_sprite_row_46, >silly_sprite_row_47
    .byte >silly_sprite_row_48, >silly_sprite_row_49, >silly_sprite_row_50, >silly_sprite_row_51
    .byte >silly_sprite_row_52, >silly_sprite_row_53, >silly_sprite_row_54, >silly_sprite_row_55
    .byte >silly_sprite_row_56, >silly_sprite_row_57, >silly_sprite_row_58, >silly_sprite_row_59
    .byte >silly_sprite_row_60, >silly_sprite_row_61, >silly_sprite_row_62, >silly_sprite_row_63
    .byte >silly_sprite_row_64, >silly_sprite_row_65, >silly_sprite_row_66, >silly_sprite_row_67
    .byte >silly_sprite_row_68, >silly_sprite_row_69, >silly_sprite_row_70, >silly_sprite_row_71
    .byte >silly_sprite_row_72, >silly_sprite_row_73, >silly_sprite_row_74, >silly_sprite_row_75
    .byte >silly_sprite_row_76, >silly_sprite_row_77, >silly_sprite_row_78, >silly_sprite_row_79
    .byte >silly_sprite_row_80, >silly_sprite_row_81, >silly_sprite_row_82, >silly_sprite_row_83
    .byte >silly_sprite_row_84, >silly_sprite_row_85, >silly_sprite_row_86, >silly_sprite_row_87
    .byte >silly_sprite_row_88, >silly_sprite_row_89, >silly_sprite_row_90, >silly_sprite_row_91
    .byte >silly_sprite_row_92, >silly_sprite_row_93, >silly_sprite_row_94, >silly_sprite_row_95
    .byte >silly_sprite_row_96, >silly_sprite_row_97, >silly_sprite_row_98, >silly_sprite_row_99
    .byte >silly_sprite_row_100, >silly_sprite_row_101, >silly_sprite_row_102, >silly_sprite_row_103
    .byte >silly_sprite_row_104, >silly_sprite_row_105, >silly_sprite_row_106, >silly_sprite_row_107
    .byte >silly_sprite_row_108, >silly_sprite_row_109, >silly_sprite_row_110, >silly_sprite_row_111
    .byte >silly_sprite_row_112, >silly_sprite_row_113, >silly_sprite_row_114, >silly_sprite_row_115
    .byte >silly_sprite_row_116, >silly_sprite_row_117, >silly_sprite_row_118, >silly_sprite_row_119
    .byte >silly_sprite_row_120, >silly_sprite_row_121, >silly_sprite_row_122, >silly_sprite_row_123
    .byte >silly_sprite_row_124, >silly_sprite_row_125, >silly_sprite_row_126, >silly_sprite_row_127
    .byte >silly_sprite_row_128, >silly_sprite_row_129, >silly_sprite_row_130, >silly_sprite_row_131
    .byte >silly_sprite_row_132, >silly_sprite_row_133, >silly_sprite_row_134, >silly_sprite_row_135
    .byte >silly_sprite_row_136, >silly_sprite_row_137, >silly_sprite_row_138, >silly_sprite_row_139
    .byte >silly_sprite_row_140, >silly_sprite_row_141, >silly_sprite_row_142, >silly_sprite_row_143

silly_sprite_row_00:
    sprite_row_end

silly_sprite_row_01:
    sprite_row_end

silly_sprite_row_02:
    sprite_row_end

silly_sprite_row_03:
    sprite_row_end

silly_sprite_row_04:
    sprite_row_end

silly_sprite_row_05:
    sprite_row_end

silly_sprite_row_06:
    sprite_row_end

silly_sprite_row_07:
    sprite_row_end

silly_sprite_row_08:
    sprite_row_end

silly_sprite_row_09:
    sprite_row_end

silly_sprite_row_10:
    sprite_row_end

silly_sprite_row_11:
    sprite_row_end

silly_sprite_row_12:
    sprite_row_end

silly_sprite_row_13:
    sprite_row_end

silly_sprite_row_14:
    sprite_row_end

silly_sprite_row_15:
    sprite_row_end

silly_sprite_row_16:
    sprite_row_end

silly_sprite_row_17:
    sprite_row_end

silly_sprite_row_18:
    sprite_row_end

silly_sprite_row_19:
    sprite_row_end

silly_sprite_row_20:
    sprite_row_end

silly_sprite_row_21:
    sprite_row_end

silly_sprite_row_22:
    sprite_row_end

silly_sprite_row_23:
    sprite_row_end

silly_sprite_row_24:
    sprite_row_end

silly_sprite_row_25:
    sprite_row_end

silly_sprite_row_26:
    sprite_row_end

silly_sprite_row_27:
    sprite_row_end

silly_sprite_row_28:
    sprite_row_end

silly_sprite_row_29:
    sprite_row_end

silly_sprite_row_30:
    sprite_row_end

silly_sprite_row_31:
    sprite_row_end

silly_sprite_row_32:
    sprite_row_end

silly_sprite_row_33:
    sprite_row_end

silly_sprite_row_34:
    sprite_row_end

silly_sprite_row_35:
    sprite_row_end

silly_sprite_row_36:
    sprite_row_end

silly_sprite_row_37:
    sprite_row_end

silly_sprite_row_38:
    sprite_row_end

silly_sprite_row_39:
    sprite_row_end

silly_sprite_row_40:
    sprite_row_end

silly_sprite_row_41:
    sprite_row_end

silly_sprite_row_42:
    sprite_row_end

silly_sprite_row_43:
    sprite_row_end

silly_sprite_row_44:
    sprite_row_end

silly_sprite_row_45:
    sprite_row_end

silly_sprite_row_46:
    sprite_row_end

silly_sprite_row_47:
    sprite_row_end

silly_sprite_row_48:
    sprite_row_end

silly_sprite_row_49:
    sprite_row_end

silly_sprite_row_50:
    sprite_row_end

silly_sprite_row_51:
    sprite_row_end

silly_sprite_row_52:
    sprite_row_end

silly_sprite_row_53:
    sprite_row_end

silly_sprite_row_54:
    sprite_row_end

silly_sprite_row_55:
    sprite_row_end

silly_sprite_row_56:
    sprite_row_end

silly_sprite_row_57:
    sprite_row_end

silly_sprite_row_58:
    sprite_row_end

silly_sprite_row_59:
    sprite_row_end

silly_sprite_row_60:
    sprite_row_end

silly_sprite_row_61:
    sprite_row_end

silly_sprite_row_62:
    sprite_row_end

silly_sprite_row_63:
    sprite_row_end

silly_sprite_row_64:
    sprite_row_end

silly_sprite_row_65:
    sprite_row_end

silly_sprite_row_66:
    sprite_row_end

silly_sprite_row_67:
    sprite_row_end

silly_sprite_row_68:
    sprite_row_end

silly_sprite_row_69:
    sprite_row_end

silly_sprite_row_70:
    sprite_row_end

silly_sprite_row_71:
    sprite_row_end

silly_sprite_row_72:
    sprite_row_end

silly_sprite_row_73:
    sprite_row_end

silly_sprite_row_74:
    row_sprite $20, OAM_PAL_0, $70
    row_sprite $21, OAM_PAL_0, $78
    row_sprite $24, OAM_PAL_0, $80
    row_sprite $26, OAM_PAL_0, $88
    sprite_row_end

silly_sprite_row_75:
    row_sprite $28, OAM_PAL_0, $68
    row_sprite $1F, OAM_PAL_0, $70
    row_sprite $27, OAM_PAL_0, $80
    row_sprite $25, OAM_PAL_0, $88
    sprite_row_end

silly_sprite_row_76:
    sprite_row_end

silly_sprite_row_77:
    sprite_row_end

silly_sprite_row_78:
    row_sprite $23, OAM_PAL_0, $30
    row_sprite $29, OAM_PAL_0, $68
    row_sprite $2A, OAM_PAL_0, $70
    row_sprite $2B, OAM_PAL_0, $78
    sprite_row_end

silly_sprite_row_79:
    sprite_row_end

silly_sprite_row_80:
    row_sprite $2C, OAM_PAL_0, $70
    row_sprite $22, OAM_PAL_0, $78
    sprite_row_end

silly_sprite_row_81:
    sprite_row_end

silly_sprite_row_82:
    sprite_row_end

silly_sprite_row_83:
    sprite_row_end

silly_sprite_row_84:
    sprite_row_end

silly_sprite_row_85:
    row_sprite $30, OAM_PAL_3, $78
    row_sprite $2F, OAM_PAL_3, $80
    sprite_row_end

silly_sprite_row_86:
    sprite_row_end

silly_sprite_row_87:
    sprite_row_end

silly_sprite_row_88:
    row_sprite $2D, OAM_PAL_3, $70
    row_sprite $2E, OAM_PAL_3, $78
    sprite_row_end

silly_sprite_row_89:
    sprite_row_end

silly_sprite_row_90:
    sprite_row_end

silly_sprite_row_91:
    sprite_row_end

silly_sprite_row_92:
    sprite_row_end

silly_sprite_row_93:
    sprite_row_end

silly_sprite_row_94:
    sprite_row_end

silly_sprite_row_95:
    sprite_row_end

silly_sprite_row_96:
    sprite_row_end

silly_sprite_row_97:
    sprite_row_end

silly_sprite_row_98:
    sprite_row_end

silly_sprite_row_99:
    sprite_row_end

silly_sprite_row_100:
    sprite_row_end

silly_sprite_row_101:
    sprite_row_end

silly_sprite_row_102:
    sprite_row_end

silly_sprite_row_103:
    sprite_row_end

silly_sprite_row_104:
    sprite_row_end

silly_sprite_row_105:
    sprite_row_end

silly_sprite_row_106:
    sprite_row_end

silly_sprite_row_107:
    sprite_row_end

silly_sprite_row_108:
    sprite_row_end

silly_sprite_row_109:
    sprite_row_end

silly_sprite_row_110:
    sprite_row_end

silly_sprite_row_111:
    sprite_row_end

silly_sprite_row_112:
    sprite_row_end

silly_sprite_row_113:
    sprite_row_end

silly_sprite_row_114:
    sprite_row_end

silly_sprite_row_115:
    sprite_row_end

silly_sprite_row_116:
    sprite_row_end

silly_sprite_row_117:
    sprite_row_end

silly_sprite_row_118:
    sprite_row_end

silly_sprite_row_119:
    sprite_row_end

silly_sprite_row_120:
    sprite_row_end

silly_sprite_row_121:
    sprite_row_end

silly_sprite_row_122:
    sprite_row_end

silly_sprite_row_123:
    sprite_row_end

silly_sprite_row_124:
    sprite_row_end

silly_sprite_row_125:
    sprite_row_end

silly_sprite_row_126:
    sprite_row_end

silly_sprite_row_127:
    sprite_row_end

silly_sprite_row_128:
    sprite_row_end

silly_sprite_row_129:
    sprite_row_end

silly_sprite_row_130:
    sprite_row_end

silly_sprite_row_131:
    sprite_row_end

silly_sprite_row_132:
    sprite_row_end

silly_sprite_row_133:
    sprite_row_end

silly_sprite_row_134:
    sprite_row_end

silly_sprite_row_135:
    sprite_row_end

silly_sprite_row_136:
    sprite_row_end

silly_sprite_row_137:
    sprite_row_end

silly_sprite_row_138:
    sprite_row_end

silly_sprite_row_139:
    sprite_row_end

silly_sprite_row_140:
    sprite_row_end

silly_sprite_row_141:
    sprite_row_end

silly_sprite_row_142:
    sprite_row_end

silly_sprite_row_143:
    sprite_row_end

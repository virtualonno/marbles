; Bank 2: NT and attribute directories, rows and sprite payloads.
; NT pointers use parallel low/high arrays. Attribute words select
; eight-byte windows; sprite rows contain (tile, attributes, X)*, 0.

beginner_nt_rows_lo:  .byte <beginner_nt_row_00, <beginner_nt_row_01, <beginner_nt_row_02, <beginner_nt_row_03
    .byte <beginner_nt_row_04, <beginner_nt_row_05, <beginner_nt_row_06, <beginner_nt_row_07
    .byte <beginner_nt_row_08, <beginner_nt_row_09, <beginner_nt_row_10, <beginner_nt_row_11
    .byte <beginner_nt_row_12, <beginner_nt_row_13, <beginner_nt_row_14, <beginner_nt_row_15
    .byte <beginner_nt_row_16, <beginner_nt_row_17, <beginner_nt_row_18, <beginner_nt_row_19
    .byte <beginner_nt_row_20, <beginner_nt_row_21, <beginner_nt_row_22, <beginner_nt_row_23
    .byte <beginner_nt_row_24, <beginner_nt_row_25, <beginner_nt_row_26, <beginner_nt_row_27
    .byte <beginner_nt_row_28, <beginner_nt_row_29, <beginner_nt_row_30, <beginner_nt_row_31
    .byte <beginner_nt_row_32, <beginner_nt_row_33, <beginner_nt_row_34, <beginner_nt_row_35
    .byte <beginner_nt_row_36, <beginner_nt_row_37, <beginner_nt_row_38, <beginner_nt_row_39
    .byte <beginner_nt_row_40, <beginner_nt_row_41, <beginner_nt_row_42, <beginner_nt_row_43
    .byte <beginner_nt_row_44, <beginner_nt_row_45, <beginner_nt_row_46, <beginner_nt_row_47
    .byte <beginner_nt_row_48, <beginner_nt_row_49, <beginner_nt_row_50, <beginner_nt_row_51
    .byte <beginner_nt_row_52, <beginner_nt_row_53, <beginner_nt_row_54, <beginner_nt_row_55
    .byte <beginner_nt_row_56, <beginner_nt_row_57, <beginner_nt_row_58, <beginner_nt_row_59
    .byte <beginner_nt_row_60, <beginner_nt_row_61, <beginner_nt_row_62, <beginner_nt_row_63
    .byte <beginner_nt_row_64, <beginner_nt_row_65, <beginner_nt_row_66, <beginner_nt_row_67
    .byte <beginner_nt_row_68, <beginner_nt_row_69, <beginner_nt_row_70, <beginner_nt_row_71
    .byte <beginner_nt_row_72, <beginner_nt_row_73, <beginner_nt_row_74, <beginner_nt_row_75
    .byte <beginner_nt_row_76, <beginner_nt_row_77, <beginner_nt_row_78, <beginner_nt_row_79
    .byte <beginner_nt_row_80, <beginner_nt_row_81, <beginner_nt_row_82, <beginner_nt_row_83
    .byte <beginner_nt_row_84, <beginner_nt_row_85, <beginner_nt_row_86, <beginner_nt_row_87
    .byte <beginner_nt_row_88, <beginner_nt_row_89, <beginner_nt_row_90, <beginner_nt_row_91
    .byte <beginner_nt_row_92, <beginner_nt_row_93, <beginner_nt_row_94, <beginner_nt_row_95
    .byte <beginner_nt_row_96, <beginner_nt_row_97, <beginner_nt_row_98, <beginner_nt_row_99
    .byte <beginner_nt_row_100, <beginner_nt_row_101, <beginner_nt_row_102, <beginner_nt_row_103
    .byte <beginner_nt_row_104, <beginner_nt_row_105, <beginner_nt_row_106, <beginner_nt_row_107
    .byte <beginner_nt_row_108, <beginner_nt_row_109, <beginner_nt_row_110, <beginner_nt_row_111
    .byte <beginner_nt_row_112, <beginner_nt_row_113, <beginner_nt_row_114, <beginner_nt_row_115
    .byte <beginner_nt_row_116, <beginner_nt_row_117, <beginner_nt_row_118, <beginner_nt_row_119
    .byte <beginner_nt_row_120, <beginner_nt_row_121, <beginner_nt_row_122, <beginner_nt_row_123
    .byte <beginner_nt_row_124, <beginner_nt_row_125, <beginner_nt_row_126, <beginner_nt_row_127
    .byte <beginner_nt_row_128, <beginner_nt_row_129, <beginner_nt_row_130, <beginner_nt_row_131
    .byte <beginner_nt_row_132, <beginner_nt_row_133, <beginner_nt_row_134, <beginner_nt_row_135
    .byte <beginner_nt_row_136, <beginner_nt_row_137, <beginner_nt_row_138, <beginner_nt_row_139
    .byte <beginner_nt_row_140, <beginner_nt_row_141, <beginner_nt_row_142, <beginner_nt_row_143
    .byte <beginner_nt_row_144, <beginner_nt_row_145, <beginner_nt_row_146, <beginner_nt_row_147
    .byte <beginner_nt_row_148, <beginner_nt_row_149, <beginner_nt_row_150, <beginner_nt_row_151
    .byte <beginner_nt_row_152, <beginner_nt_row_153, <beginner_nt_row_154, <beginner_nt_row_155
    .byte <beginner_nt_row_156, <beginner_nt_row_157, <beginner_nt_row_158, <beginner_nt_row_159
    .byte <beginner_nt_row_159, <beginner_nt_row_159, <beginner_nt_row_159, <beginner_nt_row_159
    .byte <beginner_nt_row_159, <beginner_nt_row_159

beginner_nt_rows_hi:  .byte >beginner_nt_row_00, >beginner_nt_row_01, >beginner_nt_row_02, >beginner_nt_row_03
    .byte >beginner_nt_row_04, >beginner_nt_row_05, >beginner_nt_row_06, >beginner_nt_row_07
    .byte >beginner_nt_row_08, >beginner_nt_row_09, >beginner_nt_row_10, >beginner_nt_row_11
    .byte >beginner_nt_row_12, >beginner_nt_row_13, >beginner_nt_row_14, >beginner_nt_row_15
    .byte >beginner_nt_row_16, >beginner_nt_row_17, >beginner_nt_row_18, >beginner_nt_row_19
    .byte >beginner_nt_row_20, >beginner_nt_row_21, >beginner_nt_row_22, >beginner_nt_row_23
    .byte >beginner_nt_row_24, >beginner_nt_row_25, >beginner_nt_row_26, >beginner_nt_row_27
    .byte >beginner_nt_row_28, >beginner_nt_row_29, >beginner_nt_row_30, >beginner_nt_row_31
    .byte >beginner_nt_row_32, >beginner_nt_row_33, >beginner_nt_row_34, >beginner_nt_row_35
    .byte >beginner_nt_row_36, >beginner_nt_row_37, >beginner_nt_row_38, >beginner_nt_row_39
    .byte >beginner_nt_row_40, >beginner_nt_row_41, >beginner_nt_row_42, >beginner_nt_row_43
    .byte >beginner_nt_row_44, >beginner_nt_row_45, >beginner_nt_row_46, >beginner_nt_row_47
    .byte >beginner_nt_row_48, >beginner_nt_row_49, >beginner_nt_row_50, >beginner_nt_row_51
    .byte >beginner_nt_row_52, >beginner_nt_row_53, >beginner_nt_row_54, >beginner_nt_row_55
    .byte >beginner_nt_row_56, >beginner_nt_row_57, >beginner_nt_row_58, >beginner_nt_row_59
    .byte >beginner_nt_row_60, >beginner_nt_row_61, >beginner_nt_row_62, >beginner_nt_row_63
    .byte >beginner_nt_row_64, >beginner_nt_row_65, >beginner_nt_row_66, >beginner_nt_row_67
    .byte >beginner_nt_row_68, >beginner_nt_row_69, >beginner_nt_row_70, >beginner_nt_row_71
    .byte >beginner_nt_row_72, >beginner_nt_row_73, >beginner_nt_row_74, >beginner_nt_row_75
    .byte >beginner_nt_row_76, >beginner_nt_row_77, >beginner_nt_row_78, >beginner_nt_row_79
    .byte >beginner_nt_row_80, >beginner_nt_row_81, >beginner_nt_row_82, >beginner_nt_row_83
    .byte >beginner_nt_row_84, >beginner_nt_row_85, >beginner_nt_row_86, >beginner_nt_row_87
    .byte >beginner_nt_row_88, >beginner_nt_row_89, >beginner_nt_row_90, >beginner_nt_row_91
    .byte >beginner_nt_row_92, >beginner_nt_row_93, >beginner_nt_row_94, >beginner_nt_row_95
    .byte >beginner_nt_row_96, >beginner_nt_row_97, >beginner_nt_row_98, >beginner_nt_row_99
    .byte >beginner_nt_row_100, >beginner_nt_row_101, >beginner_nt_row_102, >beginner_nt_row_103
    .byte >beginner_nt_row_104, >beginner_nt_row_105, >beginner_nt_row_106, >beginner_nt_row_107
    .byte >beginner_nt_row_108, >beginner_nt_row_109, >beginner_nt_row_110, >beginner_nt_row_111
    .byte >beginner_nt_row_112, >beginner_nt_row_113, >beginner_nt_row_114, >beginner_nt_row_115
    .byte >beginner_nt_row_116, >beginner_nt_row_117, >beginner_nt_row_118, >beginner_nt_row_119
    .byte >beginner_nt_row_120, >beginner_nt_row_121, >beginner_nt_row_122, >beginner_nt_row_123
    .byte >beginner_nt_row_124, >beginner_nt_row_125, >beginner_nt_row_126, >beginner_nt_row_127
    .byte >beginner_nt_row_128, >beginner_nt_row_129, >beginner_nt_row_130, >beginner_nt_row_131
    .byte >beginner_nt_row_132, >beginner_nt_row_133, >beginner_nt_row_134, >beginner_nt_row_135
    .byte >beginner_nt_row_136, >beginner_nt_row_137, >beginner_nt_row_138, >beginner_nt_row_139
    .byte >beginner_nt_row_140, >beginner_nt_row_141, >beginner_nt_row_142, >beginner_nt_row_143
    .byte >beginner_nt_row_144, >beginner_nt_row_145, >beginner_nt_row_146, >beginner_nt_row_147
    .byte >beginner_nt_row_148, >beginner_nt_row_149, >beginner_nt_row_150, >beginner_nt_row_151
    .byte >beginner_nt_row_152, >beginner_nt_row_153, >beginner_nt_row_154, >beginner_nt_row_155
    .byte >beginner_nt_row_156, >beginner_nt_row_157, >beginner_nt_row_158, >beginner_nt_row_159
    .byte >beginner_nt_row_159, >beginner_nt_row_159, >beginner_nt_row_159, >beginner_nt_row_159
    .byte >beginner_nt_row_159, >beginner_nt_row_159

beginner_nt_row_00:
    row_begin
    row_blank 15
    row_blank 8
    row_lit $04, $05, $1F
    row_blank 6
    row_end

beginner_nt_row_01:
    row_begin
    row_blank 15
    row_blank 6
    row_lit $04, $05
    row_cycle_abc 3
    row_lit $1F
    row_blank 5
    row_end

beginner_nt_row_02:
    row_begin
    row_blank 11
    row_lit $04, $D3, $D4, $96
    row_blank 4
    row_lit $04, $05
    row_cycle_abc 6
    row_lit $1F
    row_blank 4
    row_end

beginner_nt_row_03:
    row_begin
    row_blank 9
    row_lit $04, $D3
    row_alt16 4
    row_lit $D4, $96, $04, $05
    row_cycle_abc 9
    row_lit $1F
    row_blank 3
    row_end

beginner_nt_row_04:
    row_begin
    row_blank 7
    row_lit $04, $D3
    row_alt16 7
    row_lit $0C
    row_cycle_abc 12
    row_lit $1F, $00, $00
    row_end

beginner_nt_row_05:
    row_begin
    row_blank 5
    row_lit $04, $D3
    row_alt16 7
    row_lit $0C, $0A, $0B, $21, $23, $22, $17
    row_cycle_abc 9
    row_lit $1F, $00
    row_end

beginner_nt_row_06:
    row_begin
    row_blank 3
    row_lit $04, $D3
    row_alt16 7
    row_lit $0C, $0A, $0B, $21, $23, $9D, $9E, $9B, $9C, $1C, $A3, $0B, $0C
    row_cycle_abc 6
    row_lit $1F
    row_end

beginner_nt_row_07:
    row_begin
    row_lit $00, $04, $D3
    row_alt16 7
    row_lit $0C, $0A, $0B, $21, $23, $9D, $9E, $20, $A4, $D4, $A5, $9D, $9E
    row_cycle_abc 9
    row_end

beginner_nt_row_08:
    row_begin
    row_lit $D3
    row_alt16 7
    row_lit $0C
    row_cycle_abc 4
    row_lit $9B, $9C, $D4, $A7, $AE, $23, $9D, $9E, $20, $20, $0C
    row_cycle_abc 7
    row_lit $A6
    row_end

beginner_nt_row_09:
    row_begin
    row_lit $17
    row_alt16 5
    row_lit $0C
    row_cycle_abc 6
    row_lit $25, $20, $9B, $9C, $9D, $9E
    row_fill20 4
    row_lit $0B, $0C
    row_cycle_abc 4
    row_lit $A6, $9E, $20
    row_end

beginner_nt_row_10:
    row_begin
    row_lit $17
    row_alt16 3
    row_lit $0C, $0A, $0B, $21, $23, $22, $17
    row_cycle_abc 3
    row_lit $25
    row_fill20 6
    row_lit $A4, $AB
    row_cycle_abc 6
    row_lit $25, $20, $A4
    row_end

beginner_nt_row_11:
    row_begin
    row_lit $17, $16, $0C, $0A, $0B, $21, $23, $9D, $9E, $9B, $9C, $1C, $A3, $0B, $0C, $25
    row_fill20 3
    row_lit $A4, $AB
    row_cycle_abc 8
    row_lit $21, $AC, $9D
    row_end

beginner_nt_row_12:
    row_begin
    row_lit $0C, $0A, $0B, $21, $23, $9D, $9E, $20, $A4, $D4, $D3, $9D, $9E
    row_cycle_abc 3
    row_lit $25, $A4, $AB
    row_cycle_abc 8
    row_lit $21, $23, $9D, $9E, $20
    row_end

beginner_nt_row_13:
    row_begin
    row_lit $0B, $0C, $0A, $9B, $9C, $D4, $A7, $AE, $23, $9D, $9E, $20, $20, $0C
    row_cycle_abc 12
    row_lit $8D, $16, $E8, $20, $A4, $AE
    row_end

beginner_nt_row_14:
    row_begin
    row_cycle_abc 3
    row_lit $25, $20, $9B, $9C, $9D, $9E
    row_fill20 4
    row_lit $0B, $0C
    row_cycle_abc 11
    row_lit $B0, $9B, $9C, $1C, $17, $9D
    row_end

beginner_nt_row_15:
    row_begin
    row_lit $0C
    row_cycle_abc 3
    row_lit $25
    row_fill20 6
    row_lit $A4, $AB
    row_cycle_abc 8
    row_lit $21, $A3, $0B, $0C, $0A, $65, $B0, $20, $9B, $9E, $20
    row_end

beginner_nt_row_16:
    row_begin
    row_lit $0B, $0C
    row_cycle_abc 3
    row_lit $25
    row_fill20 3
    row_lit $A4, $AB
    row_cycle_abc 8
    row_lit $21, $23, $9D, $9C, $16, $B1, $0C, $0A, $65, $B0
    row_fill20 3
    row_end

beginner_nt_row_17:
    row_begin
    row_cycle_abc 6
    row_lit $25, $A4, $AB
    row_cycle_abc 8
    row_lit $21, $23, $9D, $9E, $20, $20, $E7, $17, $B3, $0C, $0A, $65, $B0, $20, $A4
    row_end

beginner_nt_row_18:
    row_begin
    row_lit $0C
    row_cycle_abc 15
    row_lit $8D, $16, $E8, $20, $A4, $AE, $17, $9D, $9E, $20, $0B, $0C, $0A, $65, $AB, $0A
    row_end

beginner_nt_row_19:
    row_begin
    row_lit $0B, $0C
    row_cycle_abc 14
    row_lit $B0, $9B, $9C, $1C, $23, $9D, $9E
    row_fill20 3
    row_cycle_abc 6
    row_end

beginner_nt_row_20:
    row_begin
    row_cycle_abc 11
    row_lit $21, $A3, $0B, $0C, $0A, $65, $B0, $20, $9B, $9E
    row_fill20 4
    row_lit $A4, $0C
    row_cycle_abc 5
    row_end

beginner_nt_row_21:
    row_begin
    row_lit $0C
    row_cycle_abc 8
    row_lit $21, $23, $9D, $9C, $16, $B1, $0C, $0A, $65, $B0
    row_fill20 4
    row_lit $A4, $AB
    row_cycle_abc 5
    row_lit $17, $16
    row_end

beginner_nt_row_22:
    row_begin
    row_lit $0B, $0C, $0A, $A6, $4A, $0A, $0B, $21, $23, $9D, $9E, $20, $20, $E7, $17, $B3
    row_lit $0C, $0A, $65, $B0, $20, $A4, $AB
    row_cycle_abc 5
    row_lit $17
    row_alt16 3
    row_end

beginner_nt_row_23:
    row_begin
    row_lit $0A, $A6, $9E, $20, $4D, $4E, $8D, $16, $E8, $20, $A4, $AE, $17, $9D, $9E, $20
    row_lit $0B, $0C, $0A, $65, $AB
    row_cycle_abc 5
    row_lit $17
    row_alt16 5
    row_end

beginner_nt_row_24:
    row_begin
    row_lit $9E
    row_fill20 3
    row_lit $97, $51, $20, $9B, $9C, $1C, $23, $9D, $9E
    row_fill20 3
    row_cycle_abc 8
    row_lit $17
    row_alt16 7
    row_end

beginner_nt_row_25:
    row_begin
    row_fill20 4
    row_lit $97, $30
    row_fill20 3
    row_lit $9B, $9E
    row_fill20 4
    row_lit $A4, $0C
    row_cycle_abc 5
    row_lit $17
    row_alt16 9
    row_end

beginner_nt_row_26:
    row_begin
    row_fill20 4
    row_lit $97, $97, $24
    row_fill20 6
    row_lit $A4, $AB
    row_cycle_abc 5
    row_lit $17
    row_alt16 4
    row_lit $9D, $B2, $19, $15, $16, $17, $9D
    row_end

beginner_nt_row_27:
    row_begin
    row_fill20 4
    row_lit $97, $97, $30
    row_fill20 4
    row_lit $A4, $AB
    row_cycle_abc 5
    row_lit $17
    row_alt16 4
    row_lit $9D, $9E, $26, $0D, $0E, $03, $B4, $9E, $20
    row_end

beginner_nt_row_28:
    row_begin
    row_fill20 4
    row_lit $97, $97, $30
    row_fill20 3
    row_lit $4E
    row_cycle_abc 5
    row_lit $17
    row_alt16 4
    row_lit $9D, $9E, $20, $26, $0D, $0E, $03, $98, $99, $20, $20
    row_end

beginner_nt_row_29:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 3
    row_lit $A1, $4E, $0A, $0B, $17
    row_alt16 4
    row_lit $9D, $9E, $20, $20, $26, $0D, $0E, $03, $98, $99
    row_fill20 3
    row_end

beginner_nt_row_30:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 4
    row_lit $A1, $9C, $16, $17, $16, $17, $9D, $9E
    row_fill20 3
    row_lit $26, $0D, $0E, $03, $98, $99
    row_fill20 4
    row_end

beginner_nt_row_31:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 6
    row_lit $9B, $9C, $9D, $9E
    row_fill20 4
    row_lit $26, $0D, $0E, $03, $98, $99
    row_fill20 5
    row_end

beginner_nt_row_32:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 13
    row_lit $26, $0D, $0E, $03, $98, $99
    row_fill20 6
    row_end

beginner_nt_row_33:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 12
    row_lit $26, $0D, $0E, $03, $98, $99
    row_fill20 7
    row_end

beginner_nt_row_34:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 11
    row_lit $26, $0D, $0E, $03, $98, $99
    row_fill20 8
    row_end

beginner_nt_row_35:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 10
    row_lit $26, $0D, $0E, $03, $98, $99
    row_fill20 9
    row_end

beginner_nt_row_36:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 9
    row_lit $26, $0D, $0E, $03, $98, $99
    row_fill20 10
    row_end

beginner_nt_row_37:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 7
    row_lit $A4, $A5, $12, $13, $03, $98, $99
    row_fill20 11
    row_end

beginner_nt_row_38:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 5
    row_lit $79, $15, $16, $17, $16, $17, $12, $9A
    row_fill20 12
    row_end

beginner_nt_row_39:
    row_begin
    row_fill20 4
    row_fill97 3
    row_fill20 4
    row_lit $79, $7A, $03, $19, $15, $16, $0C, $0A, $65, $B0
    row_fill20 11
    row_end

beginner_nt_row_40:
    row_begin
    row_lit $20, $20, $A4, $A5, $EC, $ED, $97
    row_fill20 3
    row_lit $79, $7A, $03, $0D, $0E, $2A, $2B, $0B, $0C, $0A, $65, $B0
    row_fill20 10
    row_end

beginner_nt_row_41:
    row_begin
    row_lit $20, $20, $9B, $9C, $9D, $9E, $97, $20, $20, $79, $7A, $03, $0D, $0E, $2A, $20
    row_lit $30, $31, $0B, $0C, $0A, $65, $B0
    row_fill20 5
    row_lit $A4, $A5, $83, $78
    row_end

beginner_nt_row_42:
    row_begin
    row_lit $83, $78, $20, $EF, $20, $20, $EA, $A5, $B6, $7A, $03, $0D, $0E, $2A, $20, $20
    row_lit $97, $24, $31, $0B, $0C, $0A, $65, $B0
    row_fill20 4
    row_lit $9B, $9C, $9D, $9E
    row_end

beginner_nt_row_43:
    row_begin
    row_lit $9D, $9E, $20, $97, $20, $20, $9B, $B7, $B5, $03, $0D, $0E, $2A
    row_fill20 3
    row_lit $97, $30, $20, $31, $0B, $0C, $0A, $65, $B8, $A5, $83, $78, $EE, $EF, $20, $20
    row_end

beginner_nt_row_44:
    row_begin
    row_lit $20, $20, $A4, $EB, $83, $78, $79, $7A, $03, $0D, $0E, $2A
    row_fill20 4
    row_lit $97, $97, $24, $20, $31, $0B, $0C, $0A, $0B, $B9, $9D, $9E, $97, $97, $20, $20
    row_end

beginner_nt_row_45:
    row_begin
    row_lit $20, $20, $9B, $9C, $9D, $BA, $7A, $03, $0D, $0E, $2A
    row_fill20 3
    row_lit $A4, $A5, $EC, $ED, $30, $20, $20, $31, $0B, $0C, $0A, $BB, $B0, $20, $EA, $EB
    row_lit $83, $78
    row_end

beginner_nt_row_46:
    row_begin
    row_fill20 4
    row_lit $79, $7A, $03, $0D, $0E, $2A, $20, $20, $A4, $A5
    row_alt16 4
    row_lit $EC, $78, $20, $20, $31, $0B, $0C, $0A, $65, $B0, $9B, $9C, $9D, $9E
    row_end

beginner_nt_row_47:
    row_begin
    row_fill20 3
    row_lit $79, $7A, $03, $0D, $0E, $2A, $20, $A4, $A5
    row_alt16 8
    row_lit $83, $78, $20, $31, $0B, $0C, $0A, $65, $B0
    row_fill20 3
    row_end

beginner_nt_row_48:
    row_begin
    row_lit $20, $20, $A4, $13, $03, $0D, $0E, $2A, $A4, $A5
    row_alt16 5
    row_lit $28, $29, $17
    row_alt16 4
    row_lit $83, $78, $31, $0B, $0C, $0A, $7F, $78, $20, $20
    row_end

beginner_nt_row_49:
    row_begin
    row_lit $A4, $A5, $16, $17, $12, $13, $BC, $A5
    row_alt16 7
    row_lit $2E, $2F, $17
    row_alt16 6
    row_lit $83, $BD, $0B, $17, $16, $17, $83, $78
    row_end

beginner_nt_row_50:
    row_begin
    row_alt16 14
    row_lit $34, $37, $38, $35
    row_alt16 14
    row_end

beginner_nt_row_51:
    row_begin
    row_alt16 3
    row_lit $28, $29, $17
    row_alt16 7
    row_lit $3A, $3B, $40, $41, $3C, $3D, $17
    row_alt16 7
    row_lit $28, $29, $17, $16, $17
    row_end

beginner_nt_row_52:
    row_begin
    row_alt16 3
    row_lit $2E, $2F, $17
    row_alt16 7
    row_ascending 6, $44
    row_lit $17
    row_alt16 7
    row_lit $2E, $2F, $17, $16, $17
    row_end

beginner_nt_row_53:
    row_begin
    row_lit $16, $17, $34, $37, $38, $35
    row_alt16 7
    row_lit $78, $20, $4B, $4C, $20, $A4, $17
    row_alt16 6
    row_lit $34, $37, $38, $35, $16, $17
    row_end

beginner_nt_row_54:
    row_begin
    row_lit $16, $3A, $3B, $40, $41, $3C, $3D, $17
    row_alt16 6
    row_lit $83, $78, $A4, $A5
    row_alt16 7
    row_lit $3A, $3B, $40, $41, $3C, $3D, $17
    row_end

beginner_nt_row_55:
    row_begin
    row_lit $16
    row_ascending 6, $44
    row_lit $17
    row_alt16 15
    row_lit $17, $16
    row_ascending 6, $44
    row_lit $17
    row_end

beginner_nt_row_56:
    row_begin
    row_lit $9B, $20, $20, $4B, $4C, $20, $A4, $17
    row_alt16 15
    row_lit $17, $16, $78, $20, $4B, $4C, $20, $20, $9E
    row_end

beginner_nt_row_57:
    row_begin
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 10
    row_alt16 10
    row_lit $83, $78
    row_fill20 4
    row_end

beginner_nt_row_58:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 10
    row_alt16 10
    row_lit $9D, $9E
    row_fill20 4
    row_end

beginner_nt_row_59:
    row_begin
    row_lit $A4, $A5, $83, $78, $EF, $20, $9B, $9C
    row_alt16 8
    row_alt16 8
    row_lit $9D, $9E, $20, $20, $A4, $A5, $83, $78
    row_end

beginner_nt_row_60:
    row_begin
    row_lit $9B, $9C, $9D, $9E, $97, $EE, $20, $20, $9B, $9C
    row_alt16 12
    row_lit $9D, $9E
    row_fill20 4
    row_lit $9B, $9C, $9D, $9E
    row_end

beginner_nt_row_61:
    row_begin
    row_lit $A4, $A5, $83, $78, $97, $97, $EF, $20, $A4, $A5
    row_alt16 10
    row_lit $9D, $9E, $20, $20, $A4, $A5, $83, $78
    row_fill20 4
    row_end

beginner_nt_row_62:
    row_begin
    row_lit $9B, $9C, $9D, $9E, $97, $97, $EA, $A5
    row_alt16 10
    row_lit $9D, $9E
    row_fill20 4
    row_lit $9B, $9C, $9D, $9E, $EE, $EF, $A4, $A5
    row_end

beginner_nt_row_63:
    row_begin
    row_fill20 4
    row_lit $EA, $EB
    row_alt16 10
    row_lit $9D, $9E, $20, $20, $A4, $A5, $83, $78
    row_fill20 4
    row_lit $EA, $EB, $16, $17
    row_end

beginner_nt_row_64:
    row_begin
    row_lit $20, $20, $A4, $A5
    row_alt16 10
    row_lit $9D, $9E
    row_fill20 4
    row_lit $9B, $9C, $9D, $9E, $EE, $EF, $A4, $A5
    row_alt16 4
    row_end

beginner_nt_row_65:
    row_begin
    row_lit $20, $91
    row_alt16 10
    row_lit $9D, $9E
    row_fill20 10
    row_lit $EA, $EB
    row_alt16 6
    row_end

beginner_nt_row_66:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 7
    row_lit $E8
    row_fill20 8
    row_lit $EF, $20, $A4, $A5
    row_alt16 8
    row_end

beginner_nt_row_67:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78
    row_fill20 4
    row_lit $A4, $78, $EA, $A5
    row_alt16 10
    row_end

beginner_nt_row_68:
    row_begin
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78, $A4, $A5
    row_alt16 14
    row_end

beginner_nt_row_69:
    row_begin
    row_fill20 8
    row_lit $61, $6A
    row_alt16 14
    row_alt16 8
    row_end

beginner_nt_row_70:
    row_begin
    row_fill20 8
    row_lit $60, $66, $69, $6A
    row_alt16 10
    row_alt16 10
    row_end

beginner_nt_row_71:
    row_begin
    row_fill20 10
    row_lit $6B, $6C, $9B, $9C
    row_alt16 10
    row_alt16 8
    row_end

beginner_nt_row_72:
    row_begin
    row_fill20 9
    row_lit $6E, $5F, $6F, $20, $20, $9B, $9C, $16, $0C, $0A, $65, $02, $9C
    row_alt16 10
    row_end

beginner_nt_row_73:
    row_begin
    row_fill20 3
    row_lit $A4, $A5, $83, $78, $20, $5D, $5E, $86, $87
    row_fill20 4
    row_lit $31, $0B, $0C, $0A, $65, $B0, $9B, $9C
    row_alt16 8
    row_end

beginner_nt_row_74:
    row_begin
    row_lit $20, $A4, $A5
    row_alt16 4
    row_lit $83, $5B, $5C, $88, $89
    row_fill20 5
    row_lit $31, $0B, $0C, $0A, $65, $B0, $20, $9B, $9C
    row_alt16 6
    row_end

beginner_nt_row_75:
    row_begin
    row_lit $A5
    row_alt16 8
    row_lit $67, $68, $6D
    row_fill20 6
    row_lit $31, $0B, $0C, $0A, $65, $78, $A4, $A5
    row_alt16 6
    row_end

beginner_nt_row_76:
    row_begin
    row_lit $9C
    row_alt16 5
    row_lit $01
    row_alt16 4
    row_lit $67, $78
    row_fill20 6
    row_lit $31, $0B, $17, $16, $17, $E7, $17, $16, $17, $18, $15, $16, $17
    row_end

beginner_nt_row_77:
    row_begin
    row_lit $20, $9B, $9C, $16, $0C, $0A, $65, $02, $9C, $16, $17, $62, $63
    row_repeat 5, $80
    row_lit $70, $71
    row_alt16 4
    row_lit $9B, $9C, $16, $3E, $1A, $1B, $1D, $15
    row_end

beginner_nt_row_78:
    row_begin
    row_fill20 3
    row_lit $31, $0B, $0C, $0A, $65, $B0, $9B, $76
    row_repeat 6, $77
    row_lit $8E
    row_alt16 4
    row_lit $9D, $9E, $24, $20, $1E, $27, $1A, $1B, $1B, $1B
    row_end

beginner_nt_row_79:
    row_begin
    row_fill20 4
    row_lit $31, $0B, $0C, $0A, $65, $B0
    row_fill20 8
    row_lit $9B, $9C, $9D, $9E, $20, $20, $30, $20, $20, $2C, $2D, $32, $33, $85
    row_end

beginner_nt_row_80:
    row_begin
    row_fill20 5
    row_lit $31, $0B, $0C, $0A, $65, $B0
    row_fill20 13
    row_lit $97, $24, $20, $20, $36, $39, $9B, $9C
    row_end

beginner_nt_row_81:
    row_begin
    row_fill20 6
    row_lit $31, $0B, $0C, $0A, $65, $B0
    row_fill20 12
    row_lit $97, $30, $20, $20, $C0, $C1, $20, $20
    row_end

beginner_nt_row_82:
    row_begin
    row_fill20 7
    row_lit $31, $0B, $0C, $0A, $65, $B0
    row_fill20 11
    row_lit $97, $97, $20, $20, $C0, $C1, $20, $20
    row_end

beginner_nt_row_83:
    row_begin
    row_fill20 8
    row_lit $31, $0B, $0C, $0A, $65, $B0
    row_fill20 10
    row_lit $97, $97, $20, $20, $C0, $C1, $20, $20
    row_end

beginner_nt_row_84:
    row_begin
    row_fill20 9
    row_lit $31, $0B, $0C, $0A, $65, $B0
    row_fill20 9
    row_lit $97, $97, $20, $20, $C0, $C1, $20, $20
    row_end

beginner_nt_row_85:
    row_begin
    row_fill20 6
    row_lit $A4, $78, $20, $20, $31, $0B, $0C, $0A, $65, $B0
    row_fill20 8
    row_lit $97, $97, $20, $20, $C0, $C1, $20, $20
    row_end

beginner_nt_row_86:
    row_begin
    row_fill20 4
    row_lit $A4, $A5, $16, $17, $83, $78, $20, $31, $0B, $0C, $0A, $65, $B0
    row_fill20 7
    row_lit $97, $97, $20, $20, $C0, $C1, $20, $20
    row_end

beginner_nt_row_87:
    row_begin
    row_lit $20, $20, $A4, $A5
    row_alt16 6
    row_lit $83, $78, $31, $0B, $0C, $0A, $65, $78
    row_fill20 6
    row_lit $97, $97, $20, $C2, $C3, $D5, $20, $20
    row_end

beginner_nt_row_88:
    row_begin
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9C
    row_alt16 4
    row_lit $83, $BD, $0B, $17, $16, $17, $83, $78
    row_fill20 3
    row_ascending 7, $D6
    row_lit $20, $20
    row_end

beginner_nt_row_89:
    row_begin
    row_alt16 5
    row_lit $E8, $20, $20, $9B, $9C
    row_alt16 8
    row_lit $9D, $9E
    row_fill20 3
    row_lit $DD, $DE, $DF
    row_ascending 4, $F0
    row_lit $20, $20
    row_end

beginner_nt_row_90:
    row_begin
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $ED, $EE, $EF, $9B, $9C
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 4
    row_lit $A4
    row_ascending 7, $F4
    row_lit $24, $20
    row_end

beginner_nt_row_91:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_ascending 4, $9B
    row_fill20 3
    row_lit $79, $D1, $C5
    row_alt16 3
    row_lit $FB, $F5, $FC, $FD, $20, $30, $20
    row_end

beginner_nt_row_92:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $EC, $ED, $EE, $EF
    row_fill20 5
    row_lit $58, $03, $C6, $C7, $C8, $16, $17, $9D, $FE, $20, $20, $97, $24
    row_end

beginner_nt_row_93:
    row_begin
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $97, $97, $20, $20, $26, $D0, $50, $20, $52, $A8, $03, $C6, $C7, $C8
    row_lit $83, $78, $20, $20, $97, $30
    row_end

beginner_nt_row_94:
    row_begin
    row_lit $20, $20, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $20, $20, $97, $97, $26, $C6, $06, $07, $03, $D0, $D1, $C5, $12, $13
    row_lit $03, $CA, $C9, $9E, $20, $20, $97, $97
    row_end

beginner_nt_row_95:
    row_begin
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $20, $20, $79, $D1, $CB, $C5, $12, $13, $03, $C6, $06, $07, $03, $C6
    row_lit $C7, $C8, $0F, $99
    row_fill20 4
    row_lit $97, $97
    row_end

beginner_nt_row_96:
    row_begin
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 3
    row_lit $79, $58, $03, $C6, $CC, $CD, $C8, $0F, $A8, $03, $C6, $06, $07, $2A
    row_fill20 7
    row_lit $97, $97
    row_end

beginner_nt_row_97:
    row_begin
    row_alt16 3
    row_lit $E8
    row_fill20 5
    row_lit $58, $03, $0D, $0E, $03, $C6, $08, $09, $24, $52, $A8, $2A
    row_fill20 9
    row_lit $97, $97
    row_end

beginner_nt_row_98:
    row_begin
    row_alt16 4
    row_lit $83, $78
    row_fill20 4
    row_lit $52, $A8, $03, $0D, $0E, $03, $CA, $10, $EE, $EF
    row_fill20 10
    row_lit $97, $97
    row_end

beginner_nt_row_99:
    row_begin
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78, $20, $EF, $20, $20, $52, $A8, $03, $98, $11, $A5, $EC, $ED
    row_fill20 10
    row_lit $97, $97
    row_end

beginner_nt_row_100:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $ED, $EE, $EF, $20, $20, $52, $14
    row_alt16 4
    row_lit $83, $78
    row_fill20 8
    row_lit $97, $97
    row_end

beginner_nt_row_101:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $EC, $ED, $EE, $EF, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill20 6
    row_lit $97, $97
    row_end

beginner_nt_row_102:
    row_begin
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 4
    row_lit $EC, $ED, $EE, $EF, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill20 4
    row_lit $97, $97
    row_end

beginner_nt_row_103:
    row_begin
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 4
    row_lit $EC, $ED, $EE, $EF, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78, $20, $20, $97, $97
    row_end

beginner_nt_row_104:
    row_begin
    row_fill20 10
    row_lit $9B, $9C
    row_alt16 4
    row_lit $EC, $ED, $EE, $EF, $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78, $97, $97
    row_end

beginner_nt_row_105:
    row_begin
    row_fill20 12
    row_lit $E7, $17
    row_alt16 3
    row_lit $E8, $97, $97, $EE, $EF, $20, $20, $E7, $17
    row_alt16 3
    row_lit $E8, $97, $97
    row_end

beginner_nt_row_106:
    row_begin
    row_fill20 10
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill97 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $97, $97
    row_end

beginner_nt_row_107:
    row_begin
    row_fill20 8
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E, $20, $20, $97, $97, $EA, $EB
    row_alt16 4
    row_lit $9D, $9E, $20, $20, $97, $97
    row_end

beginner_nt_row_108:
    row_begin
    row_fill20 6
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 4
    row_lit $EA, $EB
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 4
    row_lit $97, $97
    row_end

beginner_nt_row_109:
    row_begin
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 6
    row_lit $97, $97
    row_end

beginner_nt_row_110:
    row_begin
    row_lit $20, $20, $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 8
    row_lit $97, $97
    row_end

beginner_nt_row_111:
    row_begin
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 10
    row_lit $97, $97
    row_end

beginner_nt_row_112:
    row_begin
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 4
    row_lit $9D, $9E
    row_fill20 12
    row_lit $97, $97
    row_end

beginner_nt_row_113:
    row_begin
    row_alt16 3
    row_lit $E8
    row_fill20 6
    row_lit $E7, $17
    row_alt16 3
    row_lit $E8
    row_fill20 14
    row_lit $97, $97
    row_end

beginner_nt_row_114:
    row_begin
    row_alt16 4
    row_lit $83, $78
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill20 12
    row_lit $97, $97
    row_end

beginner_nt_row_115:
    row_begin
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_lit $83, $78, $3F, $42, $43, $4F
    row_fill20 6
    row_lit $97, $97
    row_end

beginner_nt_row_116:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 4
    row_lit $83, $78, $EE, $EF, $20, $20, $9B, $9C
    row_alt16 3
    row_lit $64, $81, $82, $84, $8F
    row_fill20 6
    row_lit $97, $97
    row_end

beginner_nt_row_117:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 4
    row_ascending 4, $EC
    row_lit $20, $20, $9B, $9C, $16, $90, $9F, $A0, $A2, $A9
    row_fill20 6
    row_lit $97, $97
    row_end

beginner_nt_row_118:
    row_begin
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 4
    row_lit $EC, $ED, $3F, $42, $43, $4F, $9B, $94, $AD, $AF, $BE, $95
    row_fill20 6
    row_lit $97, $97
    row_end

beginner_nt_row_119:
    row_begin
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 3
    row_lit $64, $81, $82, $84, $8F, $20, $53, $54, $55, $56, $57
    row_fill20 6
    row_lit $97, $97
    row_end

beginner_nt_row_120:
    row_begin
    row_fill20 10
    row_lit $9B, $9C, $16, $90, $9F, $A0, $A2, $A9, $EE, $7B, $7C, $D2, $7D
    row_fill20 7
    row_lit $97, $97
    row_end

beginner_nt_row_121:
    row_begin
    row_fill20 12
    row_lit $9B, $AA, $AD, $AF, $BE, $BF, $97, $7E, $59, $5A
    row_fill20 8
    row_lit $97, $97
    row_end

beginner_nt_row_122:
    row_begin
    row_fill20 13
    row_lit $C4, $CE, $CF, $D2, $20, $97, $97, $D2
    row_fill20 9
    row_lit $97, $97
    row_end

beginner_nt_row_123:
    row_begin
    row_fill20 15
    row_lit $72, $73, $74, $75, $97, $D2
    row_fill20 9
    row_lit $97, $97
    row_end

beginner_nt_row_124:
    row_begin
    row_fill20 8
    row_fill20 8
    row_lit $92, $93, $D2, $75, $D2
    row_fill20 9
    row_lit $97, $97
    row_end

beginner_nt_row_125:
    row_begin
    row_fill20 8
    row_fill20 9
    row_lit $92, $93, $D2, $D2
    row_fill20 9
    row_lit $97, $97
    row_end

beginner_nt_row_126:
    row_begin
    row_fill20 8
    row_fill20 9
    row_lit $97, $92, $D2, $D2, $20, $5B
    row_fill20 7
    row_lit $97, $97
    row_end

beginner_nt_row_127:
    row_begin
    row_fill20 8
    row_fill20 9
    row_lit $97, $97, $92, $D2, $5F, $5C, $5D, $5E
    row_fill20 5
    row_lit $97, $97
    row_end

beginner_nt_row_128:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_lit $6B, $6C, $60, $61
    row_ascending 5, $66
    row_lit $20, $97, $97
    row_end

beginner_nt_row_129:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_lit $20, $20
    row_ascending 5, $6B
    row_lit $86, $87, $20, $EA, $EB
    row_end

beginner_nt_row_130:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_fill20 4
    row_ascending 5, $88
    row_lit $A5, $16, $17
    row_end

beginner_nt_row_131:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_fill20 5
    row_lit $E0, $E1, $E2
    row_alt16 4
    row_end

beginner_nt_row_132:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_fill20 4
    row_lit $A4, $A5
    row_alt16 6
    row_end

beginner_nt_row_133:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_lit $20, $20, $A4, $A5
    row_alt16 8
    row_end

beginner_nt_row_134:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_lit $20, $E4, $E5, $F7
    row_alt16 8
    row_end

beginner_nt_row_135:
    row_begin
    row_fill20 8
    row_fill20 9
    row_fill97 3
    row_lit $DD, $DE, $E3, $E4, $E5, $F7
    row_alt16 6
    row_end

beginner_nt_row_136:
    row_begin
    row_fill20 8
    row_fill20 9
    row_lit $97, $97, $E6, $F0, $F1, $F2, $DE, $E3, $E4, $E5, $F7
    row_alt16 4
    row_end

beginner_nt_row_137:
    row_begin
    row_fill20 8
    row_fill20 9
    row_lit $97, $F4, $F5, $F6, $F3, $F0, $F1, $F2, $DE, $E3, $E4, $E5, $F7, $16, $17
    row_end

beginner_nt_row_138:
    row_begin
    row_fill20 8
    row_fill20 8
    row_lit $A4, $A5, $04, $05, $22, $F5, $F6, $F3, $F0, $F1, $F2, $DE, $E3, $E4, $E5, $F7
    row_end

beginner_nt_row_139:
    row_begin
    row_fill20 14
    row_lit $A4, $A5, $06, $07, $18, $19, $04, $05, $22, $F5, $F6, $F3, $F0, $F1, $F2, $DE
    row_lit $E3, $E4
    row_end

beginner_nt_row_140:
    row_begin
    row_fill20 12
    row_lit $A4, $A5, $06
    row_ascending 5, $1A
    row_lit $18, $19, $04, $05, $22, $F5, $F6, $F3, $F0, $F1, $F2, $DE
    row_end

beginner_nt_row_141:
    row_begin
    row_fill20 10
    row_lit $4C, $23, $1F, $25, $1B, $26, $27, $28, $2B, $2C, $1D, $1E, $2D, $2E, $F9, $FA
    row_lit $22, $F5, $F6, $F3, $F0, $F1
    row_end

beginner_nt_row_142:
    row_begin
    row_fill20 8
    row_lit $4C, $23, $F8, $23
    row_ascending 8, $2F
    row_lit $2B, $37, $45, $2E, $F8, $23, $F9, $FA, $22, $F5, $F6, $70
    row_end

beginner_nt_row_143:
    row_begin
    row_fill20 6
    row_lit $4C, $23, $F8, $23, $F8, $23, $2F, $30
    row_ascending 7, $38
    row_lit $44, $45, $2E, $F8, $23, $F8, $23, $F9, $FA, $29, $71
    row_end

beginner_nt_row_144:
    row_begin
    row_fill20 4
    row_lit $A4, $A5, $4D, $4E, $F8, $23, $F8, $23, $2F, $30
    row_ascending 5, $47
    row_lit $B0, $B1, $44, $45, $2E, $F8, $23, $F8, $23, $FB, $21, $15, $15
    row_end

beginner_nt_row_145:
    row_begin
    row_lit $20, $20, $A4, $A5
    row_alt16 4
    row_lit $4D, $4E, $F8, $23, $2F, $30, $47
    row_ascending 6, $B2
    row_lit $44, $45, $2E, $F8, $23, $FB, $21, $15, $15, $7A, $63
    row_end

beginner_nt_row_146:
    row_begin
    row_lit $A4, $A5
    row_alt16 6
    row_lit $9D, $9E, $12, $13
    row_ascending 4, $B8
    row_ascending 4, $C0
    row_lit $D3, $D4, $D5, $2E, $FB, $21, $15, $15, $62, $63, $50, $50
    row_end

beginner_nt_row_147:
    row_begin
    row_alt16 7
    row_lit $E8, $20, $20, $76, $77, $02, $17, $D6, $B9
    row_ascending 6, $D7
    row_lit $40, $41, $15, $15, $7A, $63
    row_fill50 4
    row_end

beginner_nt_row_148:
    row_begin
    row_alt16 8
    row_lit $83, $78, $01, $A5
    row_alt16 4
    row_lit $D6, $B9, $DB, $DC, $40, $41, $15, $15, $62, $51
    row_fill50 6
    row_end

beginner_nt_row_149:
    row_begin
    row_lit $9B, $9C
    row_alt16 14
    row_lit $16, $17, $40, $41, $15, $15, $62, $63
    row_fill50 8
    row_end

beginner_nt_row_150:
    row_begin
    row_lit $20, $20, $9B, $9C
    row_alt16 12
    row_lit $9D, $9E, $15, $15, $62, $51
    row_fill50 10
    row_end

beginner_nt_row_151:
    row_begin
    row_fill20 4
    row_lit $9B, $9C
    row_alt16 8
    row_lit $9D, $9E, $20, $20, $62, $63
    row_fill50 12
    row_end

beginner_nt_row_152:
    row_begin
    row_fill20 6
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78, $20, $20
    row_fill50 14
    row_end

beginner_nt_row_153:
    row_begin
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78
    row_fill50 14
    row_end

beginner_nt_row_154:
    row_begin
    row_fill20 10
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78
    row_fill50 12
    row_end

beginner_nt_row_155:
    row_begin
    row_fill20 12
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78
    row_fill50 10
    row_end

beginner_nt_row_156:
    row_begin
    row_fill20 14
    row_lit $9B, $9C
    row_alt16 6
    row_lit $83, $78
    row_fill50 8
    row_end

beginner_nt_row_157:
    row_begin
    row_fill20 8
    row_fill20 8
    row_lit $9B, $9C
    row_alt16 4
    row_lit $9D, $9E
    row_fill50 8
    row_end

beginner_nt_row_158:
    row_begin
    row_fill20 8
    row_fill20 10
    row_ascending 4, $9B
    row_lit $20, $20
    row_fill50 8
    row_end

beginner_nt_row_159:
    row_begin
    row_fill20 12
    row_fill20 8
    row_fill20 4
    row_fill50 8
    row_end

beginner_attr_rows:  .word beginner_attr_row_00, beginner_attr_row_01, beginner_attr_row_02, beginner_attr_row_03
    .word beginner_attr_row_04, beginner_attr_row_05, beginner_attr_row_06, beginner_attr_row_07
    .word beginner_attr_row_08, beginner_attr_row_09, beginner_attr_row_10, beginner_attr_row_11
    .word beginner_attr_row_12, beginner_attr_row_13, beginner_attr_row_14, beginner_attr_row_15
    .word beginner_attr_row_16, beginner_attr_row_17, beginner_attr_row_18, beginner_attr_row_19
    .word beginner_attr_row_20, beginner_attr_row_21, beginner_attr_row_22, beginner_attr_row_23
    .word beginner_attr_row_24, beginner_attr_row_25, beginner_attr_row_26, beginner_attr_row_27
    .word beginner_attr_row_28, beginner_attr_row_29, beginner_attr_row_30, beginner_attr_row_31
    .word beginner_attr_row_32, beginner_attr_row_33, beginner_attr_row_34, beginner_attr_row_35
    .word beginner_attr_row_36, beginner_attr_row_37, beginner_attr_row_38, beginner_attr_row_39
    .word beginner_attr_row_40, beginner_attr_row_41

beginner_attr_row_00:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_01:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_02:
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_03:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 0

beginner_attr_row_04:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0
    attr_quad 0, 1, 0, 0
    attr_quad 0, 1, 0, 0
    attr_quad 1, 0, 1, 0

beginner_attr_row_05:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_06:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_07:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_08:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_09:
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_10:
    attr_quad 0, 1, 0, 1
    attr_quad 1, 1, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0

beginner_attr_row_11:
    attr_quad 0, 1, 0, 1
    attr_quad 0, 1, 0, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 0

beginner_attr_row_12:
    attr_quad 0, 1, 0, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 0, 0

beginner_attr_row_13:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0

beginner_attr_row_14:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_15:
    attr_quad 1, 0, 1, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 0
    attr_quad 1, 0, 1, 0

beginner_attr_row_16:
    attr_quad 1, 0, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 0
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_17:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 2, 2, 2, 2
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0

beginner_attr_row_18:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 2, 2, 2, 2
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0

beginner_attr_row_19:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 2, 1, 2
    attr_quad 2, 2, 2, 2

beginner_attr_row_20:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 0, 1, 0
    attr_quad 2, 1, 2, 1

beginner_attr_row_21:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 2, 1, 2
    attr_quad 2, 1, 2, 1

beginner_attr_row_22:
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 1, 1, 0, 0
    attr_quad 0, 2, 0, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 1, 2, 1

beginner_attr_row_23:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 1, 0, 0
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 2, 0, 0
    attr_quad 2, 1, 2, 1

beginner_attr_row_24:
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 1

beginner_attr_row_25:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 1

beginner_attr_row_26:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 0, 0
    attr_quad 1, 1, 0, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 0, 0
    attr_quad 0, 1, 0, 1

beginner_attr_row_27:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 1

beginner_attr_row_28:
    attr_quad 0, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 0, 1
    attr_quad 0, 0, 1, 0
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 0, 1, 0, 1

beginner_attr_row_29:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 1, 1, 1
    attr_quad 1, 1, 1, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 1

beginner_attr_row_30:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 2, 2, 1, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 0, 0, 0, 0
    attr_quad 0, 1, 0, 1

beginner_attr_row_31:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 0, 1, 0, 1

beginner_attr_row_32:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 2, 2, 2, 2
    attr_quad 2, 2, 2, 2
    attr_quad 2, 1, 2, 1

beginner_attr_row_33:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 0
    attr_quad 0, 0, 0, 0
    attr_quad 0, 0, 3, 1
    attr_quad 0, 0, 1, 1
    attr_quad 0, 0, 0, 0

beginner_attr_row_34:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 0, 1, 3
    attr_quad 0, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 1, 3, 3
    attr_quad 1, 0, 3, 1

beginner_attr_row_35:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

beginner_attr_row_36:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 0, 0
    attr_quad 1, 1, 0, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

beginner_attr_row_37:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 1, 0, 0
    attr_quad 0, 0, 0, 0
    attr_quad 3, 3, 0, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

beginner_attr_row_38:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 1, 0
    attr_quad 0, 3, 0, 1
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

beginner_attr_row_39:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

beginner_attr_row_40:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

beginner_attr_row_41:
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 1, 1, 1, 1
    attr_quad 0, 0, 0, 0
    attr_quad 3, 3, 3, 3
    attr_quad 3, 3, 3, 3

beginner_sprite_row_00:
    sprite_row_end

beginner_sprite_row_01:
    sprite_row_end

beginner_sprite_row_02:
    sprite_row_end

beginner_sprite_row_03:
    sprite_row_end

beginner_sprite_row_04:
    sprite_row_end

beginner_sprite_row_05:
    sprite_row_end

beginner_sprite_row_06:
    row_sprite $05, OAM_PAL_0, $98
    sprite_row_end

beginner_sprite_row_07:
    row_sprite $02, OAM_PAL_0, $98
    row_sprite $01, OAM_PAL_0 | OAM_FLIP_V, $A8
    sprite_row_end

beginner_sprite_row_08:
    row_sprite $01, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_09:
    row_sprite $06, OAM_PAL_0, $80
    sprite_row_end

beginner_sprite_row_10:
    row_sprite $09, OAM_PAL_0, $80
    sprite_row_end

beginner_sprite_row_11:
    row_sprite $05, OAM_PAL_0, $48
    row_sprite $09, OAM_PAL_0, $80
    sprite_row_end

beginner_sprite_row_12:
    row_sprite $02, OAM_PAL_0, $48
    row_sprite $06, OAM_PAL_0 | OAM_FLIP_V, $50
    row_sprite $08, OAM_PAL_0, $80
    sprite_row_end

beginner_sprite_row_13:
    row_sprite $06, OAM_PAL_0, $20
    row_sprite $01, OAM_PAL_0, $28
    sprite_row_end

beginner_sprite_row_14:
    row_sprite $06, OAM_PAL_0, $30
    sprite_row_end

beginner_sprite_row_15:
    row_sprite $09, OAM_PAL_0, $30
    sprite_row_end

beginner_sprite_row_16:
    row_sprite $09, OAM_PAL_0, $30
    row_sprite $0A, OAM_PAL_0, $B0
    sprite_row_end

beginner_sprite_row_17:
    row_sprite $08, OAM_PAL_0, $30
    row_sprite $0B, OAM_PAL_0, $B0
    sprite_row_end

beginner_sprite_row_18:
    row_sprite $0C, OAM_PAL_0, $B0
    sprite_row_end

beginner_sprite_row_19:
    row_sprite $06, OAM_PAL_0, $90
    sprite_row_end

beginner_sprite_row_20:
    sprite_row_end

beginner_sprite_row_21:
    row_sprite $0A, OAM_PAL_0, $60
    sprite_row_end

beginner_sprite_row_22:
    row_sprite $0B, OAM_PAL_0, $60
    sprite_row_end

beginner_sprite_row_23:
    row_sprite $0C, OAM_PAL_0, $60
    row_sprite $0D, OAM_PAL_0, $68
    sprite_row_end

beginner_sprite_row_24:
    sprite_row_end

beginner_sprite_row_25:
    sprite_row_end

beginner_sprite_row_26:
    sprite_row_end

beginner_sprite_row_27:
    sprite_row_end

beginner_sprite_row_28:
    row_sprite $03, OAM_PAL_0, $50
    sprite_row_end

beginner_sprite_row_29:
    sprite_row_end

beginner_sprite_row_30:
    sprite_row_end

beginner_sprite_row_31:
    row_sprite $0D, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_32:
    row_sprite $10, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_33:
    row_sprite $10, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_34:
    row_sprite $10, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_35:
    row_sprite $10, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_36:
    row_sprite $10, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_37:
    row_sprite $03, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_38:
    row_sprite $06, OAM_PAL_0 | OAM_FLIP_V, $68
    sprite_row_end

beginner_sprite_row_39:
    sprite_row_end

beginner_sprite_row_40:
    row_sprite $04, OAM_PAL_0, $10
    row_sprite $03, OAM_PAL_0, $18
    sprite_row_end

beginner_sprite_row_41:
    row_sprite $0D, OAM_PAL_0, $20
    row_sprite $0F, OAM_PAL_0, $28
    sprite_row_end

beginner_sprite_row_42:
    sprite_row_end

beginner_sprite_row_43:
    sprite_row_end

beginner_sprite_row_44:
    sprite_row_end

beginner_sprite_row_45:
    sprite_row_end

beginner_sprite_row_46:
    sprite_row_end

beginner_sprite_row_47:
    sprite_row_end

beginner_sprite_row_48:
    sprite_row_end

beginner_sprite_row_49:
    sprite_row_end

beginner_sprite_row_50:
    sprite_row_end

beginner_sprite_row_51:
    sprite_row_end

beginner_sprite_row_52:
    sprite_row_end

beginner_sprite_row_53:
    sprite_row_end

beginner_sprite_row_54:
    sprite_row_end

beginner_sprite_row_55:
    sprite_row_end

beginner_sprite_row_56:
    sprite_row_end

beginner_sprite_row_57:
    sprite_row_end

beginner_sprite_row_58:
    sprite_row_end

beginner_sprite_row_59:
    sprite_row_end

beginner_sprite_row_60:
    sprite_row_end

beginner_sprite_row_61:
    sprite_row_end

beginner_sprite_row_62:
    sprite_row_end

beginner_sprite_row_63:
    sprite_row_end

beginner_sprite_row_64:
    sprite_row_end

beginner_sprite_row_65:
    sprite_row_end

beginner_sprite_row_66:
    sprite_row_end

beginner_sprite_row_67:
    sprite_row_end

beginner_sprite_row_68:
    sprite_row_end

beginner_sprite_row_69:
    sprite_row_end

beginner_sprite_row_70:
    sprite_row_end

beginner_sprite_row_71:
    sprite_row_end

beginner_sprite_row_72:
    sprite_row_end

beginner_sprite_row_73:
    sprite_row_end

beginner_sprite_row_74:
    sprite_row_end

beginner_sprite_row_75:
    sprite_row_end

beginner_sprite_row_76:
    row_sprite $07, OAM_PAL_3, $58
    sprite_row_end

beginner_sprite_row_77:
    sprite_row_end

beginner_sprite_row_78:
    sprite_row_end

beginner_sprite_row_79:
    sprite_row_end

beginner_sprite_row_80:
    sprite_row_end

beginner_sprite_row_81:
    sprite_row_end

beginner_sprite_row_82:
    sprite_row_end

beginner_sprite_row_83:
    sprite_row_end

beginner_sprite_row_84:
    sprite_row_end

beginner_sprite_row_85:
    sprite_row_end

beginner_sprite_row_86:
    sprite_row_end

beginner_sprite_row_87:
    sprite_row_end

beginner_sprite_row_88:
    row_sprite $0A, OAM_PAL_0, $38
    sprite_row_end

beginner_sprite_row_89:
    row_sprite $0B, OAM_PAL_0, $38
    row_sprite $0D, OAM_PAL_0, $90
    row_sprite $0F, OAM_PAL_0, $98
    sprite_row_end

beginner_sprite_row_90:
    row_sprite $11, OAM_PAL_0, $38
    sprite_row_end

beginner_sprite_row_91:
    sprite_row_end

beginner_sprite_row_92:
    row_sprite $06, OAM_PAL_0, $98
    sprite_row_end

beginner_sprite_row_93:
    row_sprite $0D, OAM_PAL_0, $50
    row_sprite $0F, OAM_PAL_0, $58
    row_sprite $09, OAM_PAL_0, $98
    sprite_row_end

beginner_sprite_row_94:
    sprite_row_end

beginner_sprite_row_95:
    row_sprite $0D, OAM_PAL_0, $C0
    sprite_row_end

beginner_sprite_row_96:
    row_sprite $0D, OAM_PAL_0, $80
    sprite_row_end

beginner_sprite_row_97:
    row_sprite $06, OAM_PAL_0, $48
    row_sprite $12, OAM_PAL_0, $80
    sprite_row_end

beginner_sprite_row_98:
    row_sprite $10, OAM_PAL_0, $40
    sprite_row_end

beginner_sprite_row_99:
    row_sprite $10, OAM_PAL_0, $40
    sprite_row_end

beginner_sprite_row_100:
    row_sprite $01, OAM_PAL_0, $40
    sprite_row_end

beginner_sprite_row_101:
    sprite_row_end

beginner_sprite_row_102:
    sprite_row_end

beginner_sprite_row_103:
    sprite_row_end

beginner_sprite_row_104:
    sprite_row_end

beginner_sprite_row_105:
    sprite_row_end

beginner_sprite_row_106:
    sprite_row_end

beginner_sprite_row_107:
    sprite_row_end

beginner_sprite_row_108:
    sprite_row_end

beginner_sprite_row_109:
    sprite_row_end

beginner_sprite_row_110:
    sprite_row_end

beginner_sprite_row_111:
    sprite_row_end

beginner_sprite_row_112:
    sprite_row_end

beginner_sprite_row_113:
    sprite_row_end

beginner_sprite_row_114:
    sprite_row_end

beginner_sprite_row_115:
    sprite_row_end

beginner_sprite_row_116:
    sprite_row_end

beginner_sprite_row_117:
    sprite_row_end

beginner_sprite_row_118:
    row_sprite $14, OAM_PAL_0, $70
    row_sprite $06, OAM_PAL_0 | OAM_FLIP_V, $78
    sprite_row_end

beginner_sprite_row_119:
    row_sprite $15, OAM_PAL_3, $68
    sprite_row_end

beginner_sprite_row_120:
    sprite_row_end

beginner_sprite_row_121:
    row_sprite $13, OAM_PAL_0, $60
    row_sprite $06, OAM_PAL_0, $68
    sprite_row_end

beginner_sprite_row_122:
    sprite_row_end

beginner_sprite_row_123:
    sprite_row_end

beginner_sprite_row_124:
    row_sprite $16, OAM_PAL_0, $80
    sprite_row_end

beginner_sprite_row_125:
    sprite_row_end

beginner_sprite_row_126:
    sprite_row_end

beginner_sprite_row_127:
    sprite_row_end

beginner_sprite_row_128:
    sprite_row_end

beginner_sprite_row_129:
    sprite_row_end

beginner_sprite_row_130:
    sprite_row_end

beginner_sprite_row_131:
    sprite_row_end

beginner_sprite_row_132:
    sprite_row_end

beginner_sprite_row_133:
    sprite_row_end

beginner_sprite_row_134:
    row_sprite $10, OAM_PAL_0, $A0
    row_sprite $17, OAM_PAL_0, $A8
    sprite_row_end

beginner_sprite_row_135:
    row_sprite $18, OAM_PAL_0, $A0
    row_sprite $19, OAM_PAL_0, $A8
    sprite_row_end

beginner_sprite_row_136:
    row_sprite $1C, OAM_PAL_0, $90
    row_sprite $1A, OAM_PAL_0, $98
    row_sprite $1D, OAM_PAL_0, $A0
    sprite_row_end

beginner_sprite_row_137:
    row_sprite $1B, OAM_PAL_0, $90
    row_sprite $1F, OAM_PAL_0, $98
    sprite_row_end

beginner_sprite_row_138:
    row_sprite $10, OAM_PAL_0, $70
    row_sprite $10, OAM_PAL_0, $78
    row_sprite $04, OAM_PAL_0, $80
    row_sprite $1E, OAM_PAL_0, $88
    sprite_row_end

beginner_sprite_row_139:
    row_sprite $04, OAM_PAL_0, $70
    row_sprite $03, OAM_PAL_0, $78
    sprite_row_end

beginner_sprite_row_140:
    sprite_row_end

beginner_sprite_row_141:
    sprite_row_end

beginner_sprite_row_142:
    sprite_row_end

beginner_sprite_row_143:
    sprite_row_end

beginner_sprite_row_144:
    sprite_row_end

beginner_sprite_row_145:
    sprite_row_end

beginner_sprite_row_146:
    sprite_row_end

beginner_sprite_row_147:
    row_sprite $4D, OAM_PAL_1 | OAM_FLIP_H, $60
    row_sprite $4D, OAM_PAL_1, $68
    sprite_row_end

beginner_sprite_row_148:
    row_sprite $4E, OAM_PAL_1, $70
    row_sprite $4F, OAM_PAL_1, $78
    sprite_row_end

beginner_sprite_row_149:
    row_sprite $4C, OAM_PAL_1, $80
    row_sprite $4D, OAM_PAL_1, $88
    sprite_row_end

beginner_sprite_row_150:
    sprite_row_end

beginner_sprite_row_151:
    sprite_row_end

beginner_sprite_row_152:
    sprite_row_end

beginner_sprite_row_153:
    sprite_row_end

beginner_sprite_row_154:
    row_sprite $50, OAM_PAL_1, $90
    row_sprite $51, OAM_PAL_1, $98
    sprite_row_end

beginner_sprite_row_155:
    row_sprite $52, OAM_PAL_1, $A0
    row_sprite $53, OAM_PAL_1, $A8
    sprite_row_end

beginner_sprite_row_156:
    row_sprite $50, OAM_PAL_1, $B0
    row_sprite $51, OAM_PAL_1, $B8
    sprite_row_end

beginner_sprite_row_157:
    sprite_row_end

beginner_sprite_row_158:
    sprite_row_end

beginner_sprite_row_159:
    sprite_row_end

beginner_sprite_row_160:
    sprite_row_end

beginner_sprite_row_161:
    sprite_row_end

beginner_sprite_row_162:
    sprite_row_end

beginner_sprite_row_163:
    sprite_row_end

beginner_sprite_row_164:
    sprite_row_end

beginner_sprite_row_165:
    sprite_row_end

beginner_sprite_row_166:
    sprite_row_end

beginner_sprite_row_167:
    sprite_row_end

beginner_sprite_row_168:
    sprite_row_end

beginner_sprite_row_169:
    sprite_row_end

; Bank 1: Record skipper, split column pointers, Practice masks, shape offsets and spans.

; Advances Y past the current 3- or 4-byte visibility record and jumps to mask_inspect_record.
skip_visibility_record:
    ldy zp_mask_record
    iny
    lda (zp_src_lo),y
    bmi @skip_bound_byte
    iny
    lda (zp_src_lo),y
    and #$20
    beq @advance_record
@skip_bound_byte:
    iny
@advance_record:
    iny
    jmp mask_inspect_record

; Index = course * 32 + column. Each pointer selects a list of limit,
; shape, condition [, comparison] records, terminated by $FF,$FF.
visibility_columns_lo:  .byte <visibility_column_00, <visibility_column_01, <visibility_column_02, <visibility_column_03
    .byte <visibility_column_04, <visibility_column_05, <visibility_column_06, <visibility_column_07
    .byte <visibility_column_08, <visibility_column_09, <visibility_column_10, <visibility_column_11
    .byte <visibility_column_12, <visibility_column_13, <visibility_column_14, <visibility_column_15
    .byte <visibility_column_16, <visibility_column_17, <visibility_column_18, <visibility_column_19
    .byte <visibility_column_20, <visibility_column_21, <visibility_column_22, <visibility_column_23
    .byte <visibility_column_24, <visibility_column_25, <visibility_column_26, <visibility_column_27
    .byte <visibility_column_28, <visibility_column_29, <visibility_column_30, <visibility_column_31
    .byte <visibility_column_32, <visibility_column_33, <visibility_column_34, <visibility_column_35
    .byte <visibility_column_36, <visibility_column_37, <visibility_column_38, <visibility_column_39
    .byte <visibility_column_40, <visibility_column_41, <visibility_column_42, <visibility_column_43
    .byte <visibility_column_44, <visibility_column_45, <visibility_column_46, <visibility_column_47
    .byte <visibility_column_48, <visibility_column_49, <visibility_column_50, <visibility_column_51
    .byte <visibility_column_52, <visibility_column_53, <visibility_column_54, <visibility_column_55
    .byte <visibility_column_56, <visibility_column_57, <visibility_column_58, <visibility_column_59
    .byte <visibility_column_60, <visibility_column_61, <visibility_column_62, <visibility_column_63
    .byte <visibility_column_64, <visibility_column_65, <visibility_column_66, <visibility_column_67
    .byte <visibility_column_68, <visibility_column_69, <visibility_column_70, <visibility_column_71
    .byte <visibility_column_72, <visibility_column_73, <visibility_column_74, <visibility_column_75
    .byte <visibility_column_76, <visibility_column_77, <visibility_column_78, <visibility_column_79
    .byte <visibility_column_80, <visibility_column_81, <visibility_column_82, <visibility_column_83
    .byte <visibility_column_84, <visibility_column_85, <visibility_column_86, <visibility_column_87
    .byte <visibility_column_88, <visibility_column_89, <visibility_column_90, <visibility_column_91
    .byte <visibility_column_92, <visibility_column_93, <visibility_column_94, <visibility_column_95
    .byte <visibility_column_96, <visibility_column_97, <visibility_column_98, <visibility_column_99
    .byte <visibility_column_100, <visibility_column_101, <visibility_column_102, <visibility_column_103
    .byte <visibility_column_104, <visibility_column_105, <visibility_column_106, <visibility_column_107
    .byte <visibility_column_108, <visibility_column_109, <visibility_column_110, <visibility_column_111
    .byte <visibility_column_112, <visibility_column_113, <visibility_column_114, <visibility_column_115
    .byte <visibility_column_116, <visibility_column_117, <visibility_column_118, <visibility_column_119
    .byte <visibility_column_120, <visibility_column_121, <visibility_column_122, <visibility_column_123
    .byte <visibility_column_124, <visibility_column_125, <visibility_column_126, <visibility_column_127
    .byte <visibility_column_128, <visibility_column_129, <visibility_column_130, <visibility_column_131
    .byte <visibility_column_132, <visibility_column_133, <visibility_column_134, <visibility_column_135
    .byte <visibility_column_136, <visibility_column_137, <visibility_column_138, <visibility_column_139
    .byte <visibility_column_140, <visibility_column_141, <visibility_column_142, <visibility_column_143
    .byte <visibility_column_144, <visibility_column_145, <visibility_column_146, <visibility_column_147
    .byte <visibility_column_148, <visibility_column_149, <visibility_column_150, <visibility_column_151
    .byte <visibility_column_152, <visibility_column_153, <visibility_column_154, <visibility_column_155
    .byte <visibility_column_156, <visibility_column_157, <visibility_column_158, <visibility_column_159
    .byte <visibility_column_160, <visibility_column_161, <visibility_column_162, <visibility_column_163
    .byte <visibility_column_164, <visibility_column_165, <visibility_column_166, <visibility_column_167
    .byte <visibility_column_168, <visibility_column_169, <visibility_column_170, <visibility_column_171
    .byte <visibility_column_172, <visibility_column_173, <visibility_column_174, <visibility_column_175
    .byte <visibility_column_176, <visibility_column_177, <visibility_column_178, <visibility_column_179
    .byte <visibility_column_180, <visibility_column_181, <visibility_column_182, <visibility_column_183
    .byte <visibility_column_184, <visibility_column_185, <visibility_column_186, <visibility_column_187
    .byte <visibility_column_188, <visibility_column_189, <visibility_column_190, <visibility_column_191
    .assert (* - visibility_columns_lo) = COURSE_COUNT * MASK_COLUMNS_PER_COURSE, error, "visibility column count"

visibility_columns_hi:  .byte >visibility_column_00, >visibility_column_01, >visibility_column_02, >visibility_column_03
    .byte >visibility_column_04, >visibility_column_05, >visibility_column_06, >visibility_column_07
    .byte >visibility_column_08, >visibility_column_09, >visibility_column_10, >visibility_column_11
    .byte >visibility_column_12, >visibility_column_13, >visibility_column_14, >visibility_column_15
    .byte >visibility_column_16, >visibility_column_17, >visibility_column_18, >visibility_column_19
    .byte >visibility_column_20, >visibility_column_21, >visibility_column_22, >visibility_column_23
    .byte >visibility_column_24, >visibility_column_25, >visibility_column_26, >visibility_column_27
    .byte >visibility_column_28, >visibility_column_29, >visibility_column_30, >visibility_column_31
    .byte >visibility_column_32, >visibility_column_33, >visibility_column_34, >visibility_column_35
    .byte >visibility_column_36, >visibility_column_37, >visibility_column_38, >visibility_column_39
    .byte >visibility_column_40, >visibility_column_41, >visibility_column_42, >visibility_column_43
    .byte >visibility_column_44, >visibility_column_45, >visibility_column_46, >visibility_column_47
    .byte >visibility_column_48, >visibility_column_49, >visibility_column_50, >visibility_column_51
    .byte >visibility_column_52, >visibility_column_53, >visibility_column_54, >visibility_column_55
    .byte >visibility_column_56, >visibility_column_57, >visibility_column_58, >visibility_column_59
    .byte >visibility_column_60, >visibility_column_61, >visibility_column_62, >visibility_column_63
    .byte >visibility_column_64, >visibility_column_65, >visibility_column_66, >visibility_column_67
    .byte >visibility_column_68, >visibility_column_69, >visibility_column_70, >visibility_column_71
    .byte >visibility_column_72, >visibility_column_73, >visibility_column_74, >visibility_column_75
    .byte >visibility_column_76, >visibility_column_77, >visibility_column_78, >visibility_column_79
    .byte >visibility_column_80, >visibility_column_81, >visibility_column_82, >visibility_column_83
    .byte >visibility_column_84, >visibility_column_85, >visibility_column_86, >visibility_column_87
    .byte >visibility_column_88, >visibility_column_89, >visibility_column_90, >visibility_column_91
    .byte >visibility_column_92, >visibility_column_93, >visibility_column_94, >visibility_column_95
    .byte >visibility_column_96, >visibility_column_97, >visibility_column_98, >visibility_column_99
    .byte >visibility_column_100, >visibility_column_101, >visibility_column_102, >visibility_column_103
    .byte >visibility_column_104, >visibility_column_105, >visibility_column_106, >visibility_column_107
    .byte >visibility_column_108, >visibility_column_109, >visibility_column_110, >visibility_column_111
    .byte >visibility_column_112, >visibility_column_113, >visibility_column_114, >visibility_column_115
    .byte >visibility_column_116, >visibility_column_117, >visibility_column_118, >visibility_column_119
    .byte >visibility_column_120, >visibility_column_121, >visibility_column_122, >visibility_column_123
    .byte >visibility_column_124, >visibility_column_125, >visibility_column_126, >visibility_column_127
    .byte >visibility_column_128, >visibility_column_129, >visibility_column_130, >visibility_column_131
    .byte >visibility_column_132, >visibility_column_133, >visibility_column_134, >visibility_column_135
    .byte >visibility_column_136, >visibility_column_137, >visibility_column_138, >visibility_column_139
    .byte >visibility_column_140, >visibility_column_141, >visibility_column_142, >visibility_column_143
    .byte >visibility_column_144, >visibility_column_145, >visibility_column_146, >visibility_column_147
    .byte >visibility_column_148, >visibility_column_149, >visibility_column_150, >visibility_column_151
    .byte >visibility_column_152, >visibility_column_153, >visibility_column_154, >visibility_column_155
    .byte >visibility_column_156, >visibility_column_157, >visibility_column_158, >visibility_column_159
    .byte >visibility_column_160, >visibility_column_161, >visibility_column_162, >visibility_column_163
    .byte >visibility_column_164, >visibility_column_165, >visibility_column_166, >visibility_column_167
    .byte >visibility_column_168, >visibility_column_169, >visibility_column_170, >visibility_column_171
    .byte >visibility_column_172, >visibility_column_173, >visibility_column_174, >visibility_column_175
    .byte >visibility_column_176, >visibility_column_177, >visibility_column_178, >visibility_column_179
    .byte >visibility_column_180, >visibility_column_181, >visibility_column_182, >visibility_column_183
    .byte >visibility_column_184, >visibility_column_185, >visibility_column_186, >visibility_column_187
    .byte >visibility_column_188, >visibility_column_189, >visibility_column_190, >visibility_column_191

visibility_column_00:
    vis_span     $27,   1, $00
    vis_span     $32,  26, $00
    vis_direct_x $4F,   0, $1F
    vis_span     $54,   2, $00
    vis_direct_x $67,   0, $36
    vis_span     $6B,   0, $00
    vis_end

visibility_column_01:
    vis_span     $26,   4, $00
    vis_span     $32,  12, $00
    vis_direct_x $4F,   1, $1F
    vis_span     $54,   3, $00
    vis_direct_y $5E,  26, $39
    vis_direct_y $61,  26, $3C
    vis_direct_x $67,   1, $36
    vis_span     $6B,   1, $00
    vis_end

visibility_column_02:
    vis_span     $25,   4, $00
    vis_span     $32,  13, $00
    vis_direct_x $4E,   0, $1F
    vis_span     $55,   2, $00
    vis_direct_y $5C,   2, $39
    vis_direct_y $5F,   2, $3C
    vis_direct_x $65,   2, $38
    vis_span     $6A,   0, $00
    vis_end

visibility_column_03:
    vis_span     $24,   4, $00
    vis_span     $32,   5, $00
    vis_direct_x $4E,   1, $1F
    vis_span     $55,   3, $00
    vis_direct_y $5C,   3, $39
    vis_direct_y $5F,   3, $3C
    vis_direct_x $65,   3, $38
    vis_span     $68,   3, $00
    vis_end

visibility_column_04:
    vis_span     $24,   5, $00
    vis_span     $32,   4, $00
    vis_direct_x $4D,   0, $1F
    vis_direct_y $56,   2, $33
    vis_direct_y $60,   2, $3C
    vis_direct_x $66,   2, $38
    vis_span     $69,   2, $00
    vis_end

visibility_column_05:
    vis_span     $25,   5, $00
    vis_span     $32,  14, $00
    vis_direct_x $4D,   1, $1F
    vis_direct_y $56,   3, $33
    vis_direct_y $60,   3, $3C
    vis_direct_x $66,   3, $38
    vis_span     $69,   1, $00
    vis_end

visibility_column_06:
    vis_span     $26,   5, $00
    vis_span     $32,  15, $00
    vis_span     $3F,  26, $00
    vis_span     $4C,   0, $00
    vis_direct_y $57,   2, $32
    vis_direct_y $67,  49, $3C
    vis_direct_x $68,   0, $3A
    vis_end

visibility_column_07:
    vis_span     $27,   2, $00
    vis_span     $32,  26, $00
    vis_span     $40,  20, $00
    vis_span     $4C,   1, $00
    vis_direct_y $57,   3, $32
    vis_direct_x $61,  39, $30
    vis_direct_y $67,  50, $3C
    vis_direct_x $68,   1, $3A
    vis_end

visibility_column_08:
    vis_span     $27,   3, $00
    vis_span     $40,  21, $00
    vis_span     $4B,   0, $00
    vis_direct_y $58,   2, $32
    vis_direct_x $61,  40, $30
    vis_direct_x $67,   0, $3A
    vis_end

visibility_column_09:
    vis_span     $28,   2, $00
    vis_span     $40,  22, $00
    vis_span     $4B,   1, $00
    vis_direct_x $61,  41, $30
    vis_direct_x $67,   1, $3A
    vis_end

visibility_column_10:
    vis_span     $28,   1, $00
    vis_span_x   $38,   6, VIS_COND_ALWAYS, $13
    vis_direct_x $3F,   0, $16
    vis_span     $4A,   0, $00
    vis_direct_x $61,  42, $30
    vis_direct_x $66,   0, $3A
    vis_direct_y $6C,   2, $44
    vis_end

visibility_column_11:
    vis_span     $27,   0, $00
    vis_span_x   $38,   7, VIS_COND_ALWAYS, $13
    vis_direct_x $3F,  60, $15
    vis_direct_x $3F,   1, $16
    vis_span     $41,  37, VIS_COND_SURFACE
    vis_span     $4A,   1, $00
    vis_direct_x $5B,   1, $30
    vis_direct_x $66,   1, $3A
    vis_direct_y $6C,   3, $44
    vis_end

visibility_column_12:
    vis_span     $27,   1, $00
    vis_span     $38,   8, VIS_COND_ALWAYS
    vis_direct_x $3D,  26, $15
    vis_direct_x $41,  26, $16
    vis_span     $42,  37, VIS_COND_SURFACE
    vis_span     $49,   0, $00
    vis_direct_x $5A,   0, $30
    vis_direct_x $65,   0, $3A
    vis_direct_y $6D,   2, $44
    vis_end

visibility_column_13:
    vis_span     $26,   4, $00
    vis_span     $39,   9, VIS_COND_ALWAYS
    vis_span_y   $3E,  26, VIS_COND_ALWAYS, $19
    vis_span     $4A,  43, $00
    vis_direct_x $5A,   1, $30
    vis_direct_x $65,   1, $3A
    vis_direct_x $6D,   1, $41
    vis_end

visibility_column_14:
    vis_span     $25,   4, $00
    vis_span     $39,  10, VIS_COND_ALWAYS
    vis_span_y   $3E,  26, VIS_COND_ALWAYS, $18
    vis_span_y   $3E,  28, VIS_COND_ALWAYS, $19
    vis_direct_x $59,   0, $30
    vis_direct_y $5F,  43, $35
    vis_direct_x $64,   0, $3A
    vis_direct_x $6C,   0, $41
    vis_end

visibility_column_15:
    vis_span     $24,   4, $00
    vis_span     $39,   3, VIS_COND_ALWAYS
    vis_direct_x $59,   1, $30
    vis_direct_y $5E,   3, $35
    vis_direct_x $64,   1, $3A
    vis_direct_x $6C,   1, $41
    vis_end

visibility_column_16:
    vis_span     $24,   5, $00
    vis_span     $39,   0, VIS_COND_ALWAYS
    vis_direct_x $58,   0, $30
    vis_direct_y $5F,   2, $35
    vis_direct_x $63,   0, $3A
    vis_direct_x $6B,   0, $41
    vis_end

visibility_column_17:
    vis_span     $25,   5, $00
    vis_span     $39,  11, VIS_COND_ALWAYS
    vis_span_x   $3E,  26, VIS_COND_ALWAYS, $18
    vis_span_x   $3E,  27, VIS_COND_ALWAYS, $19
    vis_direct_y $5F,   3, $35
    vis_direct_x $6B,   1, $41
    vis_end

visibility_column_18:
    vis_span     $26,   5, $00
    vis_span     $39,  16, VIS_COND_ALWAYS
    vis_span_x   $3E,  26, VIS_COND_ALWAYS, $19
    vis_span     $4A,  43, $00
    vis_span     $60,   2, $00
    vis_direct_x $6A,   0, $41
    vis_end

visibility_column_19:
    vis_span     $27,   2, $00
    vis_span     $38,  17, VIS_COND_ALWAYS
    vis_direct_y $3D,  26, $15
    vis_direct_y $41,  26, $16
    vis_span     $42,  38, VIS_COND_SURFACE
    vis_span     $49,   3, $00
    vis_span     $60,   3, $00
    vis_direct_x $6A,   1, $41
    vis_end

visibility_column_20:
    vis_span     $27,   3, $00
    vis_span_y   $38,  18, VIS_COND_ALWAYS, $13
    vis_direct_y $3F,  35, $15
    vis_direct_y $3F,   2, $16
    vis_span     $41,  38, VIS_COND_SURFACE
    vis_span     $4A,   2, $00
    vis_direct_y $61,   2, $35
    vis_direct_x $69,   0, $41
    vis_end

visibility_column_21:
    vis_span     $28,   2, $00
    vis_span_y   $38,  19, VIS_COND_ALWAYS, $13
    vis_direct_y $3F,   3, $16
    vis_span     $4A,   3, $00
    vis_span_y   $55,  31, VIS_COND_ALWAYS, $2B
    vis_direct_y $67,  45, $35
    vis_direct_x $69,   1, $41
    vis_end

visibility_column_22:
    vis_span     $28,   1, $00
    vis_span     $40,  23, $00
    vis_span     $4B,   2, $00
    vis_direct_y $54,  43, $27
    vis_span_y   $55,  32, VIS_COND_ALWAYS, $2B
    vis_direct_y $67,  46, $35
    vis_direct_x $68,   0, $41
    vis_end

visibility_column_23:
    vis_span     $27,   0, $00
    vis_span     $40,  24, $00
    vis_span     $4B,   3, $00
    vis_direct_y $53,   3, $27
    vis_span_y   $55,  33, VIS_COND_ALWAYS, $2B
    vis_direct_x $5F,  61, $36
    vis_direct_y $67,  47, $35
    vis_direct_x $68,   1, $41
    vis_end

visibility_column_24:
    vis_span     $27,   1, $00
    vis_span     $32,  26, $00
    vis_span     $40,  25, $00
    vis_span     $4C,   2, $00
    vis_direct_y $54,   2, $27
    vis_span_y   $56,  34, VIS_COND_ALWAYS, $2B
    vis_direct_x $5B,   0, $36
    vis_direct_y $67,  48, $35
    vis_direct_x $67,   0, $41
    vis_end

visibility_column_25:
    vis_span     $26,   4, $00
    vis_span     $32,  12, $00
    vis_span     $3F,  26, $00
    vis_span     $4C,   3, $00
    vis_direct_y $54,   3, $27
    vis_direct_x $5B,   1, $36
    vis_direct_x $67,   1, $41
    vis_end

visibility_column_26:
    vis_span     $25,   4, $00
    vis_span     $32,  13, $00
    vis_direct_y $4D,   2, $1F
    vis_direct_y $55,   2, $27
    vis_direct_x $5A,   0, $36
    vis_direct_x $62,  60, $3A
    vis_direct_x $66,   0, $41
    vis_end

visibility_column_27:
    vis_span     $24,   4, $00
    vis_span     $32,   5, $00
    vis_direct_y $4D,   3, $1F
    vis_direct_y $55,   3, $27
    vis_direct_x $5A,   1, $36
    vis_direct_x $62,  61, $3A
    vis_direct_x $65,  61, $3D
    vis_direct_x $66,   1, $41
    vis_end

visibility_column_28:
    vis_span     $24,   5, $00
    vis_span     $32,   4, $00
    vis_direct_y $4E,   2, $1F
    vis_direct_y $53,   0, $25
    vis_direct_y $56,   2, $27
    vis_span     $59,   0, $00
    vis_direct_x $61,  26, $3A
    vis_direct_x $61,   0, $3D
    vis_direct_x $65,   0, $41
    vis_end

visibility_column_29:
    vis_span     $25,   5, $00
    vis_span     $32,  14, $00
    vis_direct_y $4E,   3, $1F
    vis_direct_y $53,   1, $25
    vis_span     $59,   1, $00
    vis_direct_x $62,  43, $3D
    vis_direct_x $64,   1, $40
    vis_direct_x $65,   1, $41
    vis_end

visibility_column_30:
    vis_span     $26,   5, $00
    vis_span     $32,  15, $00
    vis_direct_y $51,  36, $1F
    vis_direct_y $52,   0, $25
    vis_span     $58,   0, $00
    vis_direct_x $66,  26, $40
    vis_direct_x $67,  26, $41
    vis_end

visibility_column_31:
    vis_span     $27,   2, $00
    vis_span     $32,  26, $00
    vis_direct_y $52,   1, $25
    vis_span     $58,   1, $00
    vis_end

; The compositor increments before consuming selector triples. Store
; one byte before the represented sequence, including page borrows.
; Unified shape directory: col 0 = lo(row-1), col 1 = hi(row-1), col 2 = depth span.
.macro mask_shape_item col, row_label, span
    .if col = 0
        .byte <(row_label - 1)
    .elseif col = 1
        .byte >(row_label - 1)
    .else
        .byte span
    .endif
.endmacro

.macro MASK_SHAPE_TABLE col
    mask_shape_item col, shape_row_00, $07
    mask_shape_item col, shape_row_01, $07
    mask_shape_item col, shape_row_02, $07
    mask_shape_item col, shape_row_03, $07
    mask_shape_item col, shape_row_04, $07
    mask_shape_item col, shape_row_05, $07
    mask_shape_item col, shape_row_06, $06
    mask_shape_item col, shape_row_07, $07
    mask_shape_item col, shape_row_08, $09
    mask_shape_item col, shape_row_09, $0A
    mask_shape_item col, shape_row_10, $08
    mask_shape_item col, shape_row_11, $08
    mask_shape_item col, shape_row_12, $09
    mask_shape_item col, shape_row_13, $08
    mask_shape_item col, shape_row_14, $08
    mask_shape_item col, shape_row_15, $09
    mask_shape_item col, shape_row_16, $0A
    mask_shape_item col, shape_row_17, $09
    mask_shape_item col, shape_row_18, $07
    mask_shape_item col, shape_row_19, $06
    mask_shape_item col, shape_row_20, $0A
    mask_shape_item col, shape_row_21, $09
    mask_shape_item col, shape_row_22, $08
    mask_shape_item col, shape_row_23, $08
    mask_shape_item col, shape_row_24, $09
    mask_shape_item col, shape_row_25, $0A
    mask_shape_item col, shape_row_26, $09
    mask_shape_item col, shape_row_27, $06
    mask_shape_item col, shape_row_28, $06
    mask_shape_item col, shape_row_28, $07
    mask_shape_item col, shape_row_19, $07
    mask_shape_item col, shape_row_31, $06
    mask_shape_item col, shape_row_32, $06
    mask_shape_item col, shape_row_33, $07
    mask_shape_item col, shape_row_34, $08
    mask_shape_item col, shape_row_35, $0A
    mask_shape_item col, shape_row_36, $09
    mask_shape_item col, shape_row_37, $07
    mask_shape_item col, shape_row_38, $07
    mask_shape_item col, shape_row_39, $0E
    mask_shape_item col, shape_row_40, $0E
    mask_shape_item col, shape_row_41, $0D
    mask_shape_item col, shape_row_42, $0D
    mask_shape_item col, shape_row_43, $08
    mask_shape_item col, shape_row_44, $0C
    mask_shape_item col, shape_row_45, $0D
    mask_shape_item col, shape_row_46, $0D
    mask_shape_item col, shape_row_47, $0E
    mask_shape_item col, shape_row_48, $0E
    mask_shape_item col, shape_row_49, $0D
    mask_shape_item col, shape_row_50, $0D
    mask_shape_item col, shape_row_51, $06
    mask_shape_item col, shape_row_52, $06
    mask_shape_item col, shape_row_53, $07
    mask_shape_item col, shape_row_54, $06
    mask_shape_item col, shape_row_55, $07
    mask_shape_item col, shape_row_56, $07
    mask_shape_item col, shape_row_57, $07
    mask_shape_item col, shape_row_58, $0A
    mask_shape_item col, shape_row_59, $0A
    mask_shape_item col, shape_row_60, $0A
    mask_shape_item col, shape_row_61, $0A
    mask_shape_item col, shape_row_62, $06
    mask_shape_item col, shape_row_63, $06
    mask_shape_item col, shape_row_64, $09
    mask_shape_item col, shape_row_65, $07
    mask_shape_item col, shape_row_66, $07
    mask_shape_item col, shape_row_67, $07
    mask_shape_item col, shape_row_68, $09
    mask_shape_item col, shape_row_69, $08
    mask_shape_item col, shape_row_70, $07
    mask_shape_item col, shape_row_71, $08
    mask_shape_item col, shape_row_72, $07
    mask_shape_item col, shape_row_73, $07
    mask_shape_item col, shape_row_74, $04
    mask_shape_item col, shape_row_75, $08
    mask_shape_item col, shape_row_76, $07
    mask_shape_item col, shape_row_77, $08
    mask_shape_item col, shape_row_78, $07
    mask_shape_item col, shape_row_79, $04
    mask_shape_item col, shape_row_80, $09
    mask_shape_item col, shape_row_81, $09
    mask_shape_item col, shape_row_82, $07
    mask_shape_item col, shape_row_83, $07
    mask_shape_item col, shape_row_84, $0A
    mask_shape_item col, shape_row_85, $0A
    mask_shape_item col, shape_row_86, $0C
    mask_shape_item col, shape_row_87, $06
    mask_shape_item col, shape_row_88, $06
    mask_shape_item col, shape_row_26, $06
    mask_shape_item col, shape_row_90, $09
    mask_shape_item col, shape_row_91, $09
    mask_shape_item col, shape_row_92, $09
    mask_shape_item col, shape_row_93, $09
    mask_shape_item col, shape_row_94, $07
    mask_shape_item col, shape_row_95, $07
    mask_shape_item col, shape_row_96, $07
    mask_shape_item col, shape_row_97, $07
    mask_shape_item col, shape_row_98, $07
    mask_shape_item col, shape_row_99, $07
    mask_shape_item col, shape_row_100, $09
.endmacro

shape_rows_lo:
    MASK_SHAPE_TABLE 0
    .assert (* - shape_rows_lo) = MASK_SHAPE_COUNT, error, "mask shape lo count"

shape_rows_hi:
    MASK_SHAPE_TABLE 1
    .assert (* - shape_rows_hi) = MASK_SHAPE_COUNT, error, "mask shape hi count"

; Keep shape_row_00..100 in exact ROM order: several non-$FF shapes rely on reading
; the leading mask_vis ($00, $00) bytes of the physically adjacent next shape.
shape_row_00:
    mask_vis 2
    mask_edge $02
    mask_hid 2
    mask_respawn

shape_row_01:
    mask_vis 2
    mask_edge $03
    mask_hid 2
    mask_respawn

shape_row_02:
    mask_vis 2
    mask_edge $04
    mask_hid 2
    mask_respawn

shape_row_03:
    mask_vis 2
    mask_edge $05
    mask_hid 2
    mask_respawn

shape_row_04:
    mask_vis 2
    mask_edge $07
    mask_hid 2
    mask_respawn

shape_row_05:
    mask_vis 2
    mask_edge $06
    mask_hid 2
    mask_respawn

shape_row_06:
    mask_vis 2
    mask_edge $02
    mask_hid 2

shape_row_07:
    mask_vis 2
    mask_edge $0D, $0F
    mask_hid 3

shape_row_08:
    mask_vis 2
    mask_edge $08, $0B
    mask_hid 4

shape_row_09:
    mask_vis 2
    mask_edge $09, $0C
    mask_hid 4
    mask_respawn

shape_row_10:
    mask_vis 2
    mask_edge $0E, $10
    mask_hid 2
    mask_respawn

shape_row_11:
    mask_vis 2
    mask_edge $0D, $0F
    mask_hid 2
    mask_respawn

shape_row_12:
    mask_vis 2
    mask_edge $06
    mask_hid 4
    mask_respawn

shape_row_13:
    mask_vis 2
    mask_edge $06
    mask_hid 3
    mask_respawn

shape_row_14:
    mask_vis 2
    mask_edge $07
    mask_hid 3
    mask_respawn

shape_row_15:
    mask_vis 2
    mask_edge $07
    mask_hid 4
    mask_respawn

shape_row_16:
    mask_vis 2
    mask_edge $08, $0B
    mask_hid 4
    mask_respawn

shape_row_17:
    mask_vis 2
    mask_edge $09, $0C
    mask_hid 4

shape_row_18:
    mask_vis 2
    mask_edge $0E, $10
    mask_hid 3

shape_row_19:
    mask_vis 2
    mask_edge $05
    mask_hid 3

shape_row_20:
    mask_vis 2
    mask_edge $15, $16
    mask_hid 4
    mask_respawn

shape_row_21:
    mask_vis 2
    mask_edge $15, $16
    mask_hid 3
    mask_respawn

shape_row_22:
    mask_vis 2
    mask_edge $15, $16
    mask_hid 2
    mask_respawn

shape_row_23:
    mask_vis 2
    mask_edge $18, $17
    mask_hid 2
    mask_respawn

shape_row_24:
    mask_vis 2
    mask_edge $18, $17
    mask_hid 3
    mask_respawn

shape_row_25:
    mask_vis 2
    mask_edge $18, $17
    mask_hid 4
    mask_respawn

shape_row_26:
    mask_vis 2
    mask_hid 6

shape_row_27:
    mask_vis 2
    mask_edge $03
    mask_hid 3

shape_row_28:
    mask_vis 2
    mask_edge $04
    mask_hid 3

shape_row_31:
    mask_vis 2
    mask_edge $13
    mask_hid 3

shape_row_32:
    mask_vis 2
    mask_edge $14
    mask_hid 3

shape_row_33:
    mask_vis 2
    mask_edge $11
    mask_hid 3

shape_row_34:
    mask_vis 2
    mask_edge $12
    mask_hid 4

shape_row_35:
    mask_vis 2
    mask_edge $05
    mask_hid 5
    mask_respawn

shape_row_36:
    mask_vis 2
    mask_edge $04
    mask_hid 4
    mask_respawn

shape_row_37:
    mask_vis 2
    mask_edge $15, $16
    mask_hid 2

shape_row_38:
    mask_vis 2
    mask_edge $18, $17
    mask_hid 2

shape_row_39:
    mask_vis 2
    mask_edge $19
    mask_hid 9
    mask_respawn

shape_row_40:
    mask_vis 2
    mask_edge $1A
    mask_hid 9
    mask_respawn

shape_row_41:
    mask_vis 2
    mask_edge $1B
    mask_hid 8
    mask_respawn

shape_row_42:
    mask_vis 2
    mask_edge $1C
    mask_hid 8
    mask_respawn

shape_row_43:
    mask_vis 2
    mask_edge $1D
    mask_hid 4

shape_row_44:
    mask_vis 2
    mask_edge $03
    mask_hid 7
    mask_respawn

shape_row_45:
    mask_vis 2
    mask_edge $13
    mask_hid 3
    mask_respawn 6

shape_row_46:
    mask_vis 2
    mask_edge $14
    mask_hid 3
    mask_respawn 6

shape_row_47:
    mask_vis 2
    mask_edge $11
    mask_hid 9
    mask_respawn

shape_row_48:
    mask_vis 2
    mask_edge $12
    mask_hid 9
    mask_respawn

shape_row_49:
    mask_vis 2
    mask_edge $04
    mask_hid 8
    mask_respawn

shape_row_50:
    mask_vis 2
    mask_edge $05
    mask_hid 8
    mask_respawn

shape_row_51:
    mask_hid 2
    mask_edge $21
    mask_vis 4

shape_row_52:
    mask_hid 2
    mask_edge $20
    mask_vis 4

shape_row_53:
    mask_hid 2
    mask_edge $1F, $1E
    mask_vis 4

shape_row_54:
    mask_vis 2
    mask_edge $22
    mask_hid 1
    mask_respawn

shape_row_55:
    mask_vis 2
    mask_edge $1D
    mask_hid 2
    mask_respawn

shape_row_56:
    mask_vis 2
    mask_edge $02
    mask_hid 3

shape_row_57:
    mask_vis 2
    mask_edge $03
    mask_hid 3

shape_row_58:
    mask_vis 2
    mask_edge $23
    mask_hid 5
    mask_respawn

shape_row_59:
    mask_vis 2
    mask_edge $24, $25
    mask_hid 4
    mask_respawn

shape_row_60:
    mask_vis 2
    mask_edge $02
    mask_hid 5
    mask_respawn

shape_row_61:
    mask_vis 2
    mask_edge $03
    mask_hid 5
    mask_respawn

shape_row_62:
    mask_hid 2
    mask_edge $26
    mask_vis 4

shape_row_63:
    mask_hid 2
    mask_edge $27
    mask_vis 4

shape_row_64:
    mask_vis 2
    mask_edge $28
    mask_hid 2
    mask_edge $29
    mask_vis 4

shape_row_65:
    mask_vis 2
    mask_edge $2A
    mask_hid 2
    mask_respawn

shape_row_66:
    mask_vis 2
    mask_edge $2B
    mask_hid 2
    mask_respawn

shape_row_67:
    mask_vis 2
    mask_edge $2C
    mask_hid 2
    mask_respawn

shape_row_68:
    mask_vis 2
    mask_edge $2D
    mask_hid 4
    mask_respawn

shape_row_69:
    mask_vis 2
    mask_edge $05
    mask_hid 1
    mask_edge $27
    mask_vis 4

shape_row_70:
    mask_vis 2
    mask_edge $04, $20
    mask_vis 4

shape_row_71:
    mask_vis 2
    mask_edge $05, $2E, $2F
    mask_vis 4
; Two shape bodies ($48/$49) absent from all visibility programs
shape_row_72:
    mask_vis 2
    mask_edge $04, $26
    mask_vis 4

shape_row_73:
    mask_vis 2
    mask_edge $05, $21
    mask_vis 4

shape_row_74:
    mask_hid 2
    mask_respawn

shape_row_75:
    mask_vis 2
    mask_edge $02, $31, $30
    mask_vis 5

shape_row_76:
    mask_vis 2
    mask_edge $03, $27
    mask_vis 5

shape_row_77:
    mask_vis 2
    mask_edge $02
    mask_hid 1
    mask_edge $20
    mask_vis 5

shape_row_78:
    mask_vis 2
    mask_edge $32
    mask_hid 2
    mask_respawn

shape_row_79:
    mask_vis 2
    mask_edge $33
    mask_vis 2

shape_row_80:
    mask_vis 2
    mask_edge $34, $35, $0F
    mask_hid 3

shape_row_81:
    mask_vis 2
    mask_edge $36, $37, $10
    mask_hid 3

shape_row_82:
    mask_vis 2
    mask_edge $38
    mask_hid 3

shape_row_83:
    mask_vis 2
    mask_edge $39
    mask_hid 3

shape_row_84:
    mask_vis 2
    mask_edge $04, $26, $02
    mask_hid 3
    mask_respawn

shape_row_85:
    mask_vis 2
    mask_edge $05, $21, $03
    mask_hid 3
    mask_respawn

shape_row_86:
    mask_vis 2
    mask_edge $09, $0C
    mask_hid 6
    mask_respawn

shape_row_87:
    mask_vis 2
    mask_edge $3A
    mask_hid 2

shape_row_88:
    mask_vis 2
    mask_edge $3B
    mask_hid 2

shape_row_90:
    mask_vis 2
    mask_edge $02
    mask_hid 4
    mask_respawn

shape_row_91:
    mask_vis 2
    mask_edge $03
    mask_hid 4
    mask_respawn

shape_row_92:
    mask_vis 2
    mask_edge $04
    mask_hid 4
    mask_respawn

shape_row_93:
    mask_vis 2
    mask_edge $05
    mask_hid 4
    mask_respawn

shape_row_94:
    mask_vis 2
    mask_edge $11
    mask_hid 2
    mask_respawn

shape_row_95:
    mask_vis 2
    mask_edge $3C
    mask_hid 2
    mask_respawn

shape_row_96:
    mask_vis 2
    mask_edge $1D
    mask_hid 2
    mask_respawn

shape_row_97:
    mask_vis 2
    mask_edge $13
    mask_hid 2
    mask_respawn

shape_row_98:
    mask_vis 2
    mask_edge $3D
    mask_hid 2
    mask_respawn

shape_row_99:
    mask_vis 2
    mask_edge $14
    mask_hid 2
    mask_respawn

shape_row_100:
    mask_vis 2
    mask_edge $3E
    mask_hid 4
    mask_respawn

shape_spans:
    MASK_SHAPE_TABLE 2
    .assert (* - shape_spans) = MASK_SHAPE_COUNT, error, "mask shape span count"

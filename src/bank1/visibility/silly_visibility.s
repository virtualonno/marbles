; Bank 1: Silly mask columns.

visibility_column_128:
    vis_direct_y $2B,   3, $16
    vis_direct_y $3B,   3, $26
    vis_direct_x $67,   1, $3A
    vis_direct_x $6C,   1, $3F
    vis_direct_x $7B,   0, $4C
    vis_end

visibility_column_129:
    vis_direct_x $2B,   0, $07
    vis_direct_x $3B,   0, $17
    vis_direct_x $66,   0, $3A
    vis_direct_x $6B,   0, $3F
    vis_direct_y $72,  26, $52
    vis_direct_x $7B,   1, $4C
    vis_span_y   $89,  26, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_130:
    vis_direct_x $2B,   1, $07
    vis_direct_y $2F,  26, $16
    vis_direct_x $3B,   1, $17
    vis_direct_x $66,   1, $3A
    vis_direct_x $6B,   1, $3F
    vis_direct_y $6F,  26, $4E
    vis_direct_y $70,   2, $52
    vis_direct_x $7A,   0, $4C
    vis_span_y   $86,  28, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_131:
    vis_direct_x $2A,   0, $07
    vis_direct_y $2D,   2, $16
    vis_span_x   $33,  82, VIS_COND_ALWAYS, $12
    vis_span_x   $3A,   0, VIS_COND_ALWAYS, $17
    vis_span_x   $3C,  82, VIS_COND_ALWAYS, $1B
    vis_direct_x $65,   0, $3A
    vis_direct_x $6A,   0, $3F
    vis_direct_y $6D,   5, $4E
    vis_direct_y $70,   3, $52
    vis_direct_x $7A,   1, $4C
    vis_span_y   $86,  19, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_132:
    vis_direct_x $2A,   1, $07
    vis_direct_y $2D,   3, $16
    vis_span_x   $32,   6, VIS_COND_ALWAYS, $12
    vis_span_x   $3A,   1, VIS_COND_ALWAYS, $17
    vis_span_x   $3B,   6, VIS_COND_ALWAYS, $1B
    vis_span_y   $48,   2, VIS_COND_ALWAYS, $2D
    vis_direct_x $65,   1, $3A
    vis_direct_x $6A,   1, $3F
    vis_direct_y $70,  26, $4E
    vis_direct_y $71,   2, $52
    vis_direct_x $79,   0, $4C
    vis_span_y   $87,  28, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_133:
    vis_direct_x $29,   0, $07
    vis_direct_y $2E,   2, $16
    vis_span_x   $33,  80, VIS_COND_ALWAYS, $13
    vis_span_x   $39,   0, VIS_COND_ALWAYS, $17
    vis_span_x   $3C,  80, VIS_COND_ALWAYS, $1C
    vis_span_y   $48,   3, VIS_COND_ALWAYS, $2D
    vis_direct_x $5B,  61, $32
    vis_direct_x $64,   0, $3A
    vis_direct_y $69,  26, $47
    vis_direct_x $6C,  26, $3F
    vis_direct_y $70,  26, $4E
    vis_direct_y $71,   3, $52
    vis_direct_x $79,   1, $4C
    vis_span_y   $87,  19, VIS_COND_ALWAYS, $5D
    vis_direct_y $99,  26, $67
    vis_end

visibility_column_134:
    vis_direct_x $29,   1, $07
    vis_direct_y $2E,   3, $16
    vis_span_x   $33,  81, VIS_COND_ALWAYS, $15
    vis_span_x   $39,   1, VIS_COND_ALWAYS, $17
    vis_span_x   $3C,  81, VIS_COND_ALWAYS, $1E
    vis_direct_y $44,  43, $27
    vis_span_y   $49,   2, VIS_COND_ALWAYS, $2D
    vis_direct_x $5A,  60, $32
    vis_direct_x $64,   1, $3A
    vis_direct_y $67,   2, $47
    vis_direct_y $72,   2, $52
    vis_direct_x $78,   0, $4C
    vis_span_y   $88,  28, VIS_COND_ALWAYS, $5D
    vis_direct_y $97,   2, $67
    vis_end

visibility_column_135:
    vis_direct_x $2B,  26, $07
    vis_direct_y $2F,   2, $16
    vis_span_x   $32,  19, VIS_COND_ALWAYS, $15
    vis_span_x   $38,   0, VIS_COND_ALWAYS, $17
    vis_span_x   $3B,  19, VIS_COND_ALWAYS, $1E
    vis_direct_y $43,   3, $27
    vis_span_y   $49,   3, VIS_COND_ALWAYS, $2D
    vis_span_x   $57,   1, VIS_COND_ALWAYS, $32
    vis_direct_x $63,   0, $3A
    vis_direct_y $68,  22, $47
    vis_direct_x $71,  61, $45
    vis_direct_y $72,  78, $52
    vis_span     $72,  56, VIS_COND_ALWAYS
    vis_direct_x $79,  43, $4C
    vis_span_y   $88,  19, VIS_COND_ALWAYS, $5D
    vis_direct_y $97,   3, $67
    vis_end

visibility_column_136:
    vis_direct_y $2F,   3, $16
    vis_span_x   $33,  83, VIS_COND_ALWAYS, $15
    vis_span_x   $38,   1, VIS_COND_ALWAYS, $17
    vis_span_x   $3C,  83, VIS_COND_ALWAYS, $1E
    vis_direct_y $44,   2, $27
    vis_span_y   $4A,   2, VIS_COND_ALWAYS, $2D
    vis_span_x   $4F,  27, VIS_COND_ALWAYS, $2D
    vis_direct_x $56,   0, $32
    vis_direct_x $63,   1, $3A
    vis_direct_y $6B,  35, $47
    vis_direct_x $70,  60, $45
    vis_direct_y $72,   1, $52
    vis_span     $72,  57, VIS_COND_ALWAYS
    vis_span_x   $83,   6, VIS_COND_ALWAYS, $50
    vis_span_y   $89,  28, VIS_COND_ALWAYS, $5D
    vis_direct_y $98,   2, $67
    vis_span_x   $A6,  15, VIS_COND_ALWAYS, $67
    vis_end

visibility_column_137:
    vis_direct_y $30,   2, $16
    vis_span_x   $37,   0, VIS_COND_ALWAYS, $17
    vis_direct_y $44,   3, $27
    vis_span_y   $4A,   3, VIS_COND_ALWAYS, $2D
    vis_span_x   $50,   8, VIS_COND_ALWAYS, $2D
    vis_direct_x $56,   1, $32
    vis_direct_x $62,   0, $3A
    vis_direct_y $6B,  36, $47
    vis_direct_x $6D,   1, $45
    vis_direct_y $70,   0, $52
    vis_span     $71,  56, VIS_COND_ALWAYS
    vis_span_x   $83,  27, VIS_COND_ALWAYS, $50
    vis_span_y   $83,  27, VIS_COND_ALWAYS, $56
    vis_span_y   $89,  19, VIS_COND_ALWAYS, $5D
    vis_direct_y $98,   3, $67
    vis_span_x   $A5,  15, VIS_COND_ALWAYS, $67
    vis_span_x   $A0,  15, VIS_COND_ALWAYS, $67
    vis_direct_y $AA,  26, $71
    vis_end

visibility_column_138:
    vis_direct_y $30,   3, $16
    vis_span_x   $37,   1, VIS_COND_ALWAYS, $17
    vis_direct_y $45,   2, $27
    vis_span_y   $4B,   2, VIS_COND_ALWAYS, $2D
    vis_span_x   $4D,   7, VIS_COND_ALWAYS, $2E
    vis_span_x   $55,   0, VIS_COND_ALWAYS, $32
    vis_direct_x $62,   1, $3A
    vis_direct_x $6C,   0, $45
    vis_direct_y $70,   3, $52
    vis_span     $70,  19, VIS_COND_ALWAYS
    vis_span_x   $83,  28, VIS_COND_ALWAYS, $50
    vis_span_y   $83,  28, VIS_COND_ALWAYS, $56
    vis_span_y   $8A,  28, VIS_COND_ALWAYS, $5D
    vis_direct_x $98,   4, $61
    vis_span_x   $A4,  15, VIS_COND_ALWAYS, $67
    vis_direct_y $A8,   2, $71
    vis_direct_x $AE,  60, $6F
    vis_end

visibility_column_139:
    vis_direct_y $31,   2, $16
    vis_direct_y $45,   3, $27
    vis_direct_y $4B,   3, $2D
    vis_span_x   $4D,  18, VIS_COND_ALWAYS, $30
    vis_span_x   $55,   1, VIS_COND_ALWAYS, $32
    vis_direct_y $62,   5, $40
    vis_direct_x $6C,   1, $45
    vis_direct_y $72,   5, $52
    vis_span_y   $83,  19, VIS_COND_ALWAYS, $56
    vis_span_y   $8A,  19, VIS_COND_ALWAYS, $5D
    vis_direct_x $97,   4, $61
    vis_direct_y $9C,  26, $67
    vis_span_x   $A3,  15, VIS_COND_ALWAYS, $67
    vis_direct_y $A8,   3, $71
    vis_direct_x $AE,  61, $6F
    vis_end

visibility_column_140:
    vis_direct_y $31,   3, $16
    vis_direct_y $46,   2, $27
    vis_direct_y $4C,   2, $2D
    vis_span_x   $50,  17, VIS_COND_ALWAYS, $30
    vis_span_x   $54,   0, VIS_COND_ALWAYS, $32
    vis_span_x   $59,   0, VIS_COND_ALWAYS, $37
    vis_direct_y $65,  26, $3F
    vis_direct_x $6B,   0, $45
    vis_direct_y $6F,   3, $4B
    vis_direct_y $71,  26, $4B
    vis_direct_y $73,   5, $52
    vis_span_x   $7B,  26, VIS_COND_ALWAYS, $4D
    vis_span_y   $8B,  28, VIS_COND_ALWAYS, $5D
    vis_direct_x $96,   4, $61
    vis_direct_y $9A,   5, $67
    vis_span_x   $A2,  15, VIS_COND_ALWAYS, $67
    vis_direct_y $A9,   2, $71
    vis_direct_x $AD,  26, $6F
    vis_end

visibility_column_141:
    vis_direct_y $32,   2, $16
    vis_direct_y $46,   3, $27
    vis_direct_y $4C,   3, $2D
    vis_span_x   $4F,  28, VIS_COND_ALWAYS, $30
    vis_span_x   $54,   1, VIS_COND_ALWAYS, $32
    vis_span_x   $59,   1, VIS_COND_ALWAYS, $37
    vis_direct_y $65,  26, $3F
    vis_direct_x $6B,   1, $45
    vis_direct_y $6F,   1, $4B
    vis_span     $6F,  56, VIS_COND_ALWAYS
    vis_direct_y $74,   2, $52
    vis_span_x   $7B,  26, VIS_COND_ALWAYS, $4D
    vis_span_x   $81,  27, VIS_COND_ALWAYS, $50
    vis_span_y   $81,  27, VIS_COND_ALWAYS, $52
    vis_span_x   $86,  27, VIS_COND_ALWAYS, $55
    vis_span_y   $86,  27, VIS_COND_ALWAYS, $57
    vis_span_y   $8B,  19, VIS_COND_ALWAYS, $5D
    vis_direct_y $94,  26, $61
    vis_direct_x $95,   4, $61
    vis_direct_y $9B,   5, $67
    vis_span_x   $A1,  15, VIS_COND_ALWAYS, $67
    vis_direct_y $A9,   3, $71
    vis_end

visibility_column_142:
    vis_direct_y $32,   3, $16
    vis_span_x   $45,   1, VIS_COND_ALWAYS, $25
    vis_direct_y $4D,   2, $2D
    vis_span_x   $53,   0, VIS_COND_ALWAYS, $32
    vis_span_x   $58,   0, VIS_COND_ALWAYS, $37
    vis_direct_y $63,   2, $3F
    vis_direct_x $6A,   0, $45
    vis_direct_y $6E,   0, $4B
    vis_span     $6F,  57, VIS_COND_ALWAYS
    vis_direct_y $74,   3, $52
    vis_span     $7B,  52, VIS_COND_ALWAYS
    vis_span_x   $81,  28, VIS_COND_ALWAYS, $50
    vis_span_y   $81,  28, VIS_COND_ALWAYS, $52
    vis_span_x   $86,  28, VIS_COND_ALWAYS, $55
    vis_span_y   $86,  28, VIS_COND_ALWAYS, $57
    vis_span_y   $8C,  28, VIS_COND_ALWAYS, $5D
    vis_direct_y $92,   5, $61
    vis_direct_x $97,  26, $61
    vis_direct_y $9C,   5, $67
    vis_span_x   $A1,  26, VIS_COND_ALWAYS, $67
    vis_direct_x $A9,   0, $6F
    vis_end

visibility_column_143:
    vis_direct_y $33,   2, $16
    vis_span_x   $45,   8, VIS_COND_ALWAYS, $25
    vis_direct_y $4D,   3, $2D
    vis_span_x   $53,   1, VIS_COND_ALWAYS, $32
    vis_span_x   $58,   1, VIS_COND_ALWAYS, $37
    vis_direct_y $63,   3, $3F
    vis_direct_x $6A,   1, $45
    vis_span     $6E,  56, VIS_COND_ALWAYS
    vis_direct_y $74,  74, $52
    vis_span     $7B,  51, VIS_COND_ALWAYS
    vis_span_y   $8C,  19, VIS_COND_ALWAYS, $5D
    vis_direct_y $93,   5, $61
    vis_direct_y $9D,   5, $67
    vis_direct_x $A9,   1, $70
    vis_end

visibility_column_144:
    vis_direct_y $33,   3, $16
    vis_span_x   $42,   7, VIS_COND_ALWAYS, $26
    vis_span_x   $45,  74, VIS_COND_ALWAYS, $26
    vis_span_x   $4C,   1, VIS_COND_ALWAYS, $2D
    vis_span_x   $57,   0, VIS_COND_ALWAYS, $37
    vis_direct_x $63,   0, $3F
    vis_direct_x $69,   0, $46
    vis_span     $71,  58, VIS_COND_ALWAYS
    vis_span     $7B,  62, VIS_COND_ALWAYS
    vis_span_x   $8C,   6, VIS_COND_ALWAYS, $5D
    vis_direct_x $93,   4, $61
    vis_direct_x $9D,   4, $67
    vis_direct_y $A9,   2, $70
    vis_end

visibility_column_145:
    vis_direct_y $34,   2, $16
    vis_span_x   $42,  18, VIS_COND_ALWAYS, $28
    vis_span_x   $4D,  16, VIS_COND_ALWAYS, $2D
    vis_span_x   $57,   1, VIS_COND_ALWAYS, $37
    vis_direct_y $62,  26, $3A
    vis_direct_x $63,   1, $3F
    vis_direct_y $6A,  43, $45
    vis_span     $71,  59, VIS_COND_ALWAYS
    vis_span     $7B,  63, VIS_COND_ALWAYS
    vis_span_x   $88,  27, VIS_COND_ALWAYS, $59
    vis_span_x   $8C,  27, VIS_COND_ALWAYS, $5D
    vis_direct_x $92,   4, $61
    vis_direct_y $97,  26, $61
    vis_direct_x $9C,   4, $67
    vis_span_y   $A1,  26, VIS_COND_ALWAYS, $67
    vis_direct_y $A9,   3, $6F
    vis_end

visibility_column_146:
    vis_direct_y $34,   3, $16
    vis_span_x   $45,  17, VIS_COND_ALWAYS, $28
    vis_span_x   $49,   7, VIS_COND_ALWAYS, $2E
    vis_span_x   $4C,  74, VIS_COND_ALWAYS, $2E
    vis_direct_x $56,   0, $37
    vis_direct_y $60,   2, $3A
    vis_direct_x $65,  26, $3F
    vis_direct_y $66,  43, $3F
    vis_direct_y $6A,  22, $44
    vis_direct_y $74,   2, $4B
    vis_span_y   $7B,  26, VIS_COND_ALWAYS, $4D
    vis_span_x   $83,   4, VIS_COND_ALWAYS, $53
    vis_span_x   $87,   6, VIS_COND_ALWAYS, $59
    vis_span_x   $8B,   6, VIS_COND_ALWAYS, $5D
    vis_direct_x $94,  26, $61
    vis_direct_y $95,   5, $61
    vis_direct_x $9B,   4, $67
    vis_span_y   $A1,  12, VIS_COND_ALWAYS, $67
    vis_direct_x $A9,   0, $71
    vis_end

visibility_column_147:
    vis_direct_x $34,   0, $19
    vis_span_x   $44,  28, VIS_COND_ALWAYS, $28
    vis_span_x   $49,  18, VIS_COND_ALWAYS, $30
    vis_direct_x $56,   1, $37
    vis_direct_y $60,   3, $3A
    vis_direct_y $65,   3, $3F
    vis_direct_y $6B,  22, $44
    vis_direct_y $74,   3, $4B
    vis_span_y   $7B,  26, VIS_COND_ALWAYS, $4D
    vis_span_x   $82,   4, VIS_COND_ALWAYS, $53
    vis_span_x   $85,  27, VIS_COND_ALWAYS, $57
    vis_span_y   $85,  27, VIS_COND_ALWAYS, $53
    vis_span_x   $87,  27, VIS_COND_ALWAYS, $59
    vis_span_x   $8B,  27, VIS_COND_ALWAYS, $5D
    vis_direct_y $96,   5, $61
    vis_direct_x $9A,   4, $67
    vis_span_y   $A2,  12, VIS_COND_ALWAYS, $67
    vis_direct_x $A9,   1, $71
    vis_direct_y $AD,  26, $6F
    vis_end

visibility_column_148:
    vis_span     $2E,  35, VIS_COND_SURFACE
    vis_direct_x $34,  11, $19
    vis_span_x   $4D,   9, VIS_COND_ALWAYS, $30
    vis_direct_x $55,   0, $37
    vis_direct_y $61,   2, $3A
    vis_direct_y $66,   2, $3F
    vis_direct_y $6B,   3, $44
    vis_direct_y $75,   2, $4B
    vis_direct_y $76,   2, $4C
    vis_span_x   $84,  26, VIS_COND_ALWAYS, $53
    vis_span_x   $88,  26, VIS_COND_ALWAYS, $53
    vis_span_y   $85,  28, VIS_COND_ALWAYS, $54
    vis_span_x   $86,   6, VIS_COND_ALWAYS, $59
    vis_span_x   $8A,   6, VIS_COND_ALWAYS, $5D
    vis_direct_y $97,   5, $61
    vis_direct_x $9C,  26, $67
    vis_span_y   $A3,  12, VIS_COND_ALWAYS, $67
    vis_direct_x $A8,   0, $71
    vis_direct_y $AD,  36, $6F
    vis_end

visibility_column_149:
    vis_span     $2E,  36, VIS_COND_SURFACE
    vis_direct_x $34,  16, $19
    vis_span_x   $4B,  28, VIS_COND_ALWAYS, $30
    vis_span_x   $50,   1, VIS_COND_ALWAYS, $32
    vis_direct_x $55,   1, $37
    vis_direct_y $61,   3, $3A
    vis_direct_y $66,   3, $3F
    vis_direct_y $6C,   2, $44
    vis_direct_y $76,   3, $4C
    vis_span_y   $85,  19, VIS_COND_ALWAYS, $53
    vis_span_x   $88,  43, VIS_COND_ALWAYS, $59
    vis_span_x   $8A,  27, VIS_COND_ALWAYS, $5D
    vis_direct_y $98,   5, $61
    vis_span_y   $A4,  12, VIS_COND_ALWAYS, $67
    vis_direct_x $A8,   1, $71
    vis_direct_y $AE,  35, $6F
    vis_end

visibility_column_150:
    vis_span     $2F,  35, VIS_COND_SURFACE
    vis_span_x   $4F,   0, VIS_COND_ALWAYS, $32
    vis_direct_x $54,   0, $37
    vis_direct_y $64,  36, $3A
    vis_direct_x $66,   0, $45
    vis_direct_x $6C,   1, $4A
    vis_direct_y $77,   2, $4C
    vis_span_y   $86,  28, VIS_COND_ALWAYS, $53
    vis_span_x   $89,   6, VIS_COND_ALWAYS, $5D
    vis_direct_x $98,   0, $67
    vis_span_y   $A5,  12, VIS_COND_ALWAYS, $67
    vis_direct_x $AA,  26, $71
    vis_end

visibility_column_151:
    vis_span_x   $4F,   1, VIS_COND_ALWAYS, $32
    vis_direct_x $54,   1, $37
    vis_direct_y $65,  35, $3A
    vis_direct_x $66,   1, $45
    vis_direct_x $6B,   0, $4A
    vis_direct_y $77,   3, $4C
    vis_span_x   $89,  27, VIS_COND_ALWAYS, $5D
    vis_direct_x $98,   1, $67
    vis_span_y   $A6,  12, VIS_COND_ALWAYS, $67
    vis_end

visibility_column_152:
    vis_span_y   $30,  27, VIS_COND_ALWAYS, $13
    vis_span_x   $39,   7, VIS_COND_ALWAYS, $21
    vis_span_x   $40,  61, VIS_COND_ALWAYS, $24
    vis_span_x   $47,  27, VIS_COND_ALWAYS, $2D
    vis_span_x   $4E,   0, VIS_COND_ALWAYS, $32
    vis_direct_x $53,   0, $37
    vis_direct_x $65,   0, $46
    vis_direct_x $6B,   1, $4A
    vis_direct_y $78,   2, $4C
    vis_span_x   $88,   6, VIS_COND_ALWAYS, $5D
    vis_direct_x $97,   0, $67
    vis_end

visibility_column_153:
    vis_span_y   $30,  28, VIS_COND_ALWAYS, $13
    vis_span_x   $36,  60, VIS_COND_ALWAYS, $1E
    vis_span_x   $39,   8, VIS_COND_ALWAYS, $21
    vis_span_x   $3F,  60, VIS_COND_ALWAYS, $24
    vis_span_x   $48,   8, VIS_COND_ALWAYS, $2D
    vis_span_x   $4E,   1, VIS_COND_ALWAYS, $32
    vis_direct_x $53,   1, $37
    vis_direct_y $66,  43, $3D
    vis_direct_x $6A,   0, $4A
    vis_direct_y $78,   3, $4C
    vis_span_x   $88,  27, VIS_COND_ALWAYS, $5D
    vis_direct_x $97,   1, $67
    vis_end

visibility_column_154:
    vis_span_y   $30,  19, VIS_COND_ALWAYS, $12
    vis_span_x   $36,  61, VIS_COND_ALWAYS, $1E
    vis_span_y   $36,  26, VIS_COND_ALWAYS, $14
    vis_span_x   $36,   7, VIS_COND_ALWAYS, $21
    vis_span_x   $3F,  61, VIS_COND_ALWAYS, $24
    vis_span_x   $45,   7, VIS_COND_ALWAYS, $30
    vis_span_x   $4D,   0, VIS_COND_ALWAYS, $32
    vis_direct_x $52,   0, $37
    vis_direct_y $66,  22, $3C
    vis_direct_x $6A,   1, $4A
    vis_direct_y $79,   2, $4C
    vis_span_x   $87,   6, VIS_COND_ALWAYS, $5D
    vis_direct_x $99,  26, $67
    vis_end

visibility_column_155:
    vis_span_y   $31,  28, VIS_COND_ALWAYS, $12
    vis_span_y   $33,  28, VIS_COND_ALWAYS, $14
    vis_span_x   $35,  26, VIS_COND_ALWAYS, $1E
    vis_span_x   $38,  60, VIS_COND_ALWAYS, $21
    vis_span_x   $3C,   8, VIS_COND_ALWAYS, $24
    vis_span_x   $45,  18, VIS_COND_ALWAYS, $30
    vis_direct_x $4D,   1, $32
    vis_direct_x $52,   1, $37
    vis_direct_y $67,  22, $3C
    vis_direct_x $6C,  26, $4A
    vis_direct_y $79,   3, $4C
    vis_span_x   $87,  27, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_156:
    vis_span_y   $31,  19, VIS_COND_ALWAYS, $12
    vis_span_y   $33,  19, VIS_COND_ALWAYS, $14
    vis_span_x   $36,  43, VIS_COND_ALWAYS, $21
    vis_span_x   $39,   7, VIS_COND_ALWAYS, $24
    vis_span_x   $48,  17, VIS_COND_ALWAYS, $30
    vis_direct_x $4C,   0, $32
    vis_direct_x $51,   0, $37
    vis_direct_y $67,   3, $3C
    vis_direct_y $7A,   2, $4C
    vis_span_x   $86,   6, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_157:
    vis_span_y   $34,  28, VIS_COND_ALWAYS, $14
    vis_span_x   $39,   8, VIS_COND_ALWAYS, $24
    vis_span_x   $47,  28, VIS_COND_ALWAYS, $30
    vis_direct_x $4C,   1, $32
    vis_direct_x $51,   1, $37
    vis_direct_y $68,   2, $3C
    vis_direct_y $7A,   3, $4C
    vis_span_x   $86,  27, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_158:
    vis_span_x   $36,  27, VIS_COND_ALWAYS, $24
    vis_span_x   $44,  27, VIS_COND_ALWAYS, $2D
    vis_direct_x $4B,   0, $32
    vis_direct_x $53,  26, $37
    vis_direct_y $69,  43, $3C
    vis_direct_y $7B,   2, $4C
    vis_span_x   $89,  26, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_159:
    vis_span_x   $35,   6, VIS_COND_ALWAYS, $24
    vis_span_x   $45,   8, VIS_COND_ALWAYS, $2D
    vis_direct_x $4B,   1, $32
    vis_direct_y $69,  22, $3C
    vis_direct_y $7B,   3, $4C
    vis_end

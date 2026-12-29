; Bank 1: Intermediate mask columns.

visibility_column_64:
    vis_direct_x $26,   0, $02
    vis_span     $32,   1, $00
    vis_span     $35,  26, VIS_COND_ALWAYS
    vis_span     $3D,  26, VIS_COND_ALWAYS
    vis_direct_x $5F,   0, $32
    vis_direct_x $84,   0, $40
    vis_direct_x $93,   0, $4F
    vis_end

visibility_column_65:
    vis_direct_x $26,   1, $02
    vis_span     $31,   0, $00
    vis_span_x   $33,  28, VIS_COND_ALWAYS, $14
    vis_span_y   $3B,  28, VIS_COND_ALWAYS, $25
    vis_span_y   $3D,  28, VIS_COND_ALWAYS, $27
    vis_direct_x $5F,   1, $32
    vis_direct_x $84,   1, $40
    vis_direct_x $93,   1, $4F
    vis_end

visibility_column_66:
    vis_direct_x $25,   0, $02
    vis_span     $31,   1, $00
    vis_span_x   $33,  19, VIS_COND_ALWAYS, $14
    vis_span_y   $3B,  19, VIS_COND_ALWAYS, $25
    vis_span_y   $3D,  19, VIS_COND_ALWAYS, $27
    vis_direct_x $5E,   0, $32
    vis_direct_x $83,   0, $40
    vis_direct_y $87,  43, $50
    vis_direct_y $89,  43, $52
    vis_direct_x $94,  16, $4F
    vis_end

visibility_column_67:
    vis_direct_y $25,   3, $10
    vis_span     $30,   0, $00
    vis_span_x   $34,  28, VIS_COND_ALWAYS, $14
    vis_span_y   $3E,  28, VIS_COND_ALWAYS, $27
    vis_direct_x $5E,   1, $32
    vis_direct_x $83,   1, $40
    vis_direct_y $86,   3, $50
    vis_direct_y $88,   3, $52
    vis_direct_x $91,  11, $4F
    vis_end

visibility_column_68:
    vis_direct_y $26,   2, $10
    vis_span     $30,   1, $00
    vis_span_x   $34,  19, VIS_COND_ALWAYS, $14
    vis_span_y   $3E,  19, VIS_COND_ALWAYS, $27
    vis_direct_x $5B,  60, $2D
    vis_direct_x $5D,   0, $32
    vis_direct_x $85,  26, $40
    vis_direct_y $87,   2, $50
    vis_direct_y $89,   2, $52
    vis_direct_x $8F,   4, $4F
    vis_end

visibility_column_69:
    vis_direct_y $26,   3, $10
    vis_span     $2F,   0, $00
    vis_span_x   $32,   6, VIS_COND_ALWAYS, $10
    vis_span_x   $35,  28, VIS_COND_ALWAYS, $14
    vis_span_x   $3A,   6, VIS_COND_ALWAYS, $18
    vis_span_x   $3C,   6, VIS_COND_ALWAYS, $1A
    vis_direct_x $5B,  61, $2D
    vis_direct_x $5D,   1, $32
    vis_direct_y $89,   3, $52
    vis_direct_x $8E,   4, $50
    vis_span_y   $97,  61, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_70:
    vis_direct_y $27,   2, $0F
    vis_direct_y $28,   2, $10
    vis_span     $2F,   1, $00
    vis_span_x   $32,  27, VIS_COND_ALWAYS, $10
    vis_span_x   $35,  19, VIS_COND_ALWAYS, $14
    vis_span_x   $3A,  27, VIS_COND_ALWAYS, $18
    vis_span_x   $3C,  27, VIS_COND_ALWAYS, $1A
    vis_direct_x $57,   0, $2D
    vis_direct_x $5C,   0, $32
    vis_direct_x $89,  60, $45
    vis_direct_y $8A,   2, $52
    vis_direct_x $90,  36, $50
    vis_span_y   $96,  12, VIS_COND_ALWAYS, $5D
    vis_end

visibility_column_71:
    vis_direct_y $29,  22, $10
    vis_span     $2E,   0, $00
    vis_span_x   $31,   6, VIS_COND_ALWAYS, $10
    vis_span_x   $35,   6, VIS_COND_ALWAYS, $15
    vis_span_x   $39,   6, VIS_COND_ALWAYS, $18
    vis_span_x   $3E,  26, VIS_COND_ALWAYS, $1A
    vis_direct_y $45,   9, $25
    vis_direct_y $4F,  26, $2B
    vis_direct_x $57,   1, $2D
    vis_direct_x $5C,   1, $32
    vis_direct_x $89,  61, $45
    vis_direct_y $8A,   3, $52
    vis_direct_x $91,   1, $50
    vis_direct_y $95,   5, $5C
    vis_end

visibility_column_72:
    vis_direct_y $2C,   9, $10
    vis_span_x   $2E,   1, VIS_COND_ALWAYS, $0E
    vis_span_x   $31,  27, VIS_COND_ALWAYS, $10
    vis_span_x   $35,  27, VIS_COND_ALWAYS, $15
    vis_span_x   $39,  27, VIS_COND_ALWAYS, $18
    vis_direct_y $45,  10, $25
    vis_span_y   $4D,   2, VIS_COND_ALWAYS, $2B
    vis_direct_x $56,   0, $2D
    vis_direct_x $5B,   0, $32
    vis_direct_x $6A,  60, $3E
    vis_direct_x $85,   0, $45
    vis_direct_y $8B,   2, $52
    vis_direct_x $90,   0, $50
    vis_span     $97,  10, $00
    vis_end

visibility_column_73:
    vis_direct_y $2C,  10, $10
    vis_span_x   $2D,   0, VIS_COND_ALWAYS, $0E
    vis_span_x   $30,   6, VIS_COND_ALWAYS, $10
    vis_span_x   $34,   6, VIS_COND_ALWAYS, $15
    vis_span     $38,   6, VIS_COND_ALWAYS
    vis_direct_y $48,   9, $25
    vis_span_y   $4D,   3, VIS_COND_ALWAYS, $2B
    vis_direct_x $56,   1, $2D
    vis_direct_y $5B,  26, $36
    vis_direct_x $5C,  43, $32
    vis_direct_x $6A,  61, $3E
    vis_direct_x $85,   1, $45
    vis_direct_x $8B,   1, $4B
    vis_direct_x $90,   1, $50
    vis_span     $97,  65, $00
    vis_end

visibility_column_74:
    vis_direct_y $2D,  22, $10
    vis_span_y   $2C,  19, VIS_COND_ALWAYS, $12
    vis_span_x   $30,  27, VIS_COND_ALWAYS, $10
    vis_span_x   $34,  19, VIS_COND_ALWAYS, $16
    vis_span     $38,  27, VIS_COND_ALWAYS
    vis_direct_y $48,  10, $25
    vis_span_y   $4E,   2, VIS_COND_ALWAYS, $2B
    vis_direct_x $55,   0, $2D
    vis_direct_y $59,   2, $36
    vis_direct_x $66,   0, $3E
    vis_span     $82,  60, $00
    vis_direct_x $85,  26, $45
    vis_direct_x $8A,   0, $4B
    vis_direct_y $8D,  43, $52
    vis_direct_x $8F,   0, $50
    vis_span     $97,  66, $00
    vis_end

visibility_column_75:
    vis_direct_y $2D,   3, $10
    vis_span_y   $2D,  28, VIS_COND_ALWAYS, $12
    vis_span_x   $2F,   6, VIS_COND_ALWAYS, $10
    vis_span_x   $35,  28, VIS_COND_ALWAYS, $16
    vis_span     $37,   6, VIS_COND_ALWAYS
    vis_direct_y $48,   3, $25
    vis_span_y   $4E,   3, VIS_COND_ALWAYS, $2B
    vis_direct_x $55,   1, $2D
    vis_direct_y $59,   3, $36
    vis_direct_x $67,  43, $3E
    vis_span_y   $7D,  64, VIS_COND_ALWAYS, $49
    vis_span     $82,  61, $00
    vis_direct_x $8A,   1, $4B
    vis_direct_y $8C,   3, $52
    vis_direct_x $8F,   1, $50
    vis_span     $97,  11, $00
    vis_end

visibility_column_76:
    vis_direct_y $2C,   1, $10
    vis_span_x   $2F,  27, VIS_COND_ALWAYS, $10
    vis_span     $37,  27, VIS_COND_ALWAYS
    vis_direct_y $49,   2, $25
    vis_span_x   $4C,   0, VIS_COND_ALWAYS, $25
    vis_span_y   $4F,   2, VIS_COND_ALWAYS, $2B
    vis_direct_x $54,   0, $2D
    vis_direct_x $59,   0, $32
    vis_direct_x $6F,  60, $45
    vis_span     $7C,  26, VIS_COND_ALWAYS
    vis_span     $81,  26, $00
    vis_direct_x $8C,  26, $4B
    vis_direct_y $8D,   2, $52
    vis_direct_x $91,  26, $50
    vis_direct_x $95,   4, $56
    vis_end

visibility_column_77:
    vis_direct_y $2B,   0, $10
    vis_span_x   $2E,   6, VIS_COND_ALWAYS, $10
    vis_span     $36,   6, VIS_COND_ALWAYS
    vis_direct_y $49,   3, $25
    vis_span_x   $4C,   1, VIS_COND_ALWAYS, $25
    vis_span_y   $4F,   3, VIS_COND_ALWAYS, $2B
    vis_direct_x $54,   1, $2D
    vis_direct_x $59,   1, $32
    vis_direct_x $6F,  61, $45
    vis_span     $7C,  26, VIS_COND_ALWAYS
    vis_direct_y $8D,   3, $52
    vis_direct_x $94,   4, $56
    vis_end

visibility_column_78:
    vis_direct_y $2B,   1, $10
    vis_span_x   $2E,  27, VIS_COND_ALWAYS, $10
    vis_span     $36,  27, VIS_COND_ALWAYS
    vis_span_x   $4B,   0, VIS_COND_ALWAYS, $25
    vis_span_y   $50,   2, VIS_COND_ALWAYS, $2B
    vis_direct_x $53,   0, $2D
    vis_direct_x $58,   0, $32
    vis_direct_x $6B,   0, $45
    vis_span     $7C,  26, VIS_COND_ALWAYS
    vis_direct_y $8E,   2, $52
    vis_direct_x $93,   0, $56
    vis_end

visibility_column_79:
    vis_direct_y $2A,   0, $10
    vis_span     $2D,   6, VIS_COND_ALWAYS
    vis_span     $35,   6, VIS_COND_ALWAYS
    vis_span_x   $4B,   1, VIS_COND_ALWAYS, $25
    vis_span_y   $50,   3, VIS_COND_ALWAYS, $2B
    vis_direct_x $54,  43, $2D
    vis_direct_x $58,   1, $32
    vis_direct_y $5D,  26, $35
    vis_direct_x $6C,  43, $45
    vis_span     $7C,  26, VIS_COND_ALWAYS
    vis_direct_y $91,  35, $52
    vis_direct_x $93,   1, $56
    vis_end

visibility_column_80:
    vis_direct_x $2A,   3, $10
    vis_span     $2D,  19, VIS_COND_ALWAYS
    vis_span     $35,  19, VIS_COND_ALWAYS
    vis_span_y   $4B,   2, VIS_COND_ALWAYS, $25
    vis_span_y   $51,   2, VIS_COND_ALWAYS, $2B
    vis_direct_x $57,   0, $32
    vis_direct_y $5B,   2, $35
    vis_direct_x $94,  16, $56
    vis_end

visibility_column_81:
    vis_direct_x $2B,   2, $10
    vis_span_y   $2E,  28, VIS_COND_ALWAYS, $10
    vis_span     $36,  28, VIS_COND_ALWAYS
    vis_span_y   $4B,   3, VIS_COND_ALWAYS, $25
    vis_span_y   $51,   3, VIS_COND_ALWAYS, $2B
    vis_direct_x $57,   1, $32
    vis_direct_y $5B,   3, $35
    vis_direct_x $91,  11, $56
    vis_end

visibility_column_82:
    vis_direct_x $2B,   3, $10
    vis_span_y   $2E,  19, VIS_COND_ALWAYS, $10
    vis_span     $36,  19, VIS_COND_ALWAYS
    vis_direct_x $49,   0, $25
    vis_span_y   $4C,   2, VIS_COND_ALWAYS, $25
    vis_span_x   $4F,   0, VIS_COND_ALWAYS, $2B
    vis_span_y   $52,   2, VIS_COND_ALWAYS, $2B
    vis_direct_x $56,   0, $32
    vis_direct_y $5C,   2, $35
    vis_direct_x $8F,   4, $56
    vis_end

visibility_column_83:
    vis_direct_x $2C,   2, $10
    vis_span_y   $2F,  28, VIS_COND_ALWAYS, $10
    vis_span     $37,  28, VIS_COND_ALWAYS
    vis_direct_x $49,   1, $25
    vis_span_y   $4C,   3, VIS_COND_ALWAYS, $25
    vis_span_x   $4F,   1, VIS_COND_ALWAYS, $2B
    vis_span_y   $52,   3, VIS_COND_ALWAYS, $2B
    vis_direct_x $56,   1, $32
    vis_direct_y $5C,   3, $35
    vis_direct_x $8E,   4, $57
    vis_span_y   $97,  61, VIS_COND_ALWAYS, $56
    vis_end

visibility_column_84:
    vis_direct_x $2D,   0, $10
    vis_span_x   $2D,  27, VIS_COND_ALWAYS, $12
    vis_span_y   $2F,  19, VIS_COND_ALWAYS, $10
    vis_span_y   $35,  27, VIS_COND_ALWAYS, $16
    vis_span     $37,  19, VIS_COND_ALWAYS
    vis_direct_x $48,   0, $25
    vis_span_x   $4E,   0, VIS_COND_ALWAYS, $2B
    vis_span_y   $53,   2, VIS_COND_ALWAYS, $2B
    vis_direct_x $55,   0, $32
    vis_direct_y $5D,   2, $35
    vis_direct_x $90,  36, $57
    vis_span_y   $96,  12, VIS_COND_ALWAYS, $56
    vis_span     $9D,  60, VIS_COND_ALWAYS
    vis_end

visibility_column_85:
    vis_direct_x $2D,  23, $10
    vis_span_x   $2C,   6, VIS_COND_ALWAYS, $12
    vis_span_y   $30,  28, VIS_COND_ALWAYS, $10
    vis_span_y   $34,   6, VIS_COND_ALWAYS, $16
    vis_span     $38,  28, VIS_COND_ALWAYS
    vis_direct_x $48,  11, $25
    vis_span_x   $4E,   1, VIS_COND_ALWAYS, $2B
    vis_direct_x $55,   1, $32
    vis_direct_y $5D,   3, $35
    vis_direct_x $91,   1, $57
    vis_direct_y $95,   5, $55
    vis_span     $9D,  35, VIS_COND_ALWAYS
    vis_end

visibility_column_86:
    vis_direct_x $2C,  11, $10
    vis_span_y   $2D,   3, VIS_COND_ALWAYS, $0E
    vis_span_y   $30,  19, VIS_COND_ALWAYS, $10
    vis_span_y   $34,  19, VIS_COND_ALWAYS, $15
    vis_span     $38,  19, VIS_COND_ALWAYS
    vis_direct_x $48,  16, $25
    vis_span_x   $4D,   0, VIS_COND_ALWAYS, $2B
    vis_direct_x $54,   0, $32
    vis_direct_y $5E,   2, $35
    vis_direct_y $62,  43, $38
    vis_direct_x $90,   0, $57
    vis_direct_y $97,  10, $55
    vis_span     $9D,  36, VIS_COND_ALWAYS
    vis_end

visibility_column_87:
    vis_direct_x $2C,  16, $10
    vis_span_y   $2E,   2, VIS_COND_ALWAYS, $0E
    vis_span_y   $31,  28, VIS_COND_ALWAYS, $10
    vis_span_y   $35,  28, VIS_COND_ALWAYS, $15
    vis_span_y   $39,  28, VIS_COND_ALWAYS, $18
    vis_direct_x $45,  11, $25
    vis_span_x   $4D,   1, VIS_COND_ALWAYS, $2B
    vis_direct_x $4F,  26, $2B
    vis_direct_y $52,  26, $26
    vis_direct_x $54,   1, $32
    vis_direct_y $5E,   3, $35
    vis_direct_y $61,   3, $38
    vis_direct_y $6F,  26, $43
    vis_direct_x $90,   1, $57
    vis_direct_y $9A,   9, $55
    vis_end

visibility_column_88:
    vis_direct_x $29,  23, $10
    vis_span     $2E,   3, $00
    vis_span_y   $31,  19, VIS_COND_ALWAYS, $10
    vis_span_y   $35,  19, VIS_COND_ALWAYS, $15
    vis_span_y   $39,  19, VIS_COND_ALWAYS, $18
    vis_span_y   $3E,  26, VIS_COND_ALWAYS, $1A
    vis_direct_x $45,  16, $25
    vis_direct_y $50,   2, $26
    vis_direct_x $53,   0, $32
    vis_direct_y $61,  92, $35
    vis_direct_y $62,   2, $38
    vis_direct_y $6D,   2, $43
    vis_direct_x $92,  26, $57
    vis_span     $99,   2, $00
    vis_end

visibility_column_89:
    vis_direct_x $27,   1, $0F
    vis_direct_x $28,   1, $10
    vis_span     $2F,   2, $00
    vis_span_y   $32,  28, VIS_COND_ALWAYS, $10
    vis_span_y   $35,   6, VIS_COND_ALWAYS, $14
    vis_span_y   $3A,  28, VIS_COND_ALWAYS, $18
    vis_span_y   $3C,  28, VIS_COND_ALWAYS, $1A
    vis_direct_y $50,   3, $26
    vis_direct_x $54,  43, $32
    vis_direct_y $61,  93, $35
    vis_direct_y $62,   3, $38
    vis_direct_y $6D,   3, $43
    vis_span     $9C,  35, $00
    vis_end

visibility_column_90:
    vis_direct_x $26,   0, $10
    vis_span     $2F,   3, $00
    vis_span_y   $32,  19, VIS_COND_ALWAYS, $10
    vis_span_y   $35,  27, VIS_COND_ALWAYS, $14
    vis_span_y   $3A,  19, VIS_COND_ALWAYS, $18
    vis_span_y   $3C,  19, VIS_COND_ALWAYS, $1A
    vis_direct_y $51,   2, $26
    vis_direct_y $63,   2, $38
    vis_direct_y $74,  49, $43
    vis_span     $7D,   2, $00
    vis_end

visibility_column_91:
    vis_direct_x $26,   1, $10
    vis_span     $30,   2, $00
    vis_span_y   $34,   6, VIS_COND_ALWAYS, $14
    vis_span_x   $3E,   6, VIS_COND_ALWAYS, $27
    vis_direct_y $51,   3, $26
    vis_direct_y $63,   3, $38
    vis_direct_y $74,  50, $43
    vis_span     $7D,   3, $00
    vis_end

visibility_column_92:
    vis_direct_x $25,   0, $10
    vis_span     $30,   3, $00
    vis_span_y   $34,  27, VIS_COND_ALWAYS, $14
    vis_span_x   $3E,  27, VIS_COND_ALWAYS, $27
    vis_direct_y $52,   2, $26
    vis_direct_y $64,   2, $38
    vis_span     $7E,   2, $00
    vis_end

visibility_column_93:
    vis_direct_y $25,   3, $02
    vis_span     $31,   2, $00
    vis_span_y   $33,   6, VIS_COND_ALWAYS, $14
    vis_span_x   $3B,   6, VIS_COND_ALWAYS, $25
    vis_span_x   $3D,   6, VIS_COND_ALWAYS, $27
    vis_direct_y $55,  35, $26
    vis_direct_y $64,   3, $38
    vis_span     $7E,   3, $00
    vis_end

visibility_column_94:
    vis_direct_y $26,   2, $02
    vis_span     $31,   3, $00
    vis_span_y   $33,  27, VIS_COND_ALWAYS, $14
    vis_span_x   $3B,  27, VIS_COND_ALWAYS, $25
    vis_span_x   $3D,  27, VIS_COND_ALWAYS, $27
    vis_direct_y $59,  49, $26
    vis_direct_y $65,   2, $38
    vis_span     $7F,   2, $00
    vis_end

visibility_column_95:
    vis_direct_y $26,   3, $02
    vis_span     $32,   2, $00
    vis_span     $35,  26, VIS_COND_ALWAYS
    vis_span     $3D,  26, VIS_COND_ALWAYS
    vis_direct_y $65,   3, $38
    vis_span     $7F,   3, $00
    vis_end

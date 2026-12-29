; Bank 1: Beginner mask columns.

visibility_column_32:
    vis_span     $2C,   1, $00
    vis_span     $55,   0, $00
    vis_direct_x $6F,   1, $32
    vis_direct_x $7C,   0, $3A
    vis_direct_x $83,   0, $41
    vis_direct_x $93,   0, $51
    vis_direct_x $B6,   0, $6A
    vis_end

visibility_column_33:
    vis_span     $2B,   0, $00
    vis_span     $55,   1, $00
    vis_span     $59,   6, VIS_COND_SURFACE
    vis_direct_x $65,   1, $2E
    vis_direct_x $6E,   0, $32
    vis_direct_x $7C,   1, $3A
    vis_direct_x $83,   1, $41
    vis_direct_x $93,   1, $51
    vis_direct_x $B6,   1, $6A
    vis_end

visibility_column_34:
    vis_span     $2B,   1, $00
    vis_span     $54,   0, $00
    vis_span     $59,   7, VIS_COND_SURFACE
    vis_direct_x $64,   0, $2E
    vis_direct_x $6E,   1, $32
    vis_direct_x $7B,   0, $3A
    vis_direct_x $82,   0, $41
    vis_direct_y $86,  43, $51
    vis_direct_x $92,   0, $51
    vis_direct_y $96,  43, $61
    vis_direct_x $B5,   0, $6A
    vis_end

visibility_column_35:
    vis_span     $2A,   0, $00
    vis_span     $2F,   6, VIS_COND_SURFACE
    vis_direct_x $54,  23, $1E
    vis_span     $59,   8, VIS_COND_SURFACE
    vis_direct_x $64,   1, $2E
    vis_direct_x $6D,   0, $32
    vis_direct_x $7B,   1, $3A
    vis_direct_x $82,   1, $41
    vis_direct_y $85,   3, $51
    vis_direct_x $92,   1, $51
    vis_direct_y $95,   3, $61
    vis_direct_x $B5,   1, $6A
    vis_end

visibility_column_36:
    vis_span     $2A,   1, $00
    vis_span     $2F,  27, VIS_COND_SURFACE
    vis_direct_x $53,  23, $1E
    vis_span_x   $59,  17, VIS_COND_ALWAYS, $28
    vis_direct_x $63,   0, $2E
    vis_direct_x $6D,   1, $32
    vis_direct_x $7A,   0, $3A
    vis_direct_y $7E,  43, $48
    vis_direct_x $81,   0, $41
    vis_direct_y $86,   2, $51
    vis_direct_x $91,   0, $51
    vis_direct_y $96,   2, $61
    vis_direct_x $B4,   0, $6A
    vis_end

visibility_column_37:
    vis_span     $29,   0, $00
    vis_span     $2E,   6, VIS_COND_SURFACE
    vis_direct_x $52,  23, $1E
    vis_span_x   $59,  18, VIS_COND_ALWAYS, $28
    vis_direct_x $63,   1, $2E
    vis_direct_x $6F,  26, $32
    vis_direct_x $7A,   1, $3A
    vis_direct_y $7D,   3, $48
    vis_direct_x $81,   1, $41
    vis_direct_y $86,   3, $51
    vis_direct_x $91,   1, $51
    vis_direct_y $96,   3, $61
    vis_direct_x $B4,   1, $6A
    vis_end

visibility_column_38:
    vis_span     $29,   1, $00
    vis_span     $2E,  27, VIS_COND_SURFACE
    vis_span     $3A,  27, VIS_COND_SURFACE
    vis_direct_x $51,  23, $1E
    vis_span_x   $59,  19, VIS_COND_ALWAYS, $28
    vis_direct_x $62,   0, $2E
    vis_direct_x $79,   0, $3A
    vis_direct_y $7E,   2, $48
    vis_direct_x $83,  26, $41
    vis_direct_y $87,   2, $51
    vis_direct_x $90,   0, $51
    vis_direct_y $97,   2, $61
    vis_direct_x $B3,   0, $6A
    vis_direct_y $B8,  43, $77
    vis_end

visibility_column_39:
    vis_span     $28,   0, $00
    vis_span     $2D,   6, VIS_COND_SURFACE
    vis_span     $39,   6, VIS_COND_SURFACE
    vis_direct_x $50,  23, $1E
    vis_direct_x $62,   1, $2E
    vis_direct_y $7E,   3, $48
    vis_direct_y $87,   3, $51
    vis_direct_x $90,   1, $51
    vis_direct_y $97,   3, $61
    vis_direct_x $B3,   1, $6A
    vis_direct_y $B7,   3, $77
    vis_end

visibility_column_40:
    vis_span     $28,   1, $00
    vis_span     $2D,  27, VIS_COND_SURFACE
    vis_span     $39,  27, VIS_COND_SURFACE
    vis_direct_x $4F,  23, $1E
    vis_direct_x $61,   0, $2E
    vis_span_x   $65,  79, VIS_COND_ALWAYS | $01, $35
    vis_direct_y $7F,   2, $48
    vis_direct_y $88,   2, $51
    vis_direct_x $8F,   0, $51
    vis_direct_y $98,   2, $61
    vis_direct_x $B2,   0, $6A
    vis_direct_y $B8,   2, $77
    vis_end

visibility_column_41:
    vis_span     $27,   0, $00
    vis_span     $2E,  29, VIS_COND_SURFACE
    vis_span     $38,   6, VIS_COND_SURFACE
    vis_direct_x $4E,  23, $1E
    vis_direct_x $61,   1, $2E
    vis_span_x   $66,   6, VIS_COND_ALWAYS | $01, $35
    vis_direct_y $7F,   3, $48
    vis_direct_x $87,  25, $47
    vis_direct_y $88,   3, $51
    vis_direct_x $8F,   1, $51
    vis_direct_y $98,   3, $61
    vis_direct_x $B2,   1, $6A
    vis_direct_y $B8,   3, $77
    vis_end

visibility_column_42:
    vis_span     $27,   1, $00
    vis_span     $2E,  30, VIS_COND_SURFACE
    vis_span     $38,  27, VIS_COND_SURFACE
    vis_direct_x $4D,  23, $1E
    vis_direct_x $63,  26, $2E
    vis_span_x   $66,  27, VIS_COND_ALWAYS | $01, $35
    vis_direct_y $67,  43, $39
    vis_direct_y $82,  36, $48
    vis_direct_x $86,  25, $47
    vis_direct_y $89,   2, $51
    vis_direct_x $8E,   0, $51
    vis_direct_x $97,  60, $57
    vis_direct_x $98,  60, $58
    vis_direct_y $99,   2, $61
    vis_direct_x $B1,   0, $6A
    vis_direct_x $B8,   0, $71
    vis_end

visibility_column_43:
    vis_span     $26,   0, $00
    vis_span     $2F,  29, VIS_COND_SURFACE
    vis_span     $37,   6, VIS_COND_SURFACE
    vis_direct_x $4C,  23, $1E
    vis_span_x   $65,   6, VIS_COND_ALWAYS | $01, $35
    vis_span_y   $66,  78, $01, $39
    vis_direct_y $66,   3, $39
    vis_direct_y $83,  35, $48
    vis_direct_x $83,  55, $47
    vis_direct_y $89,   3, $51
    vis_direct_x $8E,   1, $51
    vis_direct_x $94,   1, $57
    vis_direct_x $96,  43, $58
    vis_direct_y $99,   3, $61
    vis_direct_x $B1,   1, $6A
    vis_direct_x $B8,   1, $71
    vis_end

visibility_column_44:
    vis_span     $26,   1, $00
    vis_span     $2F,  30, VIS_COND_SURFACE
    vis_span     $38,  30, VIS_COND_SURFACE
    vis_direct_x $4B,  23, $1E
    vis_span_x   $65,  27, VIS_COND_ALWAYS | $01, $35
    vis_span_y   $66,   1, $01, $39
    vis_direct_y $67,   2, $39
    vis_direct_x $83,  55, $47
    vis_direct_y $8A,   2, $51
    vis_direct_x $8D,   0, $51
    vis_direct_x $93,   0, $57
    vis_direct_y $9A,   2, $61
    vis_direct_x $B0,   0, $6A
    vis_direct_x $B7,   0, $71
    vis_end

visibility_column_45:
    vis_span     $26,   2, $00
    vis_span_y   $2A,   6, VIS_COND_ALWAYS, $10
    vis_span     $39,  29, VIS_COND_SURFACE
    vis_direct_x $4A,   1, $1E
    vis_span_x   $56,   6, VIS_COND_ALWAYS, $28
    vis_span_y   $66,   5, $01, $39
    vis_direct_y $67,   3, $39
    vis_direct_x $83,   1, $47
    vis_direct_y $8A,   3, $51
    vis_direct_x $8E,  43, $51
    vis_direct_x $93,   1, $57
    vis_direct_y $9A,   3, $61
    vis_span     $9A,  27, VIS_COND_ALWAYS
    vis_direct_x $B0,   1, $6A
    vis_direct_x $B8,  43, $71
    vis_end

visibility_column_46:
    vis_span     $26,   3, $00
    vis_span_y   $2A,  27, VIS_COND_ALWAYS, $10
    vis_span     $39,  30, VIS_COND_SURFACE
    vis_direct_x $49,   0, $1E
    vis_span_x   $56,   7, VIS_COND_ALWAYS, $28
    vis_span_y   $67,   5, $01, $39
    vis_direct_y $68,   2, $39
    vis_direct_x $82,   4, $47
    vis_direct_y $87,  26, $4B
    vis_direct_y $8B,   2, $51
    vis_direct_x $92,   0, $57
    vis_direct_y $96,  43, $5B
    vis_span     $9A,  56, VIS_COND_ALWAYS
    vis_direct_x $AF,   0, $6A
    vis_span     $BC,   2, $00
    vis_end

visibility_column_47:
    vis_span     $27,   2, $00
    vis_span     $29,   6, VIS_COND_SURFACE
    vis_span     $3A,  29, VIS_COND_SURFACE
    vis_direct_x $4A,  43, $1E
    vis_span_x   $56,   8, VIS_COND_ALWAYS, $29
    vis_span_y   $68,   5, $01, $39
    vis_direct_y $68,   3, $39
    vis_direct_x $84,  26, $47
    vis_direct_y $85,   2, $4B
    vis_direct_y $8B,   3, $51
    vis_direct_x $92,   1, $57
    vis_direct_y $95,   3, $5B
    vis_span     $9A,  57, VIS_COND_ALWAYS
    vis_direct_x $AF,   1, $6A
    vis_span     $BC,   3, $00
    vis_end

visibility_column_48:
    vis_span     $27,   3, $00
    vis_span     $29,  27, VIS_COND_SURFACE
    vis_span_y   $35,  27, VIS_COND_SURFACE, $15
    vis_span_y   $56,  17, VIS_COND_ALWAYS, $29
    vis_direct_x $68,   0, $39
    vis_direct_x $81,   4, $48
    vis_direct_y $85,   3, $4B
    vis_direct_y $8E,  36, $51
    vis_direct_x $91,   0, $57
    vis_direct_y $96,   2, $5B
    vis_span     $9D,  58, VIS_COND_ALWAYS
    vis_direct_x $AE,   0, $6A
    vis_span     $BD,   2, $00
    vis_end

visibility_column_49:
    vis_span     $27,   0, $00
    vis_span_y   $28,   6, VIS_COND_ALWAYS, $15
    vis_span     $34,   6, VIS_COND_SURFACE
    vis_span_y   $56,  18, VIS_COND_ALWAYS, $28
    vis_direct_x $68,   1, $39
    vis_direct_y $81,   2, $47
    vis_direct_y $86,   2, $4B
    vis_direct_y $8F,  35, $51
    vis_direct_y $90,  35, $52
    vis_direct_x $91,   1, $57
    vis_direct_y $96,   3, $5B
    vis_span     $9D,  59, VIS_COND_ALWAYS
    vis_direct_x $AE,   1, $6A
    vis_span     $BD,   3, $00
    vis_end

visibility_column_50:
    vis_span     $27,   1, $00
    vis_span     $28,  27, VIS_COND_SURFACE
    vis_span     $34,  27, VIS_COND_SURFACE
    vis_direct_y $4B,  43, $1E
    vis_span_y   $56,  19, VIS_COND_ALWAYS, $28
    vis_direct_x $67,   0, $3A
    vis_direct_y $81,   3, $46
    vis_direct_y $87,   2, $4B
    vis_direct_x $90,   0, $57
    vis_direct_y $97,   2, $5B
    vis_span     $9F,   5, $00
    vis_direct_x $AD,   0, $6A
    vis_span     $BE,   2, $00
    vis_end

visibility_column_51:
    vis_span     $26,   0, $00
    vis_span     $29,  29, VIS_COND_SURFACE
    vis_span     $33,   6, VIS_COND_SURFACE
    vis_direct_y $4B,  22, $1E
    vis_direct_y $67,   3, $37
    vis_direct_x $82,  25, $47
    vis_direct_y $82,   2, $46
    vis_direct_y $87,   3, $4B
    vis_direct_x $90,   1, $57
    vis_direct_y $97,   3, $5B
    vis_span     $97,  27, VIS_COND_ALWAYS
    vis_span     $A0,   5, $00
    vis_direct_x $AE,  24, $6A
    vis_span     $BE,   3, $00
    vis_end

visibility_column_52:
    vis_span     $26,   1, $00
    vis_span     $29,  30, VIS_COND_SURFACE
    vis_span     $33,  27, VIS_COND_SURFACE
    vis_direct_y $4C,  22, $1E
    vis_direct_x $67,   0, $3A
    vis_direct_x $7F,  55, $47
    vis_direct_x $82,  55, $4A
    vis_direct_y $88,   2, $4B
    vis_direct_x $8F,   0, $57
    vis_direct_y $97,   0, $5B
    vis_span     $97,  56, VIS_COND_ALWAYS
    vis_direct_x $AD,  24, $6A
    vis_span     $BF,   2, $00
    vis_end

visibility_column_53:
    vis_span     $25,   0, $00
    vis_span     $2A,  29, VIS_COND_SURFACE
    vis_span     $32,   6, VIS_COND_SURFACE
    vis_direct_y $4D,  22, $1E
    vis_direct_x $67,   1, $3A
    vis_direct_x $7F,   1, $47
    vis_direct_x $82,   1, $4A
    vis_direct_y $88,   3, $4B
    vis_direct_x $8F,   1, $57
    vis_direct_y $97,   1, $5B
    vis_span     $97,  57, VIS_COND_ALWAYS
    vis_direct_x $AB,  11, $6A
    vis_span     $BF,   3, $00
    vis_end

visibility_column_54:
    vis_span     $25,   1, $00
    vis_span     $2A,  30, VIS_COND_SURFACE
    vis_span     $33,  30, VIS_COND_SURFACE
    vis_direct_y $4E,  22, $1E
    vis_direct_x $66,   0, $3A
    vis_direct_x $7E,   0, $47
    vis_direct_x $84,  26, $4A
    vis_direct_y $89,   2, $4B
    vis_direct_x $8E,   0, $57
    vis_span     $9A,  58, VIS_COND_ALWAYS
    vis_direct_x $A9,   0, $6A
    vis_span     $C0,   2, $00
    vis_end

visibility_column_55:
    vis_span     $24,   0, $00
    vis_span     $34,  29, VIS_COND_SURFACE
    vis_direct_y $4F,  22, $1E
    vis_direct_x $66,   1, $3A
    vis_direct_x $7E, 100, $47
    vis_direct_y $89,   3, $4B
    vis_direct_x $8E,   1, $57
    vis_span     $9A,  59, VIS_COND_ALWAYS
    vis_span_y   $A4,  26, VIS_COND_ALWAYS, $60
    vis_direct_x $A9,   1, $6A
    vis_span     $C0,   3, $00
    vis_end

visibility_column_56:
    vis_span     $24,   1, $00
    vis_span     $34,  30, VIS_COND_SURFACE
    vis_direct_y $50,  22, $1E
    vis_direct_x $65,   0, $3A
    vis_span_x   $6E,   6, VIS_COND_ALWAYS, $44
    vis_span_x   $6F,   6, VIS_COND_ALWAYS, $45
    vis_span     $7B,  51, VIS_COND_SURFACE
    vis_direct_x $7B,  74, $47
    vis_direct_y $8A,   2, $4B
    vis_direct_x $8D,   0, $57
    vis_span_y   $A4,  26, VIS_COND_ALWAYS, $60
    vis_direct_x $A8,   0, $6A
    vis_end

visibility_column_57:
    vis_span     $24,   5, $00
    vis_span     $35,  29, VIS_COND_SURFACE
    vis_direct_y $51,  22, $1E
    vis_span_y   $59,   6, VIS_COND_ALWAYS, $28
    vis_direct_x $65,   1, $3A
    vis_span_x   $6E,  27, VIS_COND_ALWAYS, $44
    vis_span     $7C,  52, VIS_COND_SURFACE
    vis_direct_y $83,  26, $41
    vis_direct_y $8A,   3, $4B
    vis_direct_x $8E,  43, $57
    vis_span_y   $A4,  26, VIS_COND_ALWAYS, $60
    vis_direct_x $A8,   1, $6A
    vis_end

visibility_column_58:
    vis_span     $25,   5, $00
    vis_span_y   $30,  27, VIS_COND_SURFACE, $0B
    vis_direct_y $52,  22, $1E
    vis_span_y   $59,   7, VIS_COND_ALWAYS, $28
    vis_direct_x $64,   0, $3A
    vis_span_x   $71,  26, VIS_COND_ALWAYS, $44
    vis_span_y   $72,  29, VIS_COND_ALWAYS, $3D
    vis_span     $7D,  53, VIS_COND_SURFACE
    vis_direct_y $83,  36, $41
    vis_direct_y $8B,   2, $4B
    vis_span_y   $A4,  62, VIS_COND_ALWAYS, $60
    vis_end

visibility_column_59:
    vis_span     $26,   5, $00
    vis_span_y   $2F,   6, VIS_COND_SURFACE, $0B
    vis_direct_y $53,  22, $1E
    vis_span_y   $59,   8, VIS_COND_ALWAYS, $28
    vis_direct_x $64,   1, $3A
    vis_span_y   $72,  30, VIS_COND_ALWAYS, $3D
    vis_span     $7D,  26, VIS_COND_SURFACE
    vis_direct_y $84,  35, $41
    vis_direct_y $8B,   3, $4B
    vis_span_y   $A4,  63, VIS_COND_ALWAYS, $60
    vis_end

visibility_column_60:
    vis_direct_x $27,   5, $13
    vis_span     $2F,  27, VIS_COND_SURFACE
    vis_direct_y $30,  26, $06
    vis_direct_y $54,  22, $1E
    vis_span     $59,  17, VIS_COND_SURFACE
    vis_direct_x $63,   0, $3A
    vis_span_y   $73,  29, VIS_COND_ALWAYS, $3D
    vis_span     $7D,  26, VIS_COND_SURFACE
    vis_direct_y $8C,   2, $4B
    vis_direct_y $8E,  43, $4C
    vis_span     $A3,  62, VIS_COND_ALWAYS | VIS_COND_SURFACE
    vis_direct_x $A7,  26, $6A
    vis_end

visibility_column_61:
    vis_direct_x $28,   5, $13
    vis_span     $2E,   5, $00
    vis_span     $2E,   6, VIS_COND_SURFACE
    vis_direct_y $54,   3, $1E
    vis_span     $59,  18, VIS_COND_SURFACE
    vis_direct_x $63,   1, $3A
    vis_span_y   $73,  30, VIS_COND_ALWAYS, $3D
    vis_span     $7D,  26, VIS_COND_SURFACE
    vis_direct_y $92,  50, $4B
    vis_direct_y $93,  50, $4C
    vis_direct_x $A6,   1, $6A
    vis_end

visibility_column_62:
    vis_direct_x $29,   5, $13
    vis_span     $2E,  54, $00
    vis_span     $2F,   1, VIS_COND_SURFACE
    vis_direct_y $55,   2, $1E
    vis_span     $59,  19, VIS_COND_SURFACE
    vis_direct_x $62,   0, $3A
    vis_span_x   $72,   6, VIS_COND_ALWAYS, $4B
    vis_span     $7D,  26, VIS_COND_SURFACE
    vis_direct_x $A5,   0, $6A
    vis_end

visibility_column_63:
    vis_direct_x $2A,   5, $13
    vis_span     $2E,   0, VIS_COND_ALWAYS
    vis_direct_y $55,   3, $1E
    vis_direct_x $62,   1, $3A
    vis_span_x   $72,  27, VIS_COND_ALWAYS, $4B
    vis_span     $7D,  26, VIS_COND_SURFACE
    vis_direct_x $A5,   1, $6A
    vis_end

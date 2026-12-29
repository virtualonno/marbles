; Bank 2: Drawing pointers, metasprite records and special component tables.
; Each draw ID holds (anchor_x, anchor_y) and (tile, dy_up, dx, attr) tuples
; ended by tile $00 (with $80 escape); crush builds IDs $67/$68 in page one.

.macro metasprite_anchor ax, ay
    .byte ax, ay
.endmacro

.macro metasprite_tile tile, dy, dx, attr
    .byte tile, dy, dx, attr
.endmacro

.macro metasprite_end
    .byte $00
.endmacro

drawing_sources:  .word drawing_00, drawing_01, drawing_02, 0
    .word drawing_04, drawing_05, drawing_06, drawing_07
    .word drawing_08, drawing_09, drawing_10, drawing_11
    .word drawing_12, drawing_13, drawing_14, drawing_15
    .word drawing_16, drawing_17, drawing_18, drawing_19
    .word drawing_20, drawing_21, drawing_22, drawing_23
    .word drawing_24, drawing_25, drawing_26, drawing_27
    .word drawing_28, drawing_29, drawing_30, drawing_31
    .word drawing_32, drawing_33, drawing_34, drawing_35
    .word drawing_36, drawing_37, drawing_38, drawing_39
    .word drawing_40, drawing_41, drawing_42, drawing_43
    .word drawing_19, drawing_45, drawing_46, drawing_47
    .word drawing_48, drawing_49, drawing_50, drawing_51
    .word drawing_52, drawing_53, drawing_54, drawing_55
    .word drawing_56, drawing_57, drawing_58, drawing_59
    .word drawing_60, drawing_60, drawing_60, drawing_60
    .word drawing_60, drawing_60, drawing_66, drawing_67
    .word drawing_68, drawing_69, drawing_70, drawing_71
    .word drawing_72, drawing_73, drawing_74, drawing_75
    .word drawing_76, drawing_77, drawing_78, drawing_79
    .word drawing_80, drawing_81, drawing_82, drawing_83
    .word drawing_84, drawing_85, drawing_86, drawing_87
    .word drawing_88, drawing_89, drawing_90, drawing_91
    .word drawing_92, drawing_93, drawing_94, drawing_00
    .word drawing_96, drawing_97, drawing_98, drawing_99
    .word drawing_100, drawing_101, drawing_102, ram_crush_p1
    .word ram_crush_p2, drawing_105, drawing_106, drawing_107
    .word drawing_108
    .assert (* - drawing_sources) / 2 = DRAW_POINTER_COUNT, error, "drawing pointer count"

drawing_108:
    metasprite_anchor $08, $0C
    metasprite_tile $84, $00, $00, $00
    metasprite_tile $85, $00, $08, $00
    metasprite_tile $86, $00, $10, $00
    metasprite_end

drawing_107:
    metasprite_anchor $08, $0C
    metasprite_tile $84, $08, $08, $00
    metasprite_tile $85, $00, $00, $00
    metasprite_tile $86, $00, $08, $00
    metasprite_tile $87, $00, $10, $00
    metasprite_end

drawing_106:
    metasprite_anchor $08, $0C
    metasprite_tile $84, $08, $00, $00
    metasprite_tile $85, $08, $08, $00
    metasprite_tile $86, $08, $10, $00
    metasprite_tile $87, $00, $00, $00
    metasprite_tile $88, $00, $08, $00
    metasprite_tile $89, $00, $10, $00
    metasprite_end

drawing_105:
    metasprite_anchor $08, $08
    metasprite_tile $84, $08, $00, $00
    metasprite_tile $85, $08, $08, $00
    metasprite_tile $86, $00, $00, $00
    metasprite_tile $87, $00, $08, $00
    metasprite_end

drawing_102:
    metasprite_anchor $FC, $15
    metasprite_tile $02, $14, $00, $00
    metasprite_tile $03, $14, $08, $00
    metasprite_tile $04, $14, $10, $00
    metasprite_tile $0A, $0C, $00, $00
    metasprite_tile $0D, $0C, $08, $00
    metasprite_tile $40, $0C, $10, $00
    metasprite_tile $3E, $04, $00, $00
    metasprite_tile $3F, $04, $08, $00
    metasprite_end

drawing_101:
    metasprite_anchor $FC, $15
    metasprite_tile $02, $10, $00, $00
    metasprite_tile $03, $10, $08, $00
    metasprite_tile $04, $10, $10, $00
    metasprite_tile $0A, $08, $00, $00
    metasprite_tile $3C, $08, $08, $00
    metasprite_tile $3D, $08, $10, $00
    metasprite_tile $3B, $00, $00, $00
    metasprite_end

drawing_100:
    metasprite_anchor $FC, $15
    metasprite_tile $02, $0C, $00, $00
    metasprite_tile $03, $0C, $08, $00
    metasprite_tile $3A, $0C, $10, $00
    metasprite_tile $38, $04, $00, $00
    metasprite_tile $39, $04, $08, $00
    metasprite_end

drawing_99:
    metasprite_anchor $FC, $15
    metasprite_tile $02, $08, $00, $00
    metasprite_tile $36, $08, $08, $00
    metasprite_tile $37, $08, $10, $00
    metasprite_tile $35, $00, $00, $00
    metasprite_end

drawing_98:
    metasprite_anchor $FC, $15
    metasprite_tile $33, $04, $00, $00
    metasprite_tile $34, $04, $08, $00
    metasprite_end

drawing_96:
    metasprite_anchor $FC, $14
    metasprite_tile $02, $18, $00, $00
    metasprite_tile $03, $18, $08, $00
    metasprite_tile $04, $18, $10, $00
    metasprite_tile $0A, $10, $00, $00
    metasprite_tile $0D, $10, $08, $00
    metasprite_tile $0E, $10, $10, $00
    metasprite_tile $13, $08, $00, $00
    metasprite_tile $15, $08, $08, $00
    metasprite_tile $17, $08, $10, $00
    metasprite_tile $18, $00, $00, $00
    metasprite_end

drawing_97:
    metasprite_anchor $FC, $14
    metasprite_tile $19, $18, $00, $00
    metasprite_tile $1A, $18, $08, $00
    metasprite_tile $1B, $18, $10, $00
    metasprite_tile $1C, $10, $00, $00
    metasprite_tile $1D, $10, $08, $00
    metasprite_tile $1E, $10, $10, $00
    metasprite_tile $1F, $08, $00, $00
    metasprite_tile $2C, $08, $08, $00
    metasprite_tile $17, $08, $10, $00
    metasprite_tile $18, $00, $00, $00
    metasprite_end

drawing_89:
    metasprite_anchor $0A, $0F
    metasprite_tile $19, $18, $08, $00
    metasprite_tile $1A, $18, $10, $00
    metasprite_tile $1B, $10, $04, $00
    metasprite_tile $1C, $10, $0C, $00
    metasprite_tile $1D, $10, $14, $00
    metasprite_tile $1E, $08, $00, $00
    metasprite_tile $1F, $08, $08, $00
    metasprite_tile $20, $08, $10, $00
    metasprite_tile $21, $00, $06, $00
    metasprite_tile $22, $00, $08, $00
    metasprite_end

drawing_90:
    metasprite_anchor $0A, $0D
    metasprite_tile $23, $18, $01, $00
    metasprite_tile $24, $18, $09, $00
    metasprite_tile $25, $10, $01, $00
    metasprite_tile $26, $10, $09, $00
    metasprite_tile $27, $10, $0D, $00
    metasprite_tile $28, $08, $00, $00
    metasprite_tile $29, $08, $06, $00
    metasprite_tile $2A, $00, $01, $00
    metasprite_tile $2B, $00, $09, $00
    metasprite_end

drawing_91:
    metasprite_anchor $0C, $0E
    metasprite_tile $2C, $10, $00, $00
    metasprite_tile $2D, $10, $08, $00
    metasprite_tile $2E, $10, $0B, $00
    metasprite_tile $2F, $08, $00, $00
    metasprite_tile $30, $08, $08, $00
    metasprite_tile $31, $08, $09, $00
    metasprite_tile $32, $00, $07, $00
    metasprite_tile $33, $00, $0A, $00
    metasprite_end

drawing_92:
    metasprite_anchor $0A, $0A
    metasprite_tile $34, $08, $00, $00
    metasprite_tile $35, $08, $08, $00
    metasprite_tile $36, $00, $00, $00
    metasprite_tile $37, $00, $08, $00
    metasprite_end

drawing_93:
    metasprite_anchor $0A, $0E
    metasprite_tile $38, $08, $00, $00
    metasprite_tile $39, $08, $08, $00
    metasprite_tile $3A, $00, $04, $00
    metasprite_tile $3B, $00, $07, $00
    metasprite_end

drawing_94:
    metasprite_anchor $07, $0A
    metasprite_tile $3C, $08, $02, $00
    metasprite_tile $3D, $00, $00, $00
    metasprite_end

drawing_88:
    metasprite_anchor $09, $0A
    metasprite_tile $3B, $08, $00, $00
    metasprite_tile $3C, $08, $08, $00
    metasprite_tile $3D, $00, $00, $00
    metasprite_tile $3E, $00, $08, $00
    metasprite_end

drawing_87:
    metasprite_anchor $08, $05
    metasprite_tile $39, $00, $00, $00
    metasprite_tile $3A, $00, $08, $00
    metasprite_end

drawing_86:
    metasprite_anchor $0A, $06
    metasprite_tile $35, $08, $00, $00
    metasprite_tile $36, $08, $08, $00
    metasprite_tile $37, $00, $00, $00
    metasprite_tile $38, $00, $08, $00
    metasprite_end

drawing_85:
    metasprite_anchor $0A, $0A
    metasprite_tile $31, $08, $00, $00
    metasprite_tile $32, $05, $08, $00
    metasprite_tile $33, $05, $10, $00
    metasprite_tile $34, $00, $00, $00
    metasprite_end

drawing_69:
    metasprite_anchor $08, $0A
    metasprite_tile $35, $00, $04, $02
    metasprite_tile $31, $00, $00, $00
    metasprite_tile $32, $00, $08, $00
    metasprite_end

drawing_70:
    metasprite_anchor $08, $0C
    metasprite_tile $35, $00, $04, $02
    metasprite_tile $33, $00, $00, $00
    metasprite_tile $34, $00, $08, $00
    metasprite_end

drawing_71:
    metasprite_anchor $08, $0A
    metasprite_tile $35, $00, $00, $00
    metasprite_tile $36, $00, $08, $00
    metasprite_tile $35, $00, $04, $02
    metasprite_end

drawing_72:
    metasprite_anchor $04, $08
    metasprite_tile $37, $00, $00, $00
    metasprite_end

drawing_73:
    metasprite_anchor $04, $0C
    metasprite_tile $38, $00, $00, $00
    metasprite_tile $39, $01, $02, $00
    metasprite_end

drawing_74:
    metasprite_anchor $04, $0C
    metasprite_tile $3A, $00, $00, $00
    metasprite_tile $3B, $00, $01, $00
    metasprite_end

drawing_75:
    metasprite_anchor $04, $0C
    metasprite_tile $3C, $00, $00, $00
    metasprite_tile $3D, $00, $02, $00
    metasprite_end

drawing_76:
    metasprite_anchor $04, $0C
    metasprite_tile $3E, $02, $00, $00
    metasprite_tile $3F, $00, $00, $00
    metasprite_end

drawing_77:
    metasprite_anchor $04, $0C
    metasprite_tile $40, $01, $00, $00
    metasprite_tile $41, $00, $00, $00
    metasprite_end

drawing_78:
    metasprite_anchor $04, $0C
    metasprite_tile $42, $01, $00, $00
    metasprite_tile $43, $00, $00, $00
    metasprite_end

drawing_79:
    metasprite_anchor $04, $0C
    metasprite_tile $44, $03, $00, $00
    metasprite_tile $45, $00, $00, $00
    metasprite_end

drawing_80:
    metasprite_anchor $04, $0C
    metasprite_tile $46, $02, $01, $00
    metasprite_tile $47, $00, $00, $00
    metasprite_end

drawing_81:
    metasprite_anchor $04, $0C
    metasprite_tile $48, $01, $02, $00
    metasprite_tile $49, $00, $00, $00
    metasprite_end

drawing_82:
    metasprite_anchor $05, $0C
    metasprite_tile $4A, $00, $00, $00
    metasprite_end

drawing_83:
    metasprite_anchor $05, $0C
    metasprite_tile $4B, $00, $00, $00
    metasprite_end

drawing_84:
    metasprite_anchor $05, $0D
    metasprite_tile $4C, $00, $00, $00
    metasprite_end

drawing_68:
    metasprite_anchor $08, $08
    metasprite_tile $84, $08, $00, $00
    metasprite_tile $85, $08, $08, $00
    metasprite_tile $85, $00, $00, $C0
    metasprite_tile $85, $00, $08, $80
    metasprite_end

drawing_67:
    metasprite_anchor $FF, $FB
    metasprite_tile $27, $20, $19, $00
    metasprite_tile $29, $18, $12, $00
    metasprite_tile $28, $18, $19, $00
    metasprite_tile $29, $10, $0A, $00
    metasprite_tile $2A, $10, $10, $00
    metasprite_tile $29, $08, $02, $00
    metasprite_tile $2A, $08, $08, $00
    metasprite_tile $2B, $00, $00, $00
    metasprite_end

drawing_66:
    metasprite_anchor $1A, $FF
    metasprite_tile $22, $20, $00, $00
    metasprite_tile $23, $18, $00, $00
    metasprite_tile $24, $18, $07, $00
    metasprite_tile $25, $10, $09, $00
    metasprite_tile $24, $10, $0F, $00
    metasprite_tile $25, $08, $11, $00
    metasprite_tile $24, $08, $17, $00
    metasprite_tile $26, $00, $19, $00
    metasprite_end

drawing_60:
    metasprite_anchor $0C, $08
    metasprite_tile $B6, $0F, $22, $00
    metasprite_tile $A9, $0F, $2A, $00
    metasprite_tile $A7, $17, $1E, $00
    metasprite_end

drawing_59:
    metasprite_anchor $0C, $08
    metasprite_tile $B6, $09, $19, $00
    metasprite_tile $BC, $09, $21, $00
    metasprite_tile $AF, $11, $15, $00
    metasprite_tile $BD, $11, $1D, $00
    metasprite_end

drawing_58:
    metasprite_anchor $0C, $08
    metasprite_tile $B6, $05, $0E, $00
    metasprite_tile $B5, $05, $16, $00
    metasprite_tile $BE, $0D, $0A, $00
    metasprite_tile $A8, $0D, $12, $00
    metasprite_end

drawing_57:
    metasprite_anchor $0C, $08
    metasprite_tile $B6, $00, $04, $00
    metasprite_tile $B5, $00, $0C, $00
    metasprite_tile $B0, $08, $00, $00
    metasprite_tile $B1, $08, $08, $00
    metasprite_end

drawing_55:
    metasprite_anchor $05, $0A
    metasprite_tile $02, $00, $00, $01
    metasprite_tile $03, $00, $02, $01
    metasprite_tile $04, $0C, $00, $01
    metasprite_tile $01, $0C, $02, $01
    metasprite_tile $05, $04, $01, $01
    metasprite_end

drawing_54:
    metasprite_anchor $14, $13
    metasprite_tile $3E, $00, $00, $40
    metasprite_tile $3D, $00, $08, $40
    metasprite_tile $3C, $00, $10, $40
    metasprite_tile $3B, $08, $00, $40
    metasprite_tile $3A, $08, $08, $40
    metasprite_tile $39, $08, $10, $40
    metasprite_end

drawing_53:
    metasprite_anchor $10, $11
    metasprite_tile $38, $00, $00, $40
    metasprite_tile $37, $00, $08, $40
    metasprite_tile $36, $00, $10, $40
    metasprite_tile $35, $08, $00, $40
    metasprite_tile $34, $08, $08, $40
    metasprite_tile $33, $08, $10, $40
    metasprite_end

drawing_47:
    metasprite_anchor $10, $0F
    metasprite_tile $32, $00, $00, $40
    metasprite_tile $31, $00, $08, $40
    metasprite_tile $30, $00, $10, $40
    metasprite_tile $2F, $08, $06, $40
    metasprite_tile $2E, $08, $0E, $40
    metasprite_end

drawing_46:
    metasprite_anchor $0C, $0F
    metasprite_tile $2D, $00, $00, $40
    metasprite_tile $2C, $00, $08, $40
    metasprite_tile $2B, $00, $10, $40
    metasprite_tile $2A, $08, $03, $40
    metasprite_tile $29, $08, $0B, $40
    metasprite_end

drawing_45:
    metasprite_anchor $0C, $0E
    metasprite_tile $28, $00, $00, $40
    metasprite_tile $27, $00, $08, $40
    metasprite_tile $26, $00, $10, $40
    metasprite_tile $25, $08, $04, $40
    metasprite_tile $24, $08, $0C, $40
    metasprite_end

drawing_49:
    metasprite_anchor $00, $00
    metasprite_tile $63, $00, $09, $00
    metasprite_tile $62, $03, $05, $00
    metasprite_tile $61, $07, $00, $00
    metasprite_end

drawing_50:
    metasprite_anchor $00, $00
    metasprite_tile $65, $00, $00, $00
    metasprite_tile $66, $00, $08, $00
    metasprite_tile $67, $00, $10, $00
    metasprite_tile $64, $08, $08, $00
    metasprite_end

; Intentional 2-byte interior overlap: drawing_48 reads 11 bytes spanning drawing_56's header and first tuples.
drawing_48:  .byte $00, $00

drawing_56:
    .assert drawing_56 - drawing_48 = 2, error, "drawing_48 must precede drawing_56 by 2 bytes"
    metasprite_anchor $0C, $0A
    metasprite_tile $C4, $04, $08, $03
    metasprite_tile $03, $00, $00, $01
    metasprite_tile $04, $00, $08, $01
    metasprite_tile $05, $00, $10, $01
    metasprite_tile $01, $08, $00, $01
    metasprite_tile $02, $08, $08, $01
    metasprite_tile $01, $08, $10, $41
    metasprite_end

drawing_43:
    metasprite_anchor $0C, $0A
    metasprite_tile $C9, $00, $00, $01
    metasprite_tile $CA, $00, $08, $01
    metasprite_tile $CB, $00, $10, $01
    metasprite_tile $02, $08, $00, $01
    metasprite_tile $03, $08, $08, $01
    metasprite_tile $04, $08, $10, $01
    metasprite_tile $01, $10, $04, $41
    metasprite_tile $01, $10, $0B, $01
    metasprite_end

drawing_42:
    metasprite_anchor $0C, $0B
    metasprite_tile $C6, $00, $00, $01
    metasprite_tile $C7, $00, $08, $01
    metasprite_tile $C8, $00, $10, $01
    metasprite_tile $02, $08, $00, $01
    metasprite_tile $03, $08, $08, $01
    metasprite_tile $04, $08, $10, $01
    metasprite_tile $05, $10, $04, $01
    metasprite_tile $01, $10, $0C, $01
    metasprite_end

drawing_41:
    metasprite_anchor $0C, $0A
    metasprite_tile $03, $00, $00, $01
    metasprite_tile $04, $00, $08, $01
    metasprite_tile $C5, $00, $10, $01
    metasprite_tile $05, $08, $00, $01
    metasprite_tile $01, $08, $08, $01
    metasprite_tile $02, $08, $10, $01
    metasprite_end

drawing_40:
    metasprite_anchor $0C, $10
    metasprite_tile $02, $00, $04, $01
    metasprite_tile $03, $00, $0C, $01
    metasprite_tile $04, $08, $04, $01
    metasprite_tile $01, $08, $0C, $01
    metasprite_tile $C1, $10, $00, $01
    metasprite_tile $C4, $10, $08, $03
    metasprite_tile $C2, $10, $08, $01
    metasprite_tile $C3, $10, $10, $01
    metasprite_end

drawing_39:
    metasprite_anchor $08, $0A
    metasprite_tile $02, $00, $00, $01
    metasprite_tile $03, $00, $08, $01
    metasprite_tile $04, $08, $00, $01
    metasprite_tile $01, $08, $08, $01
    metasprite_end

drawing_38:
    metasprite_anchor $08, $0A
    metasprite_tile $02, $00, $00, $01
    metasprite_tile $03, $00, $08, $01
    metasprite_tile $80, $0A, $01, $03
    metasprite_tile $04, $08, $00, $01
    metasprite_tile $01, $08, $08, $01
    metasprite_end

drawing_37:
    metasprite_anchor $0B, $08
    metasprite_tile $02, $02, $08, $41
    metasprite_tile $03, $02, $00, $41
    metasprite_tile $04, $0A, $08, $41
    metasprite_tile $01, $0A, $00, $41
    metasprite_end

drawing_36:
    metasprite_anchor $0C, $08
    metasprite_tile $02, $01, $08, $41
    metasprite_tile $03, $01, $00, $41
    metasprite_tile $04, $09, $09, $41
    metasprite_tile $01, $09, $01, $41
    metasprite_end

drawing_35:
    metasprite_anchor $0D, $08
    metasprite_tile $02, $02, $0A, $41
    metasprite_tile $03, $02, $08, $41
    metasprite_tile $04, $02, $00, $41
    metasprite_tile $05, $0A, $08, $41
    metasprite_tile $01, $0A, $00, $41
    metasprite_end

drawing_34:
    metasprite_anchor $0D, $08
    metasprite_tile $02, $00, $0A, $41
    metasprite_tile $03, $00, $02, $41
    metasprite_tile $04, $00, $00, $41
    metasprite_tile $05, $08, $08, $41
    metasprite_tile $01, $08, $01, $41
    metasprite_end

drawing_33:
    metasprite_anchor $0D, $0C
    metasprite_tile $04, $00, $02, $41
    metasprite_tile $03, $01, $0A, $41
    metasprite_tile $01, $08, $02, $41
    metasprite_tile $02, $08, $00, $41
    metasprite_tile $05, $09, $0A, $41
    metasprite_end

drawing_32:
    metasprite_anchor $0D, $0B
    metasprite_tile $02, $00, $08, $41
    metasprite_tile $03, $00, $00, $41
    metasprite_tile $04, $08, $08, $41
    metasprite_tile $01, $08, $00, $41
    metasprite_end

drawing_31:
    metasprite_anchor $0D, $0A
    metasprite_tile $02, $00, $08, $41
    metasprite_tile $03, $00, $00, $41
    metasprite_tile $04, $08, $08, $41
    metasprite_tile $01, $08, $00, $41
    metasprite_end

drawing_30:
    metasprite_anchor $03, $08
    metasprite_tile $02, $02, $00, $01
    metasprite_tile $03, $02, $08, $01
    metasprite_tile $04, $0A, $00, $01
    metasprite_tile $01, $0A, $08, $01
    metasprite_end

drawing_29:
    metasprite_anchor $04, $08
    metasprite_tile $02, $01, $01, $01
    metasprite_tile $03, $01, $09, $01
    metasprite_tile $04, $09, $00, $01
    metasprite_tile $01, $09, $08, $01
    metasprite_end

drawing_28:
    metasprite_anchor $05, $08
    metasprite_tile $02, $02, $00, $01
    metasprite_tile $03, $02, $02, $01
    metasprite_tile $04, $02, $0A, $01
    metasprite_tile $05, $0A, $02, $01
    metasprite_tile $01, $0A, $0A, $01
    metasprite_end

drawing_27:
    metasprite_anchor $05, $08
    metasprite_tile $02, $00, $00, $01
    metasprite_tile $03, $00, $08, $01
    metasprite_tile $04, $00, $0A, $01
    metasprite_tile $05, $08, $02, $01
    metasprite_tile $01, $08, $09, $01
    metasprite_end

drawing_26:
    metasprite_anchor $05, $0C
    metasprite_tile $04, $00, $08, $01
    metasprite_tile $03, $01, $00, $01
    metasprite_tile $01, $08, $08, $01
    metasprite_tile $02, $08, $0A, $01
    metasprite_tile $05, $09, $00, $01
    metasprite_end

drawing_25:
    metasprite_anchor $05, $0B
    metasprite_tile $02, $00, $00, $01
    metasprite_tile $03, $00, $08, $01
    metasprite_tile $04, $08, $00, $01
    metasprite_tile $01, $08, $08, $01
    metasprite_end

drawing_24:
    metasprite_anchor $05, $0A
    metasprite_tile $02, $00, $00, $01
    metasprite_tile $03, $00, $08, $01
    metasprite_tile $04, $08, $00, $01
    metasprite_tile $01, $08, $08, $01
    metasprite_end

drawing_23:
    metasprite_anchor $05, $0A
    metasprite_tile $02, $00, $00, $01
    metasprite_tile $03, $00, $02, $01
    metasprite_tile $04, $08, $00, $01
    metasprite_tile $01, $08, $02, $01
    metasprite_end

drawing_52:
    metasprite_anchor $04, $13
    metasprite_tile $3C, $00, $00, $00
    metasprite_tile $3D, $00, $08, $00
    metasprite_tile $3E, $00, $10, $00
    metasprite_tile $39, $08, $00, $00
    metasprite_tile $3A, $08, $08, $00
    metasprite_tile $3B, $08, $10, $00
    metasprite_end

drawing_51:
    metasprite_anchor $08, $11
    metasprite_tile $36, $00, $00, $00
    metasprite_tile $37, $00, $08, $00
    metasprite_tile $38, $00, $10, $00
    metasprite_tile $33, $08, $00, $00
    metasprite_tile $34, $08, $08, $00
    metasprite_tile $35, $08, $10, $00
    metasprite_end

drawing_22:
    metasprite_anchor $08, $0F
    metasprite_tile $30, $00, $00, $00
    metasprite_tile $31, $00, $08, $00
    metasprite_tile $32, $00, $10, $00
    metasprite_tile $2E, $08, $02, $00
    metasprite_tile $2F, $08, $0A, $00
    metasprite_end

drawing_21:
    metasprite_anchor $0C, $0F
    metasprite_tile $2B, $00, $00, $00
    metasprite_tile $2C, $00, $08, $00
    metasprite_tile $2D, $00, $10, $00
    metasprite_tile $29, $08, $05, $00
    metasprite_tile $2A, $08, $0D, $00
    metasprite_end

drawing_20:
    metasprite_anchor $0C, $0E
    metasprite_tile $26, $00, $00, $00
    metasprite_tile $27, $00, $08, $00
    metasprite_tile $28, $00, $10, $00
    metasprite_tile $24, $08, $04, $00
    metasprite_tile $25, $08, $0C, $00
    metasprite_end

drawing_19:
    metasprite_anchor $0C, $0F
    metasprite_tile $22, $00, $00, $00
    metasprite_tile $23, $00, $08, $00
    metasprite_tile $22, $00, $10, $40
    metasprite_tile $20, $08, $00, $00
    metasprite_tile $21, $08, $08, $00
    metasprite_tile $20, $08, $10, $40
    metasprite_end

drawing_15:
    metasprite_anchor $0C, $08
    metasprite_tile $F9, $00, $00, $00
    metasprite_tile $FA, $00, $08, $00
    metasprite_tile $FB, $00, $10, $00
    metasprite_tile $F8, $08, $08, $00
    metasprite_end

drawing_17:
    metasprite_anchor $0C, $08
    metasprite_tile $FD, $00, $00, $00
    metasprite_tile $FE, $00, $08, $00
    metasprite_tile $FF, $00, $10, $00
    metasprite_tile $FC, $08, $08, $00
    metasprite_end

drawing_16:
    metasprite_anchor $0C, $08
    metasprite_tile $F8, $00, $00, $00
    metasprite_tile $F9, $00, $08, $00
    metasprite_tile $FA, $00, $10, $00
    metasprite_end

drawing_18:
    metasprite_anchor $0C, $08
    metasprite_tile $FC, $00, $00, $00
    metasprite_tile $FD, $00, $08, $00
    metasprite_tile $FE, $00, $10, $00
    metasprite_end

drawing_14:
    metasprite_anchor $00, $00
    metasprite_tile $75, $00, $04, $00
    metasprite_tile $73, $08, $00, $00
    metasprite_tile $74, $08, $08, $00
    metasprite_tile $72, $10, $00, $00
    metasprite_end

drawing_13:
    metasprite_anchor $00, $00
    metasprite_tile $6C, $00, $04, $00
    metasprite_tile $6B, $07, $00, $00
    metasprite_tile $6A, $08, $03, $00
    metasprite_tile $69, $10, $04, $00
    metasprite_end

drawing_12:
    metasprite_anchor $00, $00
    metasprite_tile $71, $00, $08, $00
    metasprite_tile $70, $04, $00, $00
    metasprite_tile $6F, $08, $08, $00
    metasprite_tile $6E, $0C, $00, $00
    metasprite_tile $6D, $10, $08, $00
    metasprite_end

drawing_11:
    metasprite_anchor $08, $08
    metasprite_tile $77, $00, $00, $00
    metasprite_tile $77, $00, $07, $40
    metasprite_tile $76, $08, $00, $40
    metasprite_tile $76, $08, $07, $00
    metasprite_end

drawing_10:
    metasprite_anchor $08, $08
    metasprite_tile $79, $00, $00, $00
    metasprite_tile $79, $00, $07, $40
    metasprite_tile $78, $08, $00, $40
    metasprite_tile $78, $08, $07, $00
    metasprite_end

drawing_08:
    metasprite_anchor $0C, $08
    metasprite_tile $F8, $08, $00, $00
    metasprite_tile $F9, $08, $08, $00
    metasprite_tile $FA, $08, $10, $00
    metasprite_tile $FB, $00, $00, $00
    metasprite_tile $80, $00, $08, $00
    metasprite_tile $81, $00, $10, $00
    metasprite_end

drawing_09:
    metasprite_anchor $0C, $08
    metasprite_tile $FC, $08, $00, $00
    metasprite_tile $FD, $08, $08, $00
    metasprite_tile $FE, $08, $10, $00
    metasprite_tile $FF, $00, $00, $00
    metasprite_tile $82, $00, $08, $00
    metasprite_tile $83, $00, $10, $00
    metasprite_end

drawing_04:
    metasprite_anchor $00, $07
    metasprite_tile $97, $00, $00, $00
    metasprite_tile $96, $04, $08, $00
    metasprite_tile $95, $08, $00, $00
    metasprite_tile $94, $0C, $08, $00
    metasprite_tile $93, $10, $00, $00
    metasprite_end

drawing_05:
    metasprite_anchor $00, $07
    metasprite_tile $97, $00, $00, $00
    metasprite_tile $9C, $00, $08, $00
    metasprite_tile $9A, $08, $00, $00
    metasprite_tile $9B, $08, $08, $00
    metasprite_tile $98, $10, $00, $00
    metasprite_tile $99, $10, $08, $00
    metasprite_end

drawing_06:
    metasprite_anchor $00, $07
    metasprite_tile $97, $00, $00, $00
    metasprite_tile $A0, $04, $08, $00
    metasprite_tile $9F, $08, $00, $00
    metasprite_tile $9E, $0C, $08, $00
    metasprite_tile $9D, $10, $00, $00
    metasprite_end

drawing_07:
    metasprite_anchor $00, $07
    metasprite_tile $97, $00, $00, $00
    metasprite_tile $A4, $04, $08, $00
    metasprite_tile $A3, $08, $00, $00
    metasprite_tile $A2, $0C, $08, $00
    metasprite_tile $A1, $10, $00, $00
    metasprite_end

drawing_02:
    metasprite_anchor $08, $08
    metasprite_tile $FC, $08, $00, $00
    metasprite_tile $FD, $08, $08, $00
    metasprite_tile $FE, $00, $00, $00
    metasprite_tile $FF, $00, $08, $00
    metasprite_end

drawing_01:
    metasprite_anchor $08, $08
    metasprite_tile $F8, $08, $00, $00
    metasprite_tile $F9, $08, $08, $00
    metasprite_tile $FA, $00, $00, $00
    metasprite_tile $FB, $00, $08, $00
    metasprite_end

drawing_00:
    metasprite_anchor $08, $08
    metasprite_end

drawing_escape_tile:  .byte $3F, $3F, $40, $40, $40, $3F, $3F

drawing_escape_attr:  .byte $03, $03, $03, $03, $03, $43, $43

drawing_escape_x:  .byte $01, $02, $03, $04, $05, $05, $06

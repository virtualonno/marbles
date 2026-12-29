; Bank 1: Beginner surface lists.

beginner_terrain_rows:  .word beginner_surface_00, beginner_surface_00, beginner_surface_00, beginner_surface_00
    .word beginner_surface_00, beginner_surface_00, beginner_surface_00, beginner_surface_00
    .word beginner_surface_00, beginner_surface_00, beginner_surface_10, beginner_surface_11
    .word beginner_surface_12, beginner_surface_13, beginner_surface_14, beginner_surface_15
    .word beginner_surface_16, beginner_surface_17, beginner_surface_18, beginner_surface_19
    .word beginner_surface_20, beginner_surface_21, beginner_surface_22, beginner_surface_23
    .word beginner_surface_24, beginner_surface_25, beginner_surface_26, beginner_surface_27
    .word beginner_surface_28, beginner_surface_29, beginner_surface_30, beginner_surface_31
    .word beginner_surface_32, beginner_surface_33, beginner_surface_34, beginner_surface_35
    .word beginner_surface_36, beginner_surface_37, beginner_surface_38, beginner_surface_39
    .word beginner_surface_40, beginner_surface_41, beginner_surface_42, beginner_surface_43
    .word beginner_surface_44, beginner_surface_45, beginner_surface_46, beginner_surface_47
    .word beginner_surface_48, beginner_surface_49, beginner_surface_50, beginner_surface_51
    .word beginner_surface_52, beginner_surface_53, beginner_surface_54, beginner_surface_55
    .word beginner_surface_56, beginner_surface_57, beginner_surface_58, beginner_surface_59
    .word beginner_surface_60, beginner_surface_61, beginner_surface_62, beginner_surface_63
    .word beginner_surface_64, beginner_surface_65, beginner_surface_66, beginner_surface_67
    .word beginner_surface_68, beginner_surface_69, beginner_surface_70, beginner_surface_71
    .word beginner_surface_72, beginner_surface_73, beginner_surface_74, beginner_surface_75
    .word beginner_surface_76, beginner_surface_77, beginner_surface_78, beginner_surface_79
    .word beginner_surface_80, beginner_surface_81, beginner_surface_82, beginner_surface_83
    .word beginner_surface_84, beginner_surface_85, beginner_surface_86, beginner_surface_87
    .word beginner_surface_88, beginner_surface_89, beginner_surface_90, beginner_surface_91
    .word beginner_surface_92, beginner_surface_93, beginner_surface_94, beginner_surface_95
    .word beginner_surface_96, beginner_surface_97, beginner_surface_98, beginner_surface_99
    .word beginner_surface_100, beginner_surface_101, beginner_surface_101, beginner_surface_103
    .word beginner_surface_104, beginner_surface_105, beginner_surface_106, beginner_surface_107
    .word beginner_surface_108, beginner_surface_109, beginner_surface_110, beginner_surface_111
    .word beginner_surface_112, beginner_surface_113, beginner_surface_114, beginner_surface_115
    .word beginner_surface_116, beginner_surface_117, beginner_surface_118, beginner_surface_119
    .word beginner_surface_120, beginner_surface_121, beginner_surface_122, beginner_surface_123
    .word beginner_surface_124, beginner_surface_125, beginner_surface_126, beginner_surface_127

beginner_surface_00:
    terrain_row $03, $8004
    t_solid_hi

beginner_surface_10:
    terrain_row $05, $8004
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $03
    t_checkpoint $01
    t_repeat 3, $03
    t_solid_hi

beginner_surface_11:
    terrain_row $06, $8008
    t_repeat 10, $01
    t_solid_hi
    ; Y-major branch (+$06)
    t_cell $01
    t_checkpoint $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_12:
    terrain_row $08, $800C
    t_repeat 5, $15
    t_repeat 6, $01
    t_solid_hi
    ; Y-major branch (+$08)
    t_cell $15
    t_checkpoint $01
    t_cell $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_13:
    terrain_row $0B, $8004
    t_repeat 4, $10
    t_drop $4A
    t_cell $15, $15
    t_repeat 6, $01
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $10
    t_checkpoint $01
    t_drop $4D
    t_cell $15, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_14:
    terrain_row $0D, $8014
    t_repeat 4, $01
    t_drop $44
    t_cell $10
    t_drop $47
    t_repeat 4, $15
    t_repeat 4, $01
    t_solid_hi
    ; Y-major branch (+$0D)
    t_cell $01
    t_checkpoint $01
    t_drop $45
    t_cell $10
    t_drop $4D
    t_cell $15, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_15:
    terrain_row $0C, $8004
    t_repeat 5, $03
    t_cell $10
    t_drop $48
    t_repeat 3, $15
    t_repeat 5, $01
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $03
    t_checkpoint $01
    t_cell $03, $10
    t_drop $4D
    t_cell $15, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_16:
    terrain_row $0E, $801C
    t_cell $01
    t_drop $4B
    t_repeat 5, $03
    t_cell $10
    t_drop $4C
    t_cell $15, $15
    t_repeat 6, $01
    t_solid_hi
    ; Y-major branch (+$0E)
    t_cell $01
    t_checkpoint $01
    t_repeat 3, $01
    t_cell $15, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_17:
    terrain_row $06, $8020
    t_repeat 16, $01
    t_cell $81
    ; Y-major branch (+$06)
    t_cell $01
    t_checkpoint $00
    t_cell $01
    t_repeat 3, $15
    t_cell $01, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_18:
    terrain_row $06, $8024
    t_repeat 16, $01
    t_cell $01
    ; Y-major branch (+$06)
    t_cell $01
    t_checkpoint $00
    t_cell $01
    t_repeat 5, $15
    t_cell $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_19:
    terrain_row $06, $8028
    t_repeat 14, $01
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 3, $01
    t_checkpoint $00
    t_repeat 5, $15
    t_cell $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_20:
    terrain_row $09, $802C
    t_repeat 8, $15
    t_cell $01
    t_repeat 6, $15
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 4, $01
    t_drop $4B
    t_checkpoint $00
    t_repeat 4, $10
    t_drop $4D
    t_cell $15, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_21:
    terrain_row $0F, $8030
    t_cell $01
    t_drop $45
    t_repeat 6, $10
    t_drop $4A
    t_cell $15, $15, $01, $01
    t_drop $45
    t_repeat 6, $10
    ; Y-major branch (+$0F)
    t_repeat 5, $01
    t_drop $4B
    t_checkpoint $00
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_22:
    terrain_row $0F, $8034
    t_cell $15, $01
    t_drop $44
    t_repeat 5, $03
    t_cell $10
    t_drop $47
    t_repeat 3, $15
    t_cell $01
    t_drop $44
    t_solid_lo
    ; Y-major branch (+$0F)
    t_cell $15
    t_repeat 5, $01
    t_drop $4B
    t_checkpoint $00
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15, $01
    t_repeat 4, $03
    t_cell $83

beginner_surface_23:
    terrain_row $10, $8038
    t_cell $15, $15, $01
    t_drop $49
    t_repeat 5, $03
    t_cell $10
    t_drop $48
    t_repeat 3, $15
    t_cell $01
    t_drop $49
    t_solid_lo
    ; Y-major branch (+$10)
    t_repeat 4, $15
    t_repeat 3, $01
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15, $01
    t_solid_lo

beginner_surface_24:
    terrain_row $12, $803C
    t_cell $15, $15, $01, $01
    t_drop $4B
    t_repeat 5, $03
    t_cell $10
    t_drop $4C
    t_cell $15, $15, $01, $01
    t_drop $4B
    t_solid_lo
    ; Y-major branch (+$12)
    t_repeat 5, $15
    t_repeat 3, $01
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15, $01
    t_solid_lo

beginner_surface_25:
    terrain_row $06, $8040
    t_repeat 16, $01
    t_cell $01
    ; Y-major branch (+$06)
    t_cell $01
    t_drop $4B
    t_repeat 4, $10
    t_drop $4D
    t_cell $15
    t_repeat 3, $01
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15, $01
    t_solid_lo

beginner_surface_26:
    terrain_row $06, $8044
    t_repeat 16, $01
    t_cell $01
    ; Y-major branch (+$06)
    t_cell $01, $01
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15
    t_repeat 9, $01
    t_cell $03

beginner_surface_27:
    terrain_row $08, $8044
    t_moving $02
    t_checkpoint $02
    t_solid_lo
    ; Y-major branch (+$08)
    t_moving $02
    t_cell $01, $01
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15
    t_repeat 9, $01

beginner_surface_28:
    terrain_row $05, $8044
    t_cell $03
    t_solid_lo
    ; Y-major branch (+$05)
    t_cell $03
    t_moving $02
    t_cell $01, $01
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15
    t_repeat 8, $01

beginner_surface_29:
    terrain_row $05, $8044
    t_cell $03
    t_solid_lo
    ; Y-major branch (+$05)
    t_two_flats
    t_moving $02
    t_cell $01, $01
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15
    t_repeat 7, $01

beginner_surface_30:
    terrain_row $08, $8070
    t_moving $06
    t_repeat 11, $02
    t_solid_lo
    ; Y-major branch (+$08)
    t_moving $06
    t_drop $4E
    t_two_flats
    t_checkpoint $02
    t_cell $03, $01, $01
    t_clear_cp
    t_drop $4B
    t_repeat 3, $03
    t_cell $10
    t_drop $4D
    t_cell $15
    t_repeat 6, $01

beginner_surface_31:
    terrain_row $09, $8070
    t_cell $03
    t_moving $06
    t_repeat 11, $02
    t_solid_lo
    ; Y-major branch (+$09)
    t_two_flats
    t_drop $4E
    t_repeat 3, $83
    t_repeat 8, $81
    t_repeat 4, $01

beginner_surface_32:
    terrain_row $09, $8070
    t_two_flats
    t_moving $06
    t_repeat 11, $02
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 3, $03
    t_drop $4E
    t_repeat 3, $83
    t_repeat 8, $81
    t_repeat 3, $01

beginner_surface_33:
    terrain_row $08, $8098
    t_cell $03
    t_drop $4F
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$08)
    t_cell $03
    t_drop $4F
    t_repeat 3, $02
    t_drop $50
    t_repeat 3, $83
    t_repeat 8, $81
    t_cell $01, $01

beginner_surface_34:
    terrain_row $08, $8098
    t_two_flats
    t_drop $51
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$08)
    t_two_flats
    t_drop $51
    t_repeat 3, $02
    t_drop $52
    t_repeat 3, $83
    t_repeat 8, $81
    t_cell $01

beginner_surface_35:
    terrain_row $0B, $8098
    t_repeat 3, $03
    t_drop $42
    t_checkpoint $06
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 3, $03
    t_drop $42
    t_checkpoint $05
    t_repeat 3, $02
    t_solid_hi

beginner_surface_36:
    terrain_row $0A, $8098
    t_cell $10
    t_repeat 3, $03
    t_drop $4B
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $10
    t_repeat 3, $03
    t_drop $4B
    t_repeat 3, $02
    t_solid_hi

beginner_surface_37:
    terrain_row $0B, $8098
    t_cell $10, $10
    t_repeat 3, $03
    t_drop $49
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $10, $10
    t_repeat 3, $03
    t_drop $49
    t_repeat 3, $02
    t_solid_hi

beginner_surface_38:
    terrain_row $0B, $8098
    t_repeat 3, $10
    t_repeat 3, $03
    t_drop $44
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 3, $10
    t_repeat 3, $03
    t_drop $44
    t_repeat 3, $02
    t_solid_hi

beginner_surface_39:
    terrain_row $0B, $8098
    t_repeat 4, $10
    t_repeat 3, $03
    t_drop $45
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 4, $10
    t_repeat 3, $03
    t_drop $45
    t_repeat 3, $02
    t_solid_hi

beginner_surface_40:
    terrain_row $0D, $808C
    t_cell $10
    t_drop $4A
    t_cell $10, $10
    t_repeat 5, $03
    t_drop $43
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0D)
    t_cell $10
    t_drop $4A
    t_cell $10, $10
    t_repeat 5, $03
    t_drop $43
    t_repeat 3, $02
    t_solid_hi

beginner_surface_41:
    terrain_row $0E, $808C
    t_cell $10, $10
    t_drop $4A
    t_cell $10, $10
    t_repeat 5, $03
    t_drop $46
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0E)
    t_cell $10, $10
    t_drop $4A
    t_cell $10, $10
    t_repeat 5, $03
    t_drop $46
    t_repeat 3, $02
    t_solid_hi

beginner_surface_42:
    terrain_row $0D, $808C
    t_repeat 3, $10
    t_drop $4A
    t_cell $10, $10
    t_repeat 5, $03
    t_repeat 3, $01
    t_solid_hi
    ; Y-major branch (+$0D)
    t_repeat 3, $10
    t_drop $4A
    t_cell $10, $10
    t_repeat 5, $03
    t_repeat 3, $02
    t_solid_hi

beginner_surface_43:
    terrain_row $09, $8098
    t_cell $03
    t_checkpoint $03
    t_repeat 13, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $03
    t_checkpoint $04
    t_repeat 13, $03
    t_solid_hi

beginner_surface_44:
    terrain_row $03, $8098
    t_repeat 15, $03
    t_solid_hi

beginner_surface_45:
    terrain_row $03, $8098
    t_repeat 10, $03
    t_repeat 3, $10
    t_repeat 4, $03

beginner_surface_46:
    terrain_row $03, $8098
    t_repeat 8, $03
    t_repeat 6, $10
    t_solid_lo

beginner_surface_47:
    terrain_row $03, $8098
    t_repeat 8, $03
    t_repeat 6, $10
    t_solid_lo

beginner_surface_48:
    terrain_row $03, $8098
    t_repeat 9, $03
    t_repeat 6, $10
    t_solid_lo

beginner_surface_49:
    terrain_row $03, $8098
    t_repeat 10, $03
    t_drop $45
    t_repeat 3, $10
    t_drop $4A
    t_repeat 3, $10
    t_cell $03

beginner_surface_50:
    terrain_row $03, $8098
    t_repeat 11, $03
    t_drop $45
    t_repeat 3, $10
    t_drop $4A
    t_repeat 3, $10

beginner_surface_51:
    terrain_row $14, $8098
    t_cell $03
    t_checkpoint $09
    t_repeat 4, $03
    t_checkpoint $08
    t_repeat 7, $03
    t_drop $45
    t_repeat 3, $10
    t_drop $4A
    t_checkpoint $03
    t_cell $10, $10
    ; Y-major branch (+$14)
    t_cell $03
    t_checkpoint $09
    t_repeat 4, $03
    t_checkpoint $07
    t_repeat 7, $03
    t_drop $45
    t_repeat 3, $10
    t_drop $4A
    t_checkpoint $04
    t_cell $10, $10

beginner_surface_52:
    terrain_row $05, $8098
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $83
    t_checkpoint $09
    t_repeat 6, $03
    t_solid_hi

beginner_surface_53:
    terrain_row $05, $8098
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_two_flats_hi
    t_checkpoint $09
    t_repeat 6, $03
    t_solid_hi

beginner_surface_54:
    terrain_row $0B, $8098
    t_repeat 5, $83
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 3, $83
    t_checkpoint $09
    t_repeat 6, $03
    t_repeat 4, $83
    t_cell $02, $02
    t_solid_hi

beginner_surface_55:
    terrain_row $0B, $8098
    t_repeat 6, $83
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 4, $83
    t_checkpoint $09
    t_repeat 6, $03
    t_repeat 4, $83
    t_cell $02, $02
    t_solid_hi

beginner_surface_56:
    terrain_row $05, $8098
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_repeat 5, $83
    t_checkpoint $09
    t_repeat 6, $03
    t_two_flats_hi
    t_two_flats
    t_solid_hi

beginner_surface_57:
    terrain_row $09, $8098
    t_cell $03
    t_checkpoint $0B
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $03
    t_checkpoint $0B
    t_repeat 3, $12
    t_cell $11
    t_checkpoint $0C
    t_repeat 7, $03
    t_two_flats_hi
    t_two_flats
    t_cell $83

beginner_surface_58:
    terrain_row $0B, $8098
    t_cell $03
    t_checkpoint $0B
    t_repeat 10, $03
    t_checkpoint $0A
    t_solid_lo
    ; Y-major branch (+$0B)
    t_cell $03
    t_checkpoint $0B
    t_cell $03
    t_repeat 3, $12
    t_cell $11
    t_checkpoint $0C
    t_repeat 7, $03
    t_solid_hi

beginner_surface_59:
    terrain_row $05, $8098
    t_cell $03
    t_solid_lo
    ; Y-major branch (+$05)
    t_cell $03
    t_checkpoint $0B
    t_two_flats
    t_repeat 3, $12
    t_cell $11
    t_checkpoint $0C
    t_repeat 7, $03
    t_solid_hi

beginner_surface_60:
    terrain_row $05, $8098
    t_cell $03
    t_solid_lo
    ; Y-major branch (+$05)
    t_cell $03
    t_checkpoint $0B
    t_repeat 3, $03
    t_repeat 3, $12
    t_cell $11
    t_checkpoint $0C
    t_repeat 7, $03
    t_solid_hi

beginner_surface_61:
    terrain_row $09, $80B8
    t_cell $05
    t_drop $42
    t_repeat 3, $01
    t_drop $46
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 4, $05
    t_drop $46
    t_checkpoint $0D
    t_repeat 8, $03
    t_solid_hi

beginner_surface_62:
    terrain_row $0A, $80B4
    t_cell $05, $05
    t_drop $49
    t_repeat 3, $01
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0A)
    t_repeat 5, $05
    t_drop $46
    t_checkpoint $0D
    t_repeat 8, $03
    t_solid_hi

beginner_surface_63:
    terrain_row $0A, $80B0
    t_repeat 3, $05
    t_drop $45
    t_repeat 3, $01
    t_drop $45
    t_solid_lo
    ; Y-major branch (+$0A)
    t_repeat 6, $05
    t_drop $46
    t_checkpoint $0D
    t_repeat 8, $03
    t_solid_hi

beginner_surface_64:
    terrain_row $21, $80F0
    t_cell $01
    t_drop $54
    t_repeat 3, $05
    t_drop $46
    t_repeat 3, $01
    t_drop $44
    t_solid_lo

beginner_surface_65:
    terrain_row $14, $80F0
    t_two_flats
    t_drop $53
    t_repeat 6, $03
    t_drop $44
    t_solid_lo

beginner_surface_66:
    terrain_row $0A, $80F0
    t_repeat 3, $03
    t_drop $53
    t_repeat 6, $03
    t_drop $44
    t_solid_lo
    ; Y-major branch (+$0A)
    t_cell $03, $03
    t_repeat 4, $01
    t_checkpoint $0E
    t_cell $01
    t_clear_cp
    t_repeat 6, $01
    t_repeat 4, $03
    t_solid_hi

beginner_surface_67:
    terrain_row $0A, $80F0
    t_repeat 4, $03
    t_drop $53
    t_repeat 6, $03
    t_drop $44
    t_solid_lo
    ; Y-major branch (+$0A)
    t_repeat 3, $03
    t_moving $10
    t_repeat 6, $03
    t_solid_hi

beginner_surface_68:
    terrain_row $07, $80F0
    t_repeat 9, $83
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$07)
    t_cell $83
    t_repeat 3, $03
    t_moving $10
    t_repeat 6, $03
    t_solid_hi

beginner_surface_69:
    terrain_row $07, $80F0
    t_repeat 9, $83
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$07)
    t_two_flats_hi
    t_repeat 3, $03
    t_moving $10
    t_repeat 6, $03
    t_solid_hi

beginner_surface_70:
    terrain_row $0B, $80F0
    t_repeat 7, $83
    t_drop $43
    t_repeat 3, $10
    t_drop $4D
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$0B)
    t_repeat 10, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_71:
    terrain_row $1A, $80F0
    t_cell $08
    t_drop $46
    t_cell $02
    t_drop $41
    t_cell $88
    t_drop $46
    t_cell $83, $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_repeat 4, $10
    t_drop $43
    t_cell $10
    t_drop $4D
    t_drop $55
    t_drop $41
    t_cell $26
    t_drop $46
    t_cell $01, $0B
    t_solid_lo
    ; Y-major branch (+$1A)
    t_cell $08
    t_repeat 10, $83
    t_checkpoint $11
    t_repeat 3, $03
    t_solid_hi

beginner_surface_72:
    terrain_row $1C, $80F0
    t_cell $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $02
    t_drop $41
    t_cell $88
    t_drop $46
    t_cell $83, $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_repeat 4, $10
    t_drop $43
    t_cell $10
    t_drop $4D
    t_drop $55
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $A8, $02
    t_solid_lo
    ; Y-major branch (+$1C)
    t_cell $02, $02, $82, $82, $83
    t_repeat 10, $03
    t_solid_hi

beginner_surface_73:
    terrain_row $1D, $80F0
    t_cell $03, $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $02
    t_drop $41
    t_cell $88
    t_drop $46
    t_cell $83, $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_repeat 4, $10
    t_drop $43
    t_cell $10
    t_drop $4D
    t_drop $55
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $A8, $02, $03
    ; Y-major branch (+$1D)
    t_checkpoint $24
    t_repeat 3, $03
    t_clear_cp
    t_repeat 3, $83
    t_solid_lo

beginner_surface_74:
    terrain_row $1F, $80F0
    t_cell $88
    t_drop $46
    t_cell $83, $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_moving $23
    t_cell $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_repeat 4, $10
    t_drop $43
    t_cell $10
    t_drop $4D
    t_drop $55
    t_drop $41
    t_cell $27
    t_drop $45
    t_cell $05, $0C
    ; Y-major branch (+$1F)
    t_cell $88
    t_repeat 3, $08
    t_cell $88, $88, $83
    t_repeat 10, $03

beginner_surface_75:
    terrain_row $1D, $80EC
    t_cell $08, $88
    t_drop $46
    t_cell $83, $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_moving $23
    t_cell $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $03, $83
    t_drop $43
    t_repeat 3, $10
    t_drop $4D
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$1D)
    t_repeat 5, $08
    t_cell $88, $88
    t_drop $41
    t_cell $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_76:
    terrain_row $1C, $80EC
    t_cell $02
    t_drop $41
    t_cell $08, $88
    t_drop $46
    t_cell $83, $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_moving $23
    t_cell $02
    t_drop $41
    t_cell $08
    t_drop $46
    t_cell $03
    t_repeat 4, $83
    t_drop $55
    t_cell $03
    ; Y-major branch (+$1C)
    t_repeat 6, $02
    t_cell $82, $82
    t_drop $41
    t_cell $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_77:
    terrain_row $06, $80F0
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_cell $03
    t_repeat 6, $02
    t_cell $82, $82, $83
    t_checkpoint $12
    t_repeat 3, $03
    t_solid_hi

beginner_surface_78:
    terrain_row $07, $80F0
    t_cell $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 11, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_79:
    terrain_row $07, $80F0
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 12, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_80:
    terrain_row $0A, $80F0
    t_repeat 3, $83
    t_checkpoint $17
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 13, $83
    t_repeat 3, $03
    t_cell $83

beginner_surface_81:
    terrain_row $1D, $80F0
    t_cell $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_82:
    terrain_row $13, $80F0
    t_two_flats
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_83:
    terrain_row $09, $80F0
    t_two_flats
    t_repeat 4, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $03, $03, $03
    t_moving $14
    t_repeat 6, $03
    t_moving $13
    t_repeat 8, $03

beginner_surface_84:
    terrain_row $08, $80F0
    t_repeat 7, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_cell $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_85:
    terrain_row $08, $80F0
    t_repeat 8, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

beginner_surface_86:
    terrain_row $08, $80F0
    t_repeat 9, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_87:
    terrain_row $0A, $80F0
    t_repeat 9, $03
    t_moving $18
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_88:
    terrain_row $08, $80F0
    t_repeat 10, $03
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_two_flats
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_89:
    terrain_row $09, $80F0
    t_repeat 11, $03
    t_moving $18
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 3, $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_90:
    terrain_row $05, $80F0
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $83
    t_checkpoint $19
    t_repeat 3, $03
    t_clear_cp
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_91:
    terrain_row $05, $80F0
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$05)
    t_repeat 5, $03
    t_repeat 3, $83
    t_checkpoint $15
    t_repeat 3, $03
    t_solid_hi

beginner_surface_92:
    terrain_row $05, $80F0
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$05)
    t_repeat 6, $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_93:
    terrain_row $06, $80F0
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 6, $03
    t_repeat 4, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_94:
    terrain_row $07, $80F0
    t_cell $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 11, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_95:
    terrain_row $07, $80F0
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 12, $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_96:
    terrain_row $08, $80F0
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 13, $83
    t_repeat 3, $03
    t_cell $83

beginner_surface_97:
    terrain_row $0E, $80F0
    t_cell $03
    t_drop $43
    t_cell $03, $83, $03
    t_drop $4D
    t_repeat 3, $03
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_cell $03
    t_solid_lo

beginner_surface_98:
    terrain_row $10, $80F0
    t_cell $B7, $B7
    t_drop $43
    t_cell $03, $83, $03
    t_drop $4D
    t_cell $B6, $B6, $B6
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$10)
    t_cell $B7
    t_solid_lo

beginner_surface_99:
    terrain_row $09, $80E8
    t_repeat 4, $03
    t_cell $83
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $03
    t_drop $4D
    t_cell $B7
    t_solid_lo

beginner_surface_100:
    terrain_row $05, $80E8
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $83
    t_repeat 3, $03
    t_solid_hi

beginner_surface_101:
    terrain_row $03, $80F0
    t_cell $83
    t_solid_hi

beginner_surface_103:
    terrain_row $08, $8128
    t_repeat 7, $83
    t_repeat 5, $10
    t_solid_hi
    ; Y-major branch (+$08)
    t_cell $83
    t_solid_hi

beginner_surface_104:
    terrain_row $0C, $8128
    t_repeat 8, $83
    t_cell $10
    t_drop $4D
    t_repeat 3, $10
    t_drop $43
    t_cell $10
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $83
    t_solid_hi

beginner_surface_105:
    terrain_row $0C, $8128
    t_repeat 9, $83
    t_cell $10
    t_drop $4D
    t_repeat 3, $10
    t_drop $43
    t_cell $10
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $83
    t_solid_hi

beginner_surface_106:
    terrain_row $0E, $8140
    t_phase_off
    t_cell $03
    t_checkpoint $1A
    t_repeat 3, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0E)
    t_phase_off
    t_cell $03
    t_solid_hi

beginner_surface_107:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 5, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_two_flats
    t_solid_hi

beginner_surface_108:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 6, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 3, $03
    t_solid_hi

beginner_surface_109:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 7, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 4, $03
    t_solid_hi

beginner_surface_110:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 8, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 5, $03
    t_solid_hi

beginner_surface_111:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 9, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 6, $03
    t_solid_hi

beginner_surface_112:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 10, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 7, $03
    t_solid_hi

beginner_surface_113:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 11, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 8, $03
    t_solid_hi

beginner_surface_114:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 12, $03
    t_cell $02, $02, $07
    t_phase_on
    t_solid_lo
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 9, $03
    t_solid_hi

beginner_surface_115:
    terrain_row $0B, $8140
    t_phase_off
    t_repeat 13, $03
    t_cell $02, $02, $07
    t_phase_on
    t_cell $03
    ; Y-major branch (+$0B)
    t_phase_off
    t_repeat 10, $03
    t_solid_hi

beginner_surface_116:
    terrain_row $0A, $8140
    t_cell $03
    t_phase_off
    t_repeat 13, $03
    t_cell $02, $02, $07
    ; Y-major branch (+$0A)
    t_repeat 4, $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_moving $1B
    t_solid_hi

beginner_surface_117:
    terrain_row $0D, $8140
    t_moving $1C
    t_cell $03
    t_checkpoint $25
    t_phase_off
    t_repeat 13, $03
    t_cell $02, $02
    ; Y-major branch (+$0D)
    t_moving $1C
    t_repeat 4, $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_moving $1B
    t_solid_hi

beginner_surface_118:
    terrain_row $05, $8140
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $83
    t_moving $1C
    t_repeat 4, $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_moving $1B
    t_solid_hi

beginner_surface_119:
    terrain_row $05, $8138
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$05)
    t_two_flats
    t_drop $4D
    t_repeat 11, $03
    t_moving $1B
    t_solid_hi

beginner_surface_120:
    terrain_row $07, $8140
    t_cell $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 3, $1C
    t_repeat 11, $03
    t_moving $1B
    t_solid_hi

beginner_surface_121:
    terrain_row $08, $8140
    t_cell $1C, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 4, $1C
    t_repeat 11, $03
    t_moving $1B
    t_cell $83

beginner_surface_122:
    terrain_row $08, $8140
    t_repeat 3, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 5, $1C
    t_solid_lo

beginner_surface_123:
    terrain_row $08, $8140
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 6, $1C
    t_checkpoint $1C
    t_repeat 3, $03
    t_checkpoint $1D
    t_solid_lo

beginner_surface_124:
    terrain_row $0A, $8138
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 7, $03
    t_solid_hi

beginner_surface_125:
    terrain_row $0B, $8138
    t_cell $83, $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $83
    t_solid_hi

beginner_surface_126:
    terrain_row $0B, $8138
    t_two_flats_hi
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $83
    t_solid_hi

beginner_surface_127:
    terrain_row $08, $8138
    t_repeat 3, $83
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_cell $83
    t_solid_hi

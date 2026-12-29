; Bank 1: Silly terrain and overlapping Ultimate visibility columns.

silly_terrain_rows:  .word silly_surface_00, silly_surface_00, silly_surface_00, silly_surface_00
    .word silly_surface_00, silly_surface_00, silly_surface_00, silly_surface_00
    .word silly_surface_00, silly_surface_00, silly_surface_00, silly_surface_00
    .word silly_surface_12, silly_surface_13, silly_surface_14, silly_surface_15
    .word silly_surface_16, silly_surface_17, silly_surface_18, silly_surface_19
    .word silly_surface_20, silly_surface_21, silly_surface_22, silly_surface_23
    .word silly_surface_24, silly_surface_25, silly_surface_26, silly_surface_27
    .word silly_surface_28, silly_surface_29, silly_surface_30, silly_surface_31
    .word silly_surface_32, silly_surface_33, silly_surface_34, silly_surface_35
    .word silly_surface_36, silly_surface_37, silly_surface_38, silly_surface_39
    .word silly_surface_40, silly_surface_41, silly_surface_42, silly_surface_43
    .word silly_surface_44, silly_surface_45, silly_surface_46, silly_surface_47
    .word silly_surface_48, silly_surface_49, silly_surface_50, silly_surface_51
    .word silly_surface_52, silly_surface_53, silly_surface_54, silly_surface_55
    .word silly_surface_56, silly_surface_57, silly_surface_58, silly_surface_59
    .word silly_surface_60, silly_surface_61, silly_surface_62, silly_surface_63
    .word silly_surface_64, silly_surface_65, silly_surface_66, silly_surface_67
    .word silly_surface_68, silly_surface_69, silly_surface_70, silly_surface_71
    .word silly_surface_72, silly_surface_73, silly_surface_74, silly_surface_75
    .word silly_surface_76, silly_surface_77, silly_surface_78, silly_surface_79
    .word silly_surface_80, silly_surface_81, silly_surface_82, silly_surface_83
    .word silly_surface_84, silly_surface_85, silly_surface_86, silly_surface_87
    .word silly_surface_88, silly_surface_89, silly_surface_90, silly_surface_91
    .word silly_surface_92, silly_surface_93, silly_surface_94, silly_surface_95
    .word silly_surface_96, silly_surface_97, silly_surface_98, silly_surface_99
    .word silly_surface_100, silly_surface_101, silly_surface_102, silly_surface_103
    .word silly_surface_104, silly_surface_105, silly_surface_106, silly_surface_107
    .word silly_surface_108, silly_surface_109, silly_surface_110, silly_surface_111
    .word silly_surface_112, silly_surface_113, silly_surface_114, silly_surface_115
    .word silly_surface_116, silly_surface_117, silly_surface_118, silly_surface_119
    .word silly_surface_120, silly_surface_121, silly_surface_122

silly_surface_00:
    terrain_row $03, $7FFC
    t_solid_lo

silly_surface_12:
    terrain_row $05, $8004
    t_cell $1C
    t_drop $43
    ; Y-major branch (+$05)
    t_repeat 3, $1C
    t_solid_lo

silly_surface_13:
    terrain_row $06, $8004
    t_cell $1C, $1C
    t_drop $43
    ; Y-major branch (+$06)
    t_repeat 4, $1C
    t_solid_lo

silly_surface_14:
    terrain_row $06, $8004
    t_repeat 3, $1C
    t_drop $43
    ; Y-major branch (+$06)
    t_repeat 5, $1C
    t_solid_lo

silly_surface_15:
    terrain_row $06, $8004
    t_repeat 4, $1C
    t_drop $43
    ; Y-major branch (+$06)
    t_repeat 6, $1C
    t_solid_lo

silly_surface_16:
    terrain_row $09, $7FFC
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 7, $03
    t_drop $4D
    t_cell $83
    t_two_flats
    t_solid_hi

silly_surface_17:
    terrain_row $36, $8004
    t_cell $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_solid_lo

silly_surface_18:
    terrain_row $2A, $8004
    t_two_flats_hi
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $03
    t_drop $43
    t_solid_lo

silly_surface_19:
    terrain_row $1E, $8004
    t_repeat 3, $83
    t_drop $43
    t_repeat 5, $03
    t_drop $43
    t_solid_lo

silly_surface_20:
    terrain_row $13, $8004
    t_repeat 5, $83
    t_repeat 4, $03
    t_drop $43
    t_solid_lo

silly_surface_21:
    terrain_row $09, $8004
    t_repeat 6, $83
    t_repeat 4, $03
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$09)
    t_cell $83, $83, $83, $83
    t_repeat 9, $83
    t_two_flats
    t_solid_hi

silly_surface_22:
    terrain_row $0C, $8004
    t_cell $03
    t_repeat 3, $83
    t_drop $42
    t_repeat 3, $10
    t_drop $55
    t_cell $10
    t_solid_lo
    ; Y-major branch (+$0C)
    t_checkpoint $2A
    t_repeat 8, $03
    t_checkpoint $2B
    t_repeat 7, $03
    t_checkpoint $2C
    t_solid_lo

silly_surface_23:
    terrain_row $0D, $8004
    t_two_flats
    t_repeat 3, $83
    t_drop $42
    t_cell $10
    t_drop $4D
    t_cell $10, $10
    t_drop $55
    t_cell $10
    ; Y-major branch (+$0D)
    t_solid_lo

silly_surface_24:
    terrain_row $0D, $8004
    t_repeat 3, $03
    t_drop $42
    t_repeat 4, $03
    t_drop $4D
    t_cell $10, $10
    t_drop $55
    t_cell $10
    ; Y-major branch (+$0D)
    t_solid_lo

silly_surface_25:
    terrain_row $0C, $8004
    t_repeat 5, $03
    t_checkpoint $38
    t_cell $07, $07, $02
    t_two_flats
    t_drop $55
    ; Y-major branch (+$0C)
    t_solid_lo

silly_surface_26:
    terrain_row $0C, $8004
    t_repeat 6, $03
    t_checkpoint $38
    t_cell $07, $07, $02
    t_two_flats
    t_drop $55
    ; Y-major branch (+$0C)
    t_solid_lo

silly_surface_27:
    terrain_row $0A, $8004
    t_repeat 9, $03
    t_drop $51
    t_cell $03
    t_drop $4A
    t_two_flats
    t_drop $55
    ; Y-major branch (+$0A)
    t_solid_lo

silly_surface_28:
    terrain_row $0B, $8004
    t_repeat 10, $03
    t_drop $51
    t_cell $03
    t_drop $4A
    t_two_flats
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$0B)
    t_repeat 6, $03
    t_drop $41
    t_cell $02, $02
    t_drop $45
    t_repeat 3, $03
    t_drop $4D
    t_solid_lo

silly_surface_29:
    terrain_row $10, $8004
    t_checkpoint $34
    t_repeat 3, $03
    t_clear_cp
    t_repeat 8, $03
    t_drop $51
    t_cell $03
    t_drop $4A
    t_two_flats
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$10)
    t_repeat 7, $03
    t_drop $4D
    t_cell $02, $02
    t_drop $44
    t_repeat 3, $03
    t_drop $4D
    t_solid_lo

silly_surface_30:
    terrain_row $11, $8020
    t_repeat 3, $03
    t_drop $42
    t_moving $34
    t_repeat 6, $03
    t_drop $51
    t_repeat 3, $03
    t_drop $4A
    t_two_flats
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$11)
    t_cell $03
    t_drop $42
    t_moving $27
    t_repeat 6, $03
    t_drop $4A
    t_cell $02, $02
    t_drop $49
    t_repeat 3, $03
    t_drop $4D
    t_solid_lo

silly_surface_31:
    terrain_row $12, $8020
    t_repeat 4, $03
    t_drop $42
    t_moving $34
    t_repeat 6, $03
    t_drop $51
    t_cell $03
    t_drop $4A
    t_repeat 4, $03
    t_drop $55
    t_cell $03
    t_solid_lo
    ; Y-major branch (+$12)
    t_two_flats
    t_drop $42
    t_moving $27
    t_repeat 6, $03
    t_drop $47
    t_cell $02, $02
    t_drop $44
    t_solid_lo

silly_surface_32:
    terrain_row $10, $8020
    t_repeat 5, $03
    t_drop $42
    t_moving $34
    t_repeat 6, $03
    t_drop $51
    t_cell $03
    t_drop $4A
    t_checkpoint $37
    t_solid_lo
    ; Y-major branch (+$10)
    t_repeat 3, $03
    t_drop $42
    t_moving $27
    t_repeat 6, $03
    t_drop $48
    t_cell $02, $02
    t_drop $49
    t_moving $29
    t_solid_lo

silly_surface_33:
    terrain_row $11, $8020
    t_repeat 6, $03
    t_drop $42
    t_checkpoint $34
    t_repeat 3, $03
    t_clear_cp
    t_drop $43
    t_repeat 3, $07
    t_two_flats
    t_drop $4A
    t_solid_lo
    ; Y-major branch (+$11)
    t_repeat 4, $03
    t_drop $42
    t_moving $27
    t_repeat 6, $03
    t_drop $4C
    t_cell $02, $02
    t_drop $4B
    t_moving $29
    t_solid_lo

silly_surface_34:
    terrain_row $1F, $8020
    t_repeat 7, $03
    t_repeat 6, $07
    t_checkpoint $36
    t_solid_lo

silly_surface_35:
    terrain_row $14, $8020
    t_repeat 8, $03
    t_repeat 6, $07
    t_checkpoint $36
    t_solid_lo

silly_surface_36:
    terrain_row $07, $8020
    t_repeat 9, $03
    t_drop $55
    t_solid_lo
    ; Y-major branch (+$07)
    t_checkpoint $21
    t_cell $03, $03
    t_repeat 5, $03
    t_drop $42
    t_clear_cp
    t_moving $27
    t_repeat 6, $03
    t_two_flats_hi
    t_moving $29
    t_solid_lo

silly_surface_37:
    terrain_row $09, $8018
    t_two_flats
    t_drop $4D
    t_repeat 8, $03
    t_drop $42
    t_solid_lo
    ; Y-major branch (+$09)
    t_cell $03
    t_repeat 7, $83
    t_drop $42
    t_repeat 3, $03
    t_drop $4D
    t_repeat 4, $03
    t_solid_hi

silly_surface_38:
    terrain_row $0A, $8018
    t_repeat 3, $03
    t_drop $4D
    t_repeat 8, $03
    t_drop $42
    t_solid_lo
    ; Y-major branch (+$0A)
    t_two_flats
    t_repeat 7, $83
    t_drop $42
    t_repeat 3, $03
    t_drop $4D
    t_solid_lo

silly_surface_39:
    terrain_row $0C, $8020
    t_cell $03
    t_drop $45
    t_repeat 3, $03
    t_drop $4A
    t_repeat 8, $03
    t_drop $42
    t_solid_lo
    ; Y-major branch (+$0C)
    t_repeat 10, $03
    t_drop $4F
    t_repeat 3, $03
    t_drop $4D
    t_solid_lo

silly_surface_40:
    terrain_row $07, $8020
    t_repeat 13, $03
    t_drop $42
    t_solid_lo
    ; Y-major branch (+$07)
    t_repeat 11, $03
    t_drop $42
    t_moving $26
    t_solid_lo

silly_surface_41:
    terrain_row $07, $8020
    t_repeat 14, $03
    t_drop $42
    t_solid_lo
    ; Y-major branch (+$07)
    t_repeat 12, $03
    t_drop $42
    t_moving $26
    t_solid_lo

silly_surface_42:
    terrain_row $07, $8020
    t_repeat 15, $03
    t_drop $42
    t_solid_lo
    ; Y-major branch (+$07)
    t_checkpoint $23
    t_repeat 13, $03
    t_clear_cp
    t_drop $42
    t_moving $26
    t_solid_lo

silly_surface_43:
    terrain_row $0D, $8020
    t_repeat 16, $03
    t_drop $42
    t_cell $03

silly_surface_44:
    terrain_row $05, $8020
    t_two_flats_hi
    t_solid_lo
    ; Y-major branch (+$05)
    t_cell $83
    t_repeat 6, $83
    t_drop $48
    t_repeat 5, $01
    t_repeat 3, $03
    t_drop $42
    t_moving $26
    t_solid_lo

silly_surface_45:
    terrain_row $12, $8020
    t_cell $03
    t_drop $43
    t_repeat 3, $03
    t_drop $4D
    t_repeat 5, $03
    t_drop $43
    t_repeat 3, $03
    t_drop $4D
    t_repeat 3, $03
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$12)
    t_checkpoint $22
    t_repeat 16, $03
    t_clear_cp
    t_drop $42
    t_moving $26

silly_surface_46:
    terrain_row $12, $8020
    t_two_flats
    t_drop $43
    t_repeat 3, $03
    t_drop $4D
    t_repeat 5, $03
    t_drop $43
    t_repeat 3, $03
    t_drop $4D
    t_repeat 3, $03
    t_drop $43
    t_cell $03
    ; Y-major branch (+$12)
    t_solid_lo

silly_surface_47:
    terrain_row $14, $8020
    t_repeat 3, $03
    t_drop $43
    t_repeat 3, $03
    t_drop $4D
    t_checkpoint $24
    t_repeat 5, $03
    t_drop $43
    t_repeat 3, $03
    t_drop $4D
    t_checkpoint $25
    t_solid_lo
    ; Y-major branch (+$14)
    t_solid_lo

silly_surface_48:
    terrain_row $09, $8020
    t_repeat 4, $03
    t_drop $41
    t_repeat 5, $08
    t_solid_hi
    ; Y-major branch (+$09)
    t_solid_lo

silly_surface_49:
    terrain_row $0C, $8020
    t_checkpoint $1F
    t_repeat 5, $03
    t_clear_cp
    t_drop $41
    t_repeat 5, $08
    t_solid_hi
    ; Y-major branch (+$0C)
    t_solid_lo

silly_surface_50:
    terrain_row $08, $8020
    t_repeat 8, $03
    t_moving $1C
    t_solid_lo
    ; Y-major branch (+$08)
    t_cell $03
    t_drop $41
    t_cell $02, $02
    t_drop $44
    t_repeat 3, $03
    t_drop $4A
    t_solid_lo

silly_surface_51:
    terrain_row $08, $8020
    t_repeat 9, $03
    t_moving $1C
    t_solid_lo
    ; Y-major branch (+$08)
    t_two_flats
    t_drop $4D
    t_cell $02, $02
    t_drop $49
    t_repeat 3, $03
    t_drop $4A
    t_solid_lo

silly_surface_52:
    terrain_row $08, $8020
    t_repeat 10, $03
    t_moving $1C
    t_solid_lo
    ; Y-major branch (+$08)
    t_repeat 3, $03
    t_drop $4A
    t_cell $02, $02
    t_drop $4B
    t_repeat 3, $03
    t_drop $4A
    t_solid_lo

silly_surface_53:
    terrain_row $06, $8020
    t_repeat 13, $83
    t_solid_lo
    ; Y-major branch (+$06)
    t_cell $83
    t_repeat 3, $03
    t_drop $47
    t_cell $02, $02
    t_drop $44
    t_moving $20
    t_solid_lo

silly_surface_54:
    terrain_row $06, $8020
    t_repeat 14, $83
    t_solid_lo
    ; Y-major branch (+$06)
    t_two_flats_hi
    t_checkpoint $1E
    t_repeat 3, $03
    t_clear_cp
    t_drop $48
    t_cell $02, $02
    t_drop $49
    t_moving $20
    t_solid_lo

silly_surface_55:
    terrain_row $08, $8020
    t_repeat 11, $03
    t_moving $1B
    t_solid_lo
    ; Y-major branch (+$08)
    t_cell $03
    t_drop $47
    t_cell $08, $08
    t_drop $44
    t_repeat 3, $03
    t_two_flats_hi
    t_moving $20
    t_solid_lo

silly_surface_56:
    terrain_row $08, $8020
    t_repeat 12, $03
    t_moving $1B
    t_solid_lo
    ; Y-major branch (+$08)
    t_two_flats
    t_drop $4A
    t_cell $08, $08
    t_drop $45
    t_repeat 3, $03
    t_two_flats_hi
    t_moving $20
    t_solid_lo

silly_surface_57:
    terrain_row $08, $8020
    t_repeat 13, $03
    t_moving $1B
    t_solid_lo
    ; Y-major branch (+$08)
    t_repeat 3, $03
    t_drop $4D
    t_cell $08, $08
    t_drop $43
    t_repeat 3, $03
    t_two_flats_hi
    t_moving $20
    t_solid_lo

silly_surface_58:
    terrain_row $0D, $8040
    t_cell $03
    t_repeat 4, $07
    t_moving $1A
    t_repeat 8, $03
    t_moving $1B
    t_solid_lo
    ; Y-major branch (+$0D)
    t_cell $03
    t_drop $51
    t_repeat 3, $03
    t_drop $41
    t_cell $08, $08
    t_drop $46
    t_repeat 3, $03
    t_two_flats_hi
    t_moving $20
    t_solid_lo

silly_surface_59:
    terrain_row $14, $8040
    t_two_flats
    t_repeat 4, $07
    t_moving $1A
    t_repeat 8, $03
    t_moving $1B
    t_solid_lo

silly_surface_60:
    terrain_row $06, $8040
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_cell $03
    t_two_flats
    t_drop $51
    t_repeat 8, $03
    t_two_flats_hi
    t_checkpoint $20
    t_solid_lo

silly_surface_61:
    terrain_row $06, $8040
    t_cell $83
    t_repeat 3, $03
    ; Y-major branch (+$06)
    t_solid_hi

silly_surface_62:
    terrain_row $08, $8040
    t_two_flats_hi
    t_checkpoint $19
    t_repeat 3, $03
    ; Y-major branch (+$08)
    t_solid_hi

silly_surface_63:
    terrain_row $1D, $8040
    t_repeat 3, $03
    t_moving $18
    t_two_flats
    t_solid_hi

silly_surface_64:
    terrain_row $13, $8040
    t_repeat 4, $03
    t_moving $18
    t_two_flats
    t_solid_hi

silly_surface_65:
    terrain_row $09, $8040
    t_repeat 5, $03
    t_moving $18
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $03, $03
    t_repeat 3, $03
    t_drop $41
    t_cell $05, $05
    t_drop $46
    t_cell $01
    t_solid_hi

silly_surface_66:
    terrain_row $1A, $8040
    t_cell $83
    t_repeat 3, $03
    t_solid_hi

silly_surface_67:
    terrain_row $12, $8040
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

silly_surface_68:
    terrain_row $0A, $8040
    t_repeat 3, $83
    t_checkpoint $16
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $83, $83
    t_repeat 6, $83
    t_checkpoint $17
    t_drop $41
    t_cell $05, $05
    t_drop $46
    t_cell $01
    t_solid_hi

silly_surface_69:
    terrain_row $09, $8040
    t_cell $05, $05
    t_two_flats_hi
    t_repeat 6, $05
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $05
    t_repeat 8, $83
    t_cell $05, $05
    t_drop $46
    t_cell $01
    t_solid_hi

silly_surface_70:
    terrain_row $09, $8040
    t_repeat 3, $01
    t_two_flats_hi
    t_repeat 6, $01
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $01
    t_drop $41
    t_cell $05
    t_repeat 8, $83
    t_cell $05, $05
    t_drop $46
    t_cell $01
    t_solid_hi

silly_surface_71:
    terrain_row $27, $8044
    t_repeat 4, $01
    t_two_flats_hi
    t_repeat 6, $01
    t_solid_hi

silly_surface_72:
    terrain_row $1D, $8044
    t_two_flats_hi
    t_checkpoint $12
    t_repeat 3, $03
    t_clear_cp
    t_repeat 5, $83
    t_repeat 3, $03
    t_solid_hi

silly_surface_73:
    terrain_row $0E, $8044
    t_repeat 3, $83
    t_repeat 3, $03
    t_repeat 5, $83
    t_checkpoint $15
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_cell $83, $83, $01, $01
    t_drop $41
    t_cell $05
    t_repeat 4, $83
    t_two_flats
    t_cell $01, $03
    t_drop $41
    t_cell $05, $05
    t_drop $46
    t_cell $01
    t_solid_hi

silly_surface_74:
    terrain_row $08, $8044
    t_repeat 4, $83
    t_repeat 11, $05
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 3, $83
    t_cell $01, $01
    t_drop $41
    t_cell $05
    t_repeat 4, $83
    t_checkpoint $14
    t_two_flats
    t_solid_hi

silly_surface_75:
    terrain_row $0A, $803C
    t_cell $03
    t_drop $4D
    t_repeat 4, $83
    t_repeat 11, $01
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $03
    t_drop $4D
    t_repeat 3, $03
    t_cell $01, $01
    t_drop $41
    t_cell $05
    t_repeat 4, $83
    t_two_flats
    t_solid_hi

silly_surface_76:
    terrain_row $0B, $80A0
    t_cell $A8
    t_drop $53
    t_cell $03
    t_repeat 4, $83
    t_drop $44
    t_repeat 11, $01
    ; Y-major branch (+$0B)
    t_cell $A8
    t_drop $53
    t_drop $42
    t_cell $03
    t_drop $4D
    t_repeat 3, $03
    t_cell $01, $01
    t_drop $41
    t_cell $05
    t_repeat 4, $83
    t_two_flats
    t_solid_hi

silly_surface_77:
    terrain_row $07, $80A0
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_two_flats
    t_drop $53
    t_drop $42
    t_cell $03
    t_drop $4D
    t_repeat 3, $03
    t_cell $01, $01
    t_drop $41
    t_cell $05
    t_repeat 4, $83
    t_two_flats
    t_solid_hi

silly_surface_78:
    terrain_row $08, $80A0
    t_repeat 3, $03
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 3, $03
    t_drop $53
    t_cell $03
    t_drop $49
    t_repeat 7, $83
    t_cell $05, $05
    t_drop $46
    t_cell $01
    t_two_flats
    t_cell $83

silly_surface_79:
    terrain_row $1E, $80A8
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_two_flats
    t_solid_hi

silly_surface_80:
    terrain_row $14, $80A8
    t_two_flats
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_81:
    terrain_row $0A, $80A8
    t_repeat 3, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $03, $03, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_two_flats
    t_drop $49
    t_repeat 7, $83
    t_cell $05, $05
    t_drop $46
    t_cell $01
    t_solid_lo

silly_surface_82:
    terrain_row $0A, $80A8
    t_repeat 4, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_two_flats
    t_drop $43
    t_cell $03
    t_drop $4D
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_drop $51
    t_cell $03
    t_drop $4D
    t_repeat 8, $03
    t_checkpoint $13
    t_drop $41
    t_cell $05, $05

silly_surface_83:
    terrain_row $0E, $80A8
    t_repeat 3, $03
    t_cell $02, $02
    t_two_flats
    t_drop $53
    t_cell $03
    t_repeat 8, $93
    t_drop $41
    t_cell $05
    ; Y-major branch (+$0E)
    t_repeat 5, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_drop $51
    t_cell $03
    t_drop $4D
    t_repeat 8, $03
    t_checkpoint $13
    t_drop $41
    t_cell $05

silly_surface_84:
    terrain_row $0B, $80A8
    t_repeat 4, $03
    t_cell $02, $02
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 6, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_drop $51
    t_cell $03
    t_drop $4D
    t_solid_lo

silly_surface_85:
    terrain_row $03, $80A8
    t_repeat 7, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_86:
    terrain_row $0A, $80A8
    t_repeat 8, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 5, $03
    t_drop $43
    t_two_flats
    t_drop $4D
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_87:
    terrain_row $0F, $80A8
    t_repeat 4, $03
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0F)
    t_two_flats
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 3, $03
    t_drop $43
    t_two_flats
    t_drop $4D
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_88:
    terrain_row $0F, $80A8
    t_repeat 5, $03
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0F)
    t_repeat 10, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_89:
    terrain_row $0F, $80A8
    t_two_flats
    t_drop $43
    t_repeat 5, $03
    t_drop $4D
    t_repeat 4, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0F)
    t_repeat 11, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_90:
    terrain_row $03, $80A8
    t_repeat 12, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_91:
    terrain_row $03, $80A8
    t_repeat 13, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_92:
    terrain_row $03, $80A8
    t_repeat 14, $03
    t_drop $43
    t_two_flats
    t_drop $53
    t_cell $03
    t_solid_hi

silly_surface_93:
    terrain_row $17, $80A0
    t_cell $03
    t_moving $0D
    t_repeat 7, $03
    t_moving $0E
    t_solid_lo

silly_surface_94:
    terrain_row $0B, $80A0
    t_two_flats
    t_moving $0D
    t_repeat 7, $03
    t_moving $0E
    t_solid_lo
    ; Y-major branch (+$0B)
    t_cell $03, $03
    t_moving $0C
    t_repeat 7, $03
    t_moving $0F
    t_solid_lo

silly_surface_95:
    terrain_row $0A, $80A8
    t_cell $80, $01, $01
    t_drop $46
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0A)
    t_cell $80, $02, $02
    t_drop $46
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_96:
    terrain_row $0B, $80B0
    t_cell $80, $80, $01, $01
    t_drop $43
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0B)
    t_cell $80, $80, $02, $02
    t_drop $43
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_97:
    terrain_row $0D, $80B0
    t_cell $03, $02, $02
    t_moving $0A
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0D)
    t_cell $03, $01, $01
    t_moving $0B
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_98:
    terrain_row $0D, $80B0
    t_two_flats
    t_cell $02, $02
    t_moving $0A
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0D)
    t_two_flats
    t_cell $01, $01
    t_moving $0B
    t_cell $03
    t_drop $43
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_99:
    terrain_row $0F, $80B8
    t_cell $80
    t_checkpoint $09
    t_cell $01, $01
    t_clear_cp
    t_repeat 4, $83
    t_drop $49
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0F)
    t_cell $80
    t_checkpoint $08
    t_cell $02, $02
    t_clear_cp
    t_repeat 4, $83
    t_drop $49
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_100:
    terrain_row $0D, $80C0
    t_cell $80, $80, $01, $01
    t_repeat 4, $83
    t_drop $4B
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0D)
    t_cell $80, $80, $02, $02
    t_repeat 4, $83
    t_drop $4B
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_101:
    terrain_row $0D, $80C8
    t_repeat 3, $80
    t_cell $01, $01
    t_repeat 4, $83
    t_drop $42
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0D)
    t_repeat 3, $80
    t_cell $02, $02
    t_repeat 4, $83
    t_drop $42
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_102:
    terrain_row $0D, $80D0
    t_repeat 4, $80
    t_cell $01, $01
    t_repeat 4, $83
    t_drop $51
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0D)
    t_repeat 4, $80
    t_cell $02, $02
    t_repeat 4, $83
    t_drop $51
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_103:
    terrain_row $0C, $80D0
    t_cell $03
    t_repeat 4, $02
    t_repeat 6, $03
    t_drop $51
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0C)
    t_cell $03
    t_repeat 4, $01
    t_repeat 6, $03
    t_drop $51
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_104:
    terrain_row $0F, $80D0
    t_two_flats
    t_repeat 4, $02
    t_checkpoint $06
    t_repeat 6, $03
    t_clear_cp
    t_drop $51
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0F)
    t_two_flats
    t_repeat 4, $01
    t_checkpoint $07
    t_repeat 6, $03
    t_clear_cp
    t_drop $51
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_105:
    terrain_row $11, $80E8
    t_cell $03
    t_drop $49
    t_checkpoint $04
    t_cell $01, $01
    t_drop $48
    t_clear_cp
    t_repeat 10, $03
    t_drop $53
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$11)
    t_cell $03
    t_drop $49
    t_checkpoint $05
    t_cell $02, $02
    t_drop $48
    t_clear_cp
    t_repeat 10, $03
    t_drop $53
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_106:
    terrain_row $0E, $80E8
    t_two_flats
    t_drop $44
    t_cell $01, $01
    t_drop $47
    t_repeat 10, $03
    t_drop $53
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0E)
    t_two_flats
    t_drop $44
    t_cell $02, $02
    t_drop $47
    t_repeat 10, $03
    t_drop $53
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_107:
    terrain_row $0F, $80E8
    t_cell $83
    t_two_flats
    t_drop $45
    t_cell $01, $01
    t_drop $4A
    t_repeat 10, $03
    t_drop $53
    t_two_flats
    t_drop $43
    t_solid_lo
    ; Y-major branch (+$0F)
    t_cell $83
    t_two_flats
    t_drop $45
    t_cell $02, $02
    t_drop $4A
    t_repeat 10, $03
    t_drop $53
    t_two_flats
    t_drop $43
    t_solid_lo

silly_surface_108:
    terrain_row $0D, $80E8
    t_two_flats_hi
    t_two_flats
    t_drop $43
    t_cell $01, $01
    t_drop $4D
    t_repeat 10, $03
    t_drop $53
    t_cell $03
    ; Y-major branch (+$0D)
    t_two_flats_hi
    t_two_flats
    t_drop $43
    t_cell $02, $02
    t_drop $4D
    t_repeat 10, $03
    t_drop $53
    t_cell $03

silly_surface_109:
    terrain_row $0B, $80E8
    t_repeat 3, $83
    t_two_flats
    t_drop $46
    t_cell $01, $01
    t_drop $41
    t_solid_lo
    ; Y-major branch (+$0B)
    t_repeat 3, $83
    t_two_flats
    t_drop $46
    t_cell $02, $02
    t_drop $41
    t_solid_lo

silly_surface_110:
    terrain_row $09, $80E8
    t_repeat 4, $83
    t_two_flats
    t_cell $01, $01
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 4, $83
    t_two_flats
    t_cell $02, $02
    t_solid_lo

silly_surface_111:
    terrain_row $03, $80E8
    t_cell $03
    t_repeat 4, $83
    t_solid_lo

silly_surface_112:
    terrain_row $03, $80E8
    t_two_flats
    t_repeat 4, $83
    t_solid_lo

silly_surface_113:
    terrain_row $08, $80E8
    t_repeat 6, $03
    t_moving $03
    t_solid_lo
    ; Y-major branch (+$08)
    t_repeat 6, $03
    t_moving $02
    t_solid_lo

silly_surface_114:
    terrain_row $08, $80E8
    t_repeat 7, $03
    t_moving $03
    t_solid_lo
    ; Y-major branch (+$08)
    t_repeat 7, $03
    t_moving $02
    t_solid_lo

silly_surface_115:
    terrain_row $03, $80E8
    t_repeat 5, $03
    t_repeat 4, $83
    t_solid_lo

silly_surface_116:
    terrain_row $03, $80E8
    t_repeat 6, $03
    t_repeat 4, $83
    t_solid_lo

silly_surface_117:
    terrain_row $03, $80E8
    t_repeat 11, $83
    t_solid_lo

silly_surface_118:
    terrain_row $03, $80E8
    t_repeat 12, $83
    t_solid_lo

silly_surface_119:
    terrain_row $03, $80E8
    t_repeat 13, $83
    t_solid_lo

silly_surface_120:
    terrain_row $03, $80E8
    t_repeat 14, $83
    t_solid_lo

silly_surface_121:
    terrain_row $03, $80E8
    t_repeat 15, $83
    t_solid_lo

silly_surface_122:
    terrain_row $03, $80E8
    t_repeat 16, $83
    t_cell $03

visibility_column_160:
    vis_direct_x $2F,   0, $07
    vis_direct_x $43,   0, $1B
    vis_direct_x $45,   0, $1D
    vis_direct_y $49,   2, $32
    vis_direct_x $56,   0, $2A
    vis_direct_x $5B,   0, $2F
    vis_span_x   $7A,  90, $09, $4C
    vis_span_y   $7B,  92, VIS_COND_ALWAYS | $05, $5C
    vis_end

visibility_column_161:
    vis_direct_x $2F,   1, $07
    vis_direct_x $43,   1, $1B
    vis_direct_x $45,   1, $1D
    vis_direct_y $49,   3, $32
    vis_direct_x $56,   1, $2A
    vis_direct_x $5B,   1, $2F
    vis_span_x   $7A,  91, $09, $4C
    vis_span_y   $7B,  93, VIS_COND_ALWAYS | $05, $5C
    vis_span_y   $7F,  26, VIS_COND_ALWAYS | $06, $5F
    vis_end

visibility_column_162:
    vis_direct_x $2E,   0, $07
    vis_direct_x $42,   0, $1B
    vis_direct_x $47,  26, $1D
    vis_direct_y $4A,   2, $32
    vis_direct_x $55,   0, $2A
    vis_direct_y $5A,  43, $3B
    vis_direct_x $5D,  26, $2F
    vis_span_x   $79,  90, $09, $4C
    vis_span_y   $7B,  43, VIS_COND_ALWAYS | $09, $5C
    vis_span_y   $7C,  92, VIS_COND_ALWAYS | $05, $5C
    vis_span_y   $7F,  92, VIS_COND_ALWAYS | $06, $5F
    vis_end

visibility_column_163:
    vis_direct_x $2E,   1, $07
    vis_direct_x $42,   1, $1B
    vis_direct_y $46,  26, $29
    vis_direct_y $4A,   3, $32
    vis_span_y   $51,  26, VIS_COND_ALWAYS, $33
    vis_direct_y $55,   3, $38
    vis_direct_y $59,   3, $3B
    vis_direct_y $5E,  26, $3D
    vis_span_x   $79,  91, $08, $4C
    vis_span_y   $79,  93, VIS_COND_ALWAYS | $04, $59
    vis_span_y   $7C,  93, VIS_COND_ALWAYS, $5C
    vis_span_y   $7F,  93, VIS_COND_ALWAYS | $06, $5F
    vis_span_x   $81,  91, VIS_COND_ALWAYS | $02, $54
    vis_end

visibility_column_164:
    vis_direct_x $2D,   0, $07
    vis_direct_x $41,   0, $1B
    vis_direct_y $44,   2, $29
    vis_direct_x $4A,   0, $24
    vis_span_y   $4F,  18, VIS_COND_ALWAYS, $33
    vis_direct_y $56,   2, $37
    vis_direct_y $5A,   2, $3B
    vis_direct_y $5C,   2, $3D
    vis_span_x   $78,  90, $08, $4C
    vis_span_y   $7A,  92, VIS_COND_ALWAYS | $04, $59
    vis_span_y   $7D,  92, VIS_COND_ALWAYS, $5C
    vis_span_y   $80,  92, VIS_COND_ALWAYS | $06, $5F
    vis_span_x   $80,  90, VIS_COND_ALWAYS | $02, $54
    vis_end

visibility_column_165:
    vis_direct_x $2D,   1, $07
    vis_direct_x $41,   1, $1B
    vis_direct_y $44,   3, $29
    vis_direct_x $4A,   1, $24
    vis_span_y   $52,  17, VIS_COND_ALWAYS, $33
    vis_direct_y $56,   3, $37
    vis_direct_y $5A,   3, $3B
    vis_direct_y $5C,   3, $3D
    vis_direct_x $6E,  44, $3F
    vis_span_x   $78,  91, $08, $4C
    vis_span_y   $7A,  93, VIS_COND_ALWAYS | $04, $59
    vis_span_x   $80,  91, VIS_COND_ALWAYS | $07, $54
    vis_end

visibility_column_166:
    vis_direct_x $2C,   0, $07
    vis_direct_x $40,   0, $1B
    vis_direct_y $45,   2, $29
    vis_direct_x $49,   0, $24
    vis_span_y   $52,  18, VIS_COND_ALWAYS, $33
    vis_direct_y $57,   2, $37
    vis_direct_y $5D,   2, $3D
    vis_direct_x $6B,  60, $3F
    vis_span_x   $77,  90, $08, $4C
    vis_direct_x $79,   1, $4C
    vis_span_x   $7F,  90, VIS_COND_ALWAYS | $07, $54
    vis_end

visibility_column_167:
    vis_direct_x $2C,   1, $07
    vis_direct_x $40,   1, $1B
    vis_direct_y $45,   3, $29
    vis_direct_x $49,   1, $24
    vis_direct_x $57,   1, $2E
    vis_direct_y $5D,   3, $3D
    vis_direct_x $68,   1, $3F
    vis_span_x   $77,  91, $07, $4C
    vis_span_y   $77,  93, VIS_COND_ALWAYS | $03, $55
    vis_span_x   $7F,  91, VIS_COND_ALWAYS | $08, $54
    vis_span_y   $7F,  93, VIS_COND_ALWAYS | $04, $5D
    vis_span_x   $83,  91, VIS_COND_ALWAYS | $06, $58
    vis_end

visibility_column_168:
    vis_direct_x $2B,   0, $07
    vis_direct_x $3D,   0, $19
    vis_direct_x $3F,   0, $1B
    vis_direct_y $46,   2, $29
    vis_direct_x $4B,  26, $24
    vis_direct_x $56,   0, $2E
    vis_direct_y $5E,   2, $3D
    vis_direct_x $67,   0, $3F
    vis_span_x   $76,  90, $07, $4C
    vis_span_y   $78,  92, VIS_COND_ALWAYS | $03, $55
    vis_span_x   $7E,  90, VIS_COND_ALWAYS | $08, $54
    vis_span_y   $80,  92, VIS_COND_ALWAYS | $04, $5D
    vis_span_x   $82,  90, VIS_COND_ALWAYS | $06, $58
    vis_end

visibility_column_169:
    vis_direct_x $2B,   1, $07
    vis_direct_x $3D,   1, $19
    vis_direct_x $3F,   1, $1B
    vis_direct_y $46,   3, $29
    vis_direct_x $57,  43, $2E
    vis_direct_y $5E,  55, $3D
    vis_direct_x $67,   1, $3F
    vis_span_x   $76,  91, $07, $4C
    vis_span_y   $78,  93, VIS_COND_ALWAYS | $03, $55
    vis_span_y   $7E,  93, VIS_COND_ALWAYS | $08, $5B
    vis_span_x   $82,  91, VIS_COND_ALWAYS | $09, $58
    vis_span_y   $82,  93, VIS_COND_ALWAYS | $06, $5F
    vis_span_x   $86,  91, VIS_COND_ALWAYS | $07, $5C
    vis_end

visibility_column_170:
    vis_direct_x $2A,   0, $07
    vis_span_x   $2E,  27, VIS_COND_ALWAYS, $0D
    vis_direct_x $3A,   0, $17
    vis_direct_x $3C,   0, $19
    vis_direct_x $41,  26, $1B
    vis_direct_x $45,  60, $1F
    vis_direct_y $47,   2, $29
    vis_direct_y $5E,  55, $3D
    vis_direct_x $66,   0, $3F
    vis_span_x   $75,  90, $07, $4C
    vis_direct_x $77,   1, $4C
    vis_span_x   $7A,  90, VIS_COND_ALWAYS, $51
    vis_span_y   $7F,  92, VIS_COND_ALWAYS | $08, $5B
    vis_span_x   $81,  90, VIS_COND_ALWAYS | $09, $58
    vis_span_y   $83,  92, VIS_COND_ALWAYS | $06, $5F
    vis_span_x   $85,  90, VIS_COND_ALWAYS | $07, $5C
    vis_end

visibility_column_171:
    vis_direct_x $2A,   1, $08
    vis_span_x   $2D,   6, VIS_COND_ALWAYS, $0D
    vis_direct_x $3A,   1, $17
    vis_direct_x $3C,   1, $19
    vis_direct_y $40,  26, $1F
    vis_direct_x $45,  61, $1F
    vis_direct_y $47,   3, $29
    vis_direct_y $5F,  22, $3D
    vis_direct_x $66,   1, $3F
    vis_span_x   $75,  91, $06, $4C
    vis_span_y   $75,  93, VIS_COND_ALWAYS | $02, $51
    vis_span_x   $7A,  91, VIS_COND_ALWAYS, $51
    vis_span_y   $7F,  93, VIS_COND_ALWAYS | $08, $5B
    vis_span_x   $81,  91, VIS_COND_ALWAYS | $09, $58
    vis_span_y   $83,  93, VIS_COND_ALWAYS | $06, $5F
    vis_span_x   $84,  43, VIS_COND_ALWAYS | $04, $5C
    vis_span_x   $84,  43, VIS_COND_ALWAYS | $05, $5C
    vis_span_x   $85,  91, VIS_COND_ALWAYS | $02, $5C
    vis_span_x   $87,  91, VIS_COND_ALWAYS | $03, $5E
    vis_end

visibility_column_172:
    vis_direct_y $2A,   2, $0C
    vis_span_y   $2D,  19, VIS_COND_ALWAYS, $11
    vis_direct_x $39,   0, $17
    vis_direct_x $3E,  26, $19
    vis_direct_y $3E,   2, $1F
    vis_direct_x $41,   0, $1F
    vis_direct_y $48,   2, $29
    vis_direct_y $60,  22, $3D
    vis_direct_x $65,   0, $3F
    vis_direct_x $72,  60, $49
    vis_span_x   $74,  90, $06, $4C
    vis_span_y   $76,  92, VIS_COND_ALWAYS | $02, $51
    vis_span_x   $79,  90, VIS_COND_ALWAYS, $51
    vis_span_y   $80,  92, VIS_COND_ALWAYS | $08, $5B
    vis_span_x   $80,  90, VIS_COND_ALWAYS | $09, $58
    vis_span_y   $84,  92, VIS_COND_ALWAYS | $06, $5F
    vis_span_x   $84,  90, VIS_COND_ALWAYS | $07, $5C
    vis_span_y   $85,  43, VIS_COND_ALWAYS | $02, $61
    vis_span_y   $85,  43, VIS_COND_ALWAYS | $05, $61
    vis_span_x   $86,  90, VIS_COND_ALWAYS | $03, $5E
    vis_end

visibility_column_173:
    vis_direct_y $2A,   3, $0B
    vis_span_y   $2E,  28, VIS_COND_ALWAYS, $11
    vis_direct_x $39,   1, $17
    vis_direct_y $3E,   3, $1F
    vis_direct_x $41,   1, $1F
    vis_direct_y $45,  26, $23
    vis_direct_y $48,   3, $29
    vis_direct_y $4C,  26, $2A
    vis_direct_y $60,   3, $3D
    vis_direct_x $65,   1, $3F
    vis_span_x   $6B,  38, VIS_COND_ALWAYS, $46
    vis_span_y   $6B,  38, VIS_COND_ALWAYS, $48
    vis_direct_x $72,  61, $49
    vis_span_x   $74,  91, $06, $4C
    vis_span_y   $76,  93, VIS_COND_ALWAYS | $02, $51
    vis_span_x   $79,  91, VIS_COND_ALWAYS, $51
    vis_span_y   $80,  93, VIS_COND_ALWAYS | $09, $5B
    vis_span_y   $84,  93, VIS_COND_ALWAYS | $07, $5F
    vis_span_y   $86,  93, VIS_COND_ALWAYS | $08, $61
    vis_end

visibility_column_174:
    vis_direct_y $2B,   2, $0B
    vis_span_y   $2E,  19, VIS_COND_ALWAYS, $11
    vis_direct_x $38,   0, $17
    vis_span_x   $38,  89, VIS_COND_ALWAYS, $19
    vis_span_x   $38,  52, VIS_COND_ALWAYS, $1B
    vis_direct_x $40,   0, $1F
    vis_direct_y $43,   2, $23
    vis_direct_y $49,   2, $29
    vis_direct_y $4C,  36, $2A
    vis_direct_y $61,   2, $3D
    vis_direct_x $64,   0, $3F
    vis_span_x   $6B,  37, VIS_COND_ALWAYS, $46
    vis_span_y   $6B,  37, VIS_COND_ALWAYS, $48
    vis_direct_x $6E,   0, $49
    vis_span_x   $73,  90, $06, $4C
    vis_span_x   $75,   1, $02, $4C
    vis_span_x   $78,  90, VIS_COND_ALWAYS | $06, $51
    vis_span_y   $79,  92, VIS_COND_ALWAYS | $02, $53
    vis_span_y   $81,  92, VIS_COND_ALWAYS | $09, $5B
    vis_span_y   $85,  92, VIS_COND_ALWAYS | $07, $5F
    vis_span_y   $87,  92, VIS_COND_ALWAYS | $08, $61
    vis_span_x   $88,  90, VIS_COND_ALWAYS | $04, $61
    vis_end

visibility_column_175:
    vis_direct_x $2B,   1, $0A
    vis_span_y   $2F,  28, VIS_COND_ALWAYS, $11
    vis_direct_x $38,   1, $18
    vis_span_x   $38,  87, VIS_COND_ALWAYS, $19
    vis_span_x   $38,  51, VIS_COND_ALWAYS, $1B
    vis_direct_x $40,   1, $20
    vis_direct_y $43,   3, $23
    vis_direct_y $4D,  35, $2A
    vis_direct_x $5E,  44, $34
    vis_direct_y $61,   3, $3D
    vis_direct_x $64,   1, $3F
    vis_span_x   $67,  38, VIS_COND_ALWAYS, $43
    vis_span_y   $67,  38, VIS_COND_ALWAYS, $43
    vis_direct_x $6F,  43, $49
    vis_span_x   $72,  43, $06, $4C
    vis_span_x   $77,  26, $02, $4C
    vis_span_x   $78,  91, VIS_COND_ALWAYS | $06, $51
    vis_span_y   $79,  93, VIS_COND_ALWAYS | $02, $53
    vis_span_y   $87,  93, VIS_COND_ALWAYS | $08, $61
    vis_span_x   $88,  91, VIS_COND_ALWAYS | $04, $61
    vis_end

visibility_column_176:
    vis_direct_x $29,   0, $09
    vis_direct_x $2A,   0, $0A
    vis_direct_y $2D,  43, $0B
    vis_span_y   $2F,  19, VIS_COND_ALWAYS, $11
    vis_direct_y $38,   2, $18
    vis_span_x   $38,  88, VIS_COND_ALWAYS, $19
    vis_span_x   $3A,  26, VIS_COND_SURFACE, $1B
    vis_direct_y $40,   2, $20
    vis_direct_y $44,   2, $23
    vis_direct_y $4F,   2, $2A
    vis_direct_x $5B,  60, $34
    vis_direct_y $62,   2, $3D
    vis_direct_x $66,  26, $3F
    vis_span_x   $67,  37, VIS_COND_ALWAYS, $43
    vis_span_y   $67,  37, VIS_COND_ALWAYS, $43
    vis_span_x   $77,  90, VIS_COND_ALWAYS | $06, $51
    vis_span_y   $7A,  92, VIS_COND_ALWAYS, $53
    vis_span_x   $87,  90, VIS_COND_ALWAYS, $61
    vis_end

visibility_column_177:
    vis_direct_x $29,   1, $09
    vis_direct_x $2B,  43, $0B
    vis_direct_y $2C,   3, $0B
    vis_span_y   $30,  28, VIS_COND_ALWAYS, $11
    vis_direct_y $38,   3, $17
    vis_span_x   $3A,  26, VIS_COND_SURFACE, $1B
    vis_direct_y $40,   3, $1F
    vis_direct_y $44,   3, $23
    vis_direct_y $4F,   3, $2A
    vis_direct_y $55,  26, $2D
    vis_direct_x $58,   1, $34
    vis_direct_y $62,   3, $3D
    vis_span_x   $77,  91, VIS_COND_ALWAYS | $06, $51
    vis_span_y   $7A,  93, VIS_COND_ALWAYS, $53
    vis_span_x   $87,  91, VIS_COND_ALWAYS, $61
    vis_end

visibility_column_178:
    vis_direct_x $28,   0, $09
    vis_direct_y $2D,   2, $0B
    vis_span_y   $30,  19, VIS_COND_ALWAYS, $11
    vis_direct_x $36,   0, $17
    vis_direct_y $39,   2, $17
    vis_direct_x $3E,   0, $1F
    vis_direct_x $40,   0, $21
    vis_direct_y $45,   2, $23
    vis_direct_y $50,   2, $2A
    vis_direct_y $55,  92, $2D
    vis_direct_x $57,   0, $34
    vis_direct_x $62,   0, $3F
    vis_span_y   $77,  92, VIS_COND_ALWAYS | $06, $4F
    vis_span_x   $78,  90, VIS_COND_ALWAYS | $02, $53
    vis_span_y   $7B,  92, VIS_COND_ALWAYS, $53
    vis_span_x   $86,  15, VIS_COND_ALWAYS | $09, $61
    vis_span_y   $87,  92, VIS_COND_ALWAYS | $05, $5F
    vis_end

visibility_column_179:
    vis_direct_x $28,   1, $0A
    vis_direct_y $2D,   3, $0B
    vis_span_y   $31,  28, VIS_COND_ALWAYS, $11
    vis_direct_x $36,   1, $17
    vis_span_y   $39,  26, VIS_COND_ALWAYS, $14
    vis_direct_y $39,   3, $17
    vis_direct_x $3E,   1, $1F
    vis_direct_x $40,   1, $21
    vis_direct_y $45,   3, $23
    vis_direct_y $55,  93, $2D
    vis_direct_y $56,  50, $2A
    vis_direct_x $57,   1, $34
    vis_direct_x $62,   1, $3F
    vis_direct_y $66,  26, $3D
    vis_span_y   $77,  93, VIS_COND_ALWAYS | $06, $4F
    vis_span_x   $78,  91, VIS_COND_ALWAYS | $02, $53
    vis_span_y   $7B,  93, VIS_COND_ALWAYS, $53
    vis_span_x   $85,  15, VIS_COND_ALWAYS | $09, $61
    vis_span_y   $87,  93, VIS_COND_ALWAYS | $05, $5F
    vis_end

visibility_column_180:
    vis_direct_y $28,   2, $06
    vis_direct_y $2E,   2, $0B
    vis_direct_x $35,   0, $17
    vis_span_y   $36,  28, VIS_COND_ALWAYS, $14
    vis_direct_y $3C,  36, $17
    vis_direct_x $3D,   0, $1F
    vis_direct_x $42,  26, $21
    vis_direct_y $46,   2, $23
    vis_direct_y $53,  92, $2A
    vis_direct_x $56,   0, $34
    vis_direct_x $61,   0, $3F
    vis_direct_y $64,   2, $3D
    vis_direct_y $6F,  43, $47
    vis_span_y   $78,  92, VIS_COND_ALWAYS | $09, $4F
    vis_span_y   $7C,  92, VIS_COND_ALWAYS, $53
    vis_span_x   $84,  15, VIS_COND_ALWAYS | $09, $61
    vis_span_y   $87,  43, VIS_COND_ALWAYS | $09, $5F
    vis_span_y   $88,  92, VIS_COND_ALWAYS | $05, $5F
    vis_end

visibility_column_181:
    vis_direct_y $28,   3, $05
    vis_direct_x $2E,   1, $10
    vis_direct_x $35,   1, $17
    vis_span_y   $36,  19, VIS_COND_ALWAYS, $14
    vis_span_y   $38,  43, VIS_COND_ALWAYS, $12
    vis_direct_y $3D,  35, $17
    vis_direct_x $3D,   1, $1F
    vis_direct_y $46,   3, $23
    vis_direct_x $56,   1, $34
    vis_direct_x $61,   1, $3F
    vis_direct_y $64,   3, $3D
    vis_span_x   $67,  38, VIS_COND_ALWAYS, $46
    vis_span_y   $67,  38, VIS_COND_ALWAYS, $40
    vis_span_x   $6B,  38, VIS_COND_ALWAYS, $4A
    vis_span_y   $6B,  38, VIS_COND_ALWAYS, $44
    vis_direct_y $6E,   3, $47
    vis_span_y   $78,  93, VIS_COND_ALWAYS | $09, $4F
    vis_span_x   $7A,  91, VIS_COND_ALWAYS | $05, $56
    vis_span_y   $7C,  93, VIS_COND_ALWAYS, $53
    vis_span_x   $84,  26, VIS_COND_ALWAYS | $06, $61
    vis_span_y   $84,  92, VIS_COND_ALWAYS | $02, $5C
    vis_span_y   $88,  93, VIS_COND_ALWAYS, $5F
    vis_end

visibility_column_182:
    vis_direct_y $2B,  36, $05
    vis_direct_x $2C,   0, $10
    vis_direct_x $2D,   0, $10
    vis_direct_y $30,  43, $0B
    vis_direct_x $34,   0, $17
    vis_span_y   $36,   3, VIS_COND_ALWAYS, $12
    vis_span_y   $37,  28, VIS_COND_ALWAYS, $14
    vis_direct_x $3C,   0, $1F
    vis_span_x   $3C,  89, VIS_COND_ALWAYS, $21
    vis_span_x   $3C,  52, VIS_COND_ALWAYS, $23
    vis_direct_x $44,   0, $27
    vis_direct_x $46,   0, $29
    vis_direct_x $50,  60, $30
    vis_direct_x $52,   0, $31
    vis_direct_x $53,   0, $32
    vis_direct_x $54,   0, $33
    vis_direct_x $55,   0, $34
    vis_direct_y $5A,  43, $31
    vis_direct_x $60,   0, $3F
    vis_direct_y $65,   2, $3D
    vis_span_x   $67,  37, VIS_COND_ALWAYS, $46
    vis_span_y   $67,  37, VIS_COND_ALWAYS, $40
    vis_span_x   $6B,  37, VIS_COND_ALWAYS, $4A
    vis_span_y   $6B,  37, VIS_COND_ALWAYS, $44
    vis_direct_y $71,  36, $47
    vis_span_y   $79,  92, VIS_COND_ALWAYS | $09, $4F
    vis_span_x   $79,  90, VIS_COND_ALWAYS | $05, $56
    vis_span_y   $7D,  92, VIS_COND_ALWAYS, $53
    vis_span_x   $84,  26, VIS_COND_ALWAYS | $06, $61
    vis_span_y   $84,  93, VIS_COND_ALWAYS | $02, $5C
    vis_end

visibility_column_183:
    vis_direct_y $2C,  35, $05
    vis_direct_x $2C,   1, $10
    vis_direct_x $2E,  43, $10
    vis_direct_y $2F,   3, $0B
    vis_direct_x $34,   1, $18
    vis_span_y   $37,   2, VIS_COND_ALWAYS, $12
    vis_span_y   $37,  19, VIS_COND_ALWAYS, $14
    vis_direct_x $3C,   1, $20
    vis_span_x   $3C,  87, VIS_COND_ALWAYS, $21
    vis_span_x   $3C,  51, VIS_COND_ALWAYS, $23
    vis_direct_x $44,   1, $28
    vis_direct_x $46,   1, $29
    vis_direct_x $50,  61, $30
    vis_direct_x $53,  43, $31
    vis_direct_x $54,  43, $32
    vis_direct_x $55,  43, $33
    vis_direct_x $56,  43, $34
    vis_direct_y $59,   3, $31
    vis_direct_x $60,   1, $3F
    vis_direct_y $65,   3, $3D
    vis_direct_y $72,  35, $47
    vis_span_y   $79,  93, VIS_COND_ALWAYS | $08, $4F
    vis_span_y   $7D,  93, VIS_COND_ALWAYS, $53
    vis_span_x   $84,  26, VIS_COND_ALWAYS | $06, $61
    vis_span_y   $85,  92, VIS_COND_ALWAYS | $02, $5C
    vis_end

visibility_column_184:
    vis_direct_x $2B,   0, $10
    vis_direct_y $32,  36, $0B
    vis_direct_y $34,   2, $10
    vis_span_x   $38,   1, VIS_COND_ALWAYS, $1B
    vis_span_x   $37,   6, VIS_COND_ALWAYS, $1C
    vis_direct_y $3C,   2, $18
    vis_span_x   $3C,  88, VIS_COND_ALWAYS, $21
    vis_span_x   $3E,  26, VIS_COND_SURFACE, $23
    vis_direct_y $44,   2, $20
    vis_direct_x $48,  26, $29
    vis_direct_x $4C,   0, $30
    vis_direct_y $5A,   2, $31
    vis_direct_x $5F,   0, $3F
    vis_direct_y $66,   2, $3D
    vis_direct_y $73,   3, $47
    vis_span_y   $7A,  92, VIS_COND_ALWAYS | $08, $4F
    vis_span_x   $7B,  90, VIS_COND_ALWAYS | $04, $59
    vis_span_x   $83,  90, VIS_COND_ALWAYS | $07, $61
    vis_span_y   $84,  92, VIS_COND_ALWAYS | $03, $59
    vis_end

visibility_column_185:
    vis_direct_x $2B,   1, $11
    vis_direct_y $33,  35, $0B
    vis_direct_y $34,   3, $0F
    vis_span_x   $37,   0, VIS_COND_ALWAYS, $1B
    vis_span_x   $37,  27, VIS_COND_ALWAYS, $1C
    vis_direct_y $3C,   3, $17
    vis_span_x   $3E,  26, VIS_COND_SURFACE, $23
    vis_direct_y $44,   3, $1F
    vis_direct_x $4C,   1, $30
    vis_direct_y $5A,   3, $31
    vis_direct_x $5F,   1, $3F
    vis_direct_y $66,   3, $3D
    vis_direct_y $74,   2, $47
    vis_span_y   $7A,  93, VIS_COND_ALWAYS | $08, $4F
    vis_span_x   $7B,  91, VIS_COND_ALWAYS | $04, $59
    vis_span_x   $83,  91, VIS_COND_ALWAYS | $07, $61
    vis_span_y   $84,  93, VIS_COND_ALWAYS | $03, $59
    vis_end

visibility_column_186:
    vis_direct_y $2B,   2, $06
    vis_direct_y $35,   2, $0F
    vis_span_x   $36,   6, VIS_COND_ALWAYS, $1C
    vis_span_y   $38,  43, VIS_COND_ALWAYS, $12
    vis_direct_y $3D,   2, $17
    vis_direct_y $45,   2, $1F
    vis_direct_x $4B,   0, $30
    vis_direct_y $5B,   2, $31
    vis_direct_x $61,  26, $3F
    vis_direct_y $67,   2, $3D
    vis_direct_y $74,   3, $47
    vis_span_y   $7B,  92, VIS_COND_ALWAYS | $07, $4F
    vis_span_x   $80,  90, VIS_COND_ALWAYS, $5F
    vis_span_x   $82,  90, VIS_COND_ALWAYS | $07, $61
    vis_span_y   $85,  92, VIS_COND_ALWAYS | $03, $59
    vis_end

visibility_column_187:
    vis_direct_y $2B,   3, $05
    vis_direct_y $35,   3, $0F
    vis_span_x   $36,  27, VIS_COND_ALWAYS, $1C
    vis_direct_y $3D,   3, $17
    vis_direct_y $45,   3, $1F
    vis_direct_x $4B,   1, $30
    vis_direct_y $5B,   3, $31
    vis_direct_y $67,   3, $3D
    vis_direct_y $75,   2, $47
    vis_span_y   $7B,  93, VIS_COND_ALWAYS | $07, $4F
    vis_span_x   $7D,  91, VIS_COND_ALWAYS | $03, $5C
    vis_span_x   $80,  91, VIS_COND_ALWAYS, $5F
    vis_span_x   $82,  91, VIS_COND_ALWAYS | $08, $61
    vis_span_y   $82,  93, VIS_COND_ALWAYS | $04, $56
    vis_end

visibility_column_188:
    vis_direct_y $2C,   2, $05
    vis_direct_y $3C,  49, $0F
    vis_span_x   $39,  26, VIS_COND_ALWAYS, $1C
    vis_direct_y $44,  49, $17
    vis_direct_y $46,   2, $1F
    vis_direct_y $49,  43, $21
    vis_direct_x $4A,   0, $30
    vis_span_x   $53,  60, VIS_COND_ALWAYS, $36
    vis_direct_y $5C,   2, $31
    vis_direct_y $68,   2, $3D
    vis_direct_y $75,   3, $47
    vis_span_y   $7C,  92, VIS_COND_ALWAYS | $07, $4F
    vis_span_x   $7C,  90, VIS_COND_ALWAYS | $03, $5C
    vis_span_x   $7F,  90, VIS_COND_ALWAYS, $5F
    vis_span_y   $83,  92, VIS_COND_ALWAYS | $04, $56
    vis_end

visibility_column_189:
    vis_direct_y $2C,   3, $05
    vis_direct_y $3C,  50, $0F
    vis_direct_y $44,  50, $17
    vis_direct_y $46,   3, $1F
    vis_direct_y $48,   3, $21
    vis_direct_x $4B,  43, $30
    vis_span_x   $53,  61, VIS_COND_ALWAYS, $36
    vis_direct_y $5C,   3, $31
    vis_direct_y $6E,  50, $3D
    vis_direct_y $76,   2, $47
    vis_span_y   $7C,  93, VIS_COND_ALWAYS | $06, $4F
    vis_span_x   $7F,  91, VIS_COND_ALWAYS, $5F
    vis_span_y   $83,  93, VIS_COND_ALWAYS | $04, $56
    vis_end

visibility_column_190:
    vis_direct_y $47,   2, $1F
    vis_direct_y $49,   2, $21
    vis_direct_y $4C,  43, $23
    vis_span_x   $52,  60, VIS_COND_ALWAYS, $36
    vis_direct_y $5D,   2, $31
    vis_direct_y $6F,  49, $3D
    vis_direct_y $76,   3, $47
    vis_span_y   $7D,  92, VIS_COND_ALWAYS | $06, $4F
    vis_span_x   $7E,  90, VIS_COND_ALWAYS | $02, $5F
    vis_span_y   $7F,  92, VIS_COND_ALWAYS | $05, $51
    vis_end

visibility_column_191:
    vis_direct_y $49,   3, $21
    vis_direct_y $4B,   3, $23
    vis_span_x   $52,  61, VIS_COND_ALWAYS, $36
    vis_direct_y $5D,   3, $31
    vis_direct_y $77,   2, $47
    vis_span_y   $7D,  93, VIS_COND_ALWAYS | $06, $4F
    vis_span_x   $7E,  91, VIS_COND_ALWAYS | $02, $5F
    vis_span_y   $7F,  93, VIS_COND_ALWAYS | $05, $51
    vis_end

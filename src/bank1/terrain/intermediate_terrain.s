; Bank 1: Intermediate surface lists.

intermediate_terrain_rows:  .word beginner_surface_00, beginner_surface_00, beginner_surface_00, beginner_surface_00
    .word beginner_surface_00, beginner_surface_00, beginner_surface_00, beginner_surface_00
    .word beginner_surface_00, beginner_surface_00, beginner_surface_00, beginner_surface_00
    .word intermediate_surface_12, intermediate_surface_13, intermediate_surface_14, intermediate_surface_15
    .word intermediate_surface_16, intermediate_surface_17, intermediate_surface_18, intermediate_surface_19
    .word intermediate_surface_20, intermediate_surface_21, intermediate_surface_22, intermediate_surface_23
    .word intermediate_surface_24, intermediate_surface_25, intermediate_surface_26, intermediate_surface_27
    .word intermediate_surface_28, intermediate_surface_29, intermediate_surface_30, intermediate_surface_31
    .word intermediate_surface_32, intermediate_surface_33, intermediate_surface_34, intermediate_surface_35
    .word intermediate_surface_36, intermediate_surface_37, intermediate_surface_38, intermediate_surface_39
    .word intermediate_surface_40, intermediate_surface_41, intermediate_surface_42, intermediate_surface_43
    .word intermediate_surface_44, intermediate_surface_45, intermediate_surface_46, intermediate_surface_47
    .word intermediate_surface_48, intermediate_surface_49, intermediate_surface_50, intermediate_surface_51
    .word intermediate_surface_52, intermediate_surface_53, intermediate_surface_54, intermediate_surface_55
    .word intermediate_surface_56, intermediate_surface_57, intermediate_surface_58, intermediate_surface_59
    .word intermediate_surface_60, intermediate_surface_61, intermediate_surface_62, intermediate_surface_63
    .word intermediate_surface_64, intermediate_surface_65, intermediate_surface_66, intermediate_surface_67
    .word intermediate_surface_68, intermediate_surface_69, intermediate_surface_70, intermediate_surface_71
    .word intermediate_surface_72, intermediate_surface_73, intermediate_surface_74, intermediate_surface_75
    .word intermediate_surface_76, intermediate_surface_77, intermediate_surface_78, intermediate_surface_79
    .word intermediate_surface_80, intermediate_surface_81, intermediate_surface_82, intermediate_surface_83
    .word intermediate_surface_84, intermediate_surface_85, intermediate_surface_86, intermediate_surface_87
    .word intermediate_surface_88, intermediate_surface_89, intermediate_surface_90, intermediate_surface_91
    .word intermediate_surface_92, intermediate_surface_93, intermediate_surface_94, intermediate_surface_95
    .word intermediate_surface_96, intermediate_surface_97, intermediate_surface_98, intermediate_surface_99
    .word intermediate_surface_100, intermediate_surface_101, intermediate_surface_102, intermediate_surface_103
    .word intermediate_surface_104, intermediate_surface_105

intermediate_surface_12:
    terrain_row $03, $800C
    t_cell $03
    t_solid_hi

intermediate_surface_13:
    terrain_row $03, $800C
    t_two_flats
    t_solid_hi

intermediate_surface_14:
    terrain_row $03, $800C
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_15:
    terrain_row $03, $800C
    t_repeat 4, $03
    t_drop $45
    t_repeat 6, $83
    t_repeat 4, $03
    t_solid_hi

intermediate_surface_16:
    terrain_row $0E, $800C
    t_cell $03
    t_drop $4A
    t_repeat 5, $03
    t_cell $02, $07, $07, $02
    t_repeat 5, $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_cell $03
    t_drop $4A
    t_repeat 5, $03
    t_cell $01, $04, $04, $01
    t_repeat 5, $03
    t_solid_hi

intermediate_surface_17:
    terrain_row $0E, $800C
    t_two_flats
    t_drop $4A
    t_repeat 5, $03
    t_cell $02, $07, $07, $02
    t_repeat 5, $03
    t_cell $83
    ; Y-major branch (+$0E)
    t_two_flats
    t_drop $4A
    t_repeat 5, $03
    t_cell $01, $04, $04, $01
    t_repeat 5, $03
    t_cell $83

intermediate_surface_18:
    terrain_row $03, $800C
    t_repeat 3, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_drop $45
    t_repeat 6, $83
    t_solid_lo

intermediate_surface_19:
    terrain_row $03, $800C
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_20:
    terrain_row $03, $800C
    t_repeat 5, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_21:
    terrain_row $03, $800C
    t_repeat 6, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_22:
    terrain_row $03, $800C
    t_repeat 7, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_23:
    terrain_row $03, $800C
    t_repeat 8, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_24:
    terrain_row $03, $800C
    t_cell $03
    t_drop $4A
    t_repeat 6, $03
    t_drop $45
    t_two_flats
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_25:
    terrain_row $03, $800C
    t_two_flats
    t_drop $4A
    t_repeat 6, $03
    t_drop $45
    t_two_flats
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_26:
    terrain_row $03, $800C
    t_repeat 3, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_solid_hi

intermediate_surface_27:
    terrain_row $03, $800C
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_drop $4A
    t_repeat 6, $03
    t_drop $45
    t_two_flats
    t_cell $83

intermediate_surface_28:
    terrain_row $03, $8048
    t_cell $03
    t_drop $59
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_two_flats
    t_drop $4A
    t_repeat 6, $03
    t_drop $45
    t_solid_lo

intermediate_surface_29:
    terrain_row $03, $8048
    t_two_flats
    t_drop $59
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_solid_lo

intermediate_surface_30:
    terrain_row $03, $8048
    t_repeat 3, $03
    t_drop $59
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_solid_lo

intermediate_surface_31:
    terrain_row $03, $8048
    t_cell $03
    t_repeat 3, $83
    t_drop $59
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_solid_lo

intermediate_surface_32:
    terrain_row $03, $8048
    t_two_flats
    t_repeat 3, $83
    t_drop $59
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_solid_lo

intermediate_surface_33:
    terrain_row $03, $8048
    t_repeat 3, $03
    t_repeat 3, $83
    t_drop $59
    t_repeat 4, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_solid_lo

intermediate_surface_34:
    terrain_row $03, $8048
    t_repeat 4, $03
    t_repeat 3, $83
    t_cell $03
    t_drop $59
    t_repeat 3, $03
    t_drop $4A
    t_two_flats
    t_drop $45
    t_solid_lo

intermediate_surface_35:
    terrain_row $03, $800C
    t_repeat 8, $83
    t_two_flats
    t_drop $4A
    t_repeat 4, $03
    t_drop $45
    t_solid_lo

intermediate_surface_36:
    terrain_row $03, $800C
    t_repeat 9, $83
    t_two_flats
    t_drop $4A
    t_repeat 4, $03
    t_drop $45
    t_solid_lo

intermediate_surface_37:
    terrain_row $0E, $8048
    t_cell $03
    t_two_flats_hi
    t_repeat 3, $03
    t_repeat 6, $07
    t_moving $03
    t_cell $03
    t_drop $45
    t_solid_lo
    ; Y-major branch (+$0E)
    t_cell $03
    t_two_flats_hi
    t_repeat 3, $03
    t_repeat 6, $04
    t_moving $02
    t_cell $03
    t_drop $45
    t_solid_lo

intermediate_surface_38:
    terrain_row $0E, $8048
    t_two_flats
    t_two_flats_hi
    t_repeat 3, $03
    t_repeat 6, $07
    t_moving $03
    t_cell $03
    t_drop $45
    t_solid_lo
    ; Y-major branch (+$0E)
    t_two_flats
    t_two_flats_hi
    t_repeat 3, $03
    t_repeat 6, $04
    t_moving $02
    t_cell $03
    t_drop $45
    t_solid_lo

intermediate_surface_39:
    terrain_row $03, $8048
    t_repeat 3, $03
    t_two_flats_hi
    t_repeat 7, $03
    t_drop $59
    t_solid_lo

intermediate_surface_40:
    terrain_row $03, $8048
    t_repeat 4, $03
    t_two_flats_hi
    t_repeat 7, $03
    t_drop $59
    t_solid_lo

intermediate_surface_41:
    terrain_row $03, $8048
    t_repeat 7, $83
    t_repeat 6, $03
    t_drop $59
    t_solid_lo

intermediate_surface_42:
    terrain_row $03, $8048
    t_repeat 8, $83
    t_repeat 7, $03
    t_drop $59
    t_solid_lo

intermediate_surface_43:
    terrain_row $0D, $8048
    t_cell $03
    t_two_flats_hi
    t_repeat 8, $03
    t_moving $05
    t_repeat 4, $03
    t_drop $59
    t_cell $03
    ; Y-major branch (+$0D)
    t_repeat 11, $03
    t_moving $04
    t_repeat 4, $03
    t_drop $59
    t_cell $03

intermediate_surface_44:
    terrain_row $16, $8048
    t_two_flats
    t_two_flats_hi
    t_repeat 5, $03
    t_moving $04
    t_solid_lo

intermediate_surface_45:
    terrain_row $0B, $8048
    t_repeat 3, $03
    t_two_flats_hi
    t_repeat 5, $03
    t_moving $04
    t_solid_lo
    ; Y-major branch (+$0B)
    t_cell $03
    t_repeat 8, $03
    t_moving $05
    t_solid_lo

intermediate_surface_46:
    terrain_row $0D, $8048
    t_cell $03
    t_checkpoint $06
    t_repeat 3, $03
    t_clear_cp
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_two_flats
    t_solid_hi

intermediate_surface_47:
    terrain_row $09, $8048
    t_repeat 5, $03
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_48:
    terrain_row $08, $8048
    t_repeat 8, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_cell $83
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_49:
    terrain_row $08, $8048
    t_repeat 9, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_50:
    terrain_row $0A, $8048
    t_repeat 6, $03
    t_checkpoint $07
    t_repeat 7, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $03
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_51:
    terrain_row $0A, $8048
    t_repeat 7, $03
    t_checkpoint $07
    t_repeat 7, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_two_flats
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_52:
    terrain_row $0A, $8048
    t_repeat 8, $03
    t_checkpoint $07
    t_repeat 7, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 3, $03
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_53:
    terrain_row $05, $8048
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$05)
    t_repeat 4, $03
    t_two_flats_hi
    t_checkpoint $08
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_54:
    terrain_row $05, $8048
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$05)
    t_repeat 10, $03
    t_solid_hi

intermediate_surface_55:
    terrain_row $06, $8048
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 11, $03
    t_solid_hi

intermediate_surface_56:
    terrain_row $06, $8048
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 12, $03
    t_solid_hi

intermediate_surface_57:
    terrain_row $0A, $8048
    t_cell $08
    t_checkpoint $0E
    t_drop $46
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $08
    t_checkpoint $09
    t_cell $08, $08, $38
    t_repeat 4, $03
    t_solid_hi

intermediate_surface_58:
    terrain_row $0A, $8044
    t_cell $03
    t_drop $41
    t_cell $08
    t_drop $46
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $03
    t_checkpoint $0A
    t_repeat 3, $03
    t_checkpoint $09
    t_drop $41
    t_cell $05
    t_drop $46
    t_repeat 4, $03
    t_solid_hi

intermediate_surface_59:
    terrain_row $09, $8048
    t_cell $01, $01, $17
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $01
    t_checkpoint $0A
    t_repeat 4, $03
    t_checkpoint $09
    t_drop $41
    t_cell $05
    t_drop $46
    t_repeat 4, $03
    t_solid_hi

intermediate_surface_60:
    terrain_row $06, $8048
    t_repeat 8, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_cell $03, $01
    t_checkpoint $0A
    t_repeat 3, $03
    t_checkpoint $09
    t_drop $41
    t_cell $0C
    t_drop $46
    t_cell $39
    t_repeat 4, $03
    t_solid_hi

intermediate_surface_61:
    terrain_row $06, $8048
    t_repeat 9, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_two_flats
    t_cell $01
    t_moving $0A
    t_moving $0A
    t_drop $41
    t_cell $0C
    t_drop $46
    t_cell $39
    t_repeat 5, $03
    t_solid_hi

intermediate_surface_62:
    terrain_row $06, $8048
    t_repeat 10, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 3, $03
    t_cell $3A, $02, $02, $39
    t_repeat 6, $03
    t_solid_hi

intermediate_surface_63:
    terrain_row $06, $8048
    t_repeat 8, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 14, $03
    t_solid_hi

intermediate_surface_64:
    terrain_row $06, $8048
    t_repeat 9, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 15, $03
    t_solid_hi

intermediate_surface_65:
    terrain_row $0C, $8048
    t_cell $39
    t_checkpoint $0B
    t_repeat 4, $05
    t_cell $38
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $39
    t_checkpoint $0D
    t_repeat 7, $03
    t_clear_cp
    t_repeat 8, $03
    t_solid_hi

intermediate_surface_66:
    terrain_row $0D, $8048
    t_cell $03, $02
    t_repeat 4, $03
    t_drop $41
    t_cell $08
    t_drop $46
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_solid_lo

intermediate_surface_67:
    terrain_row $0D, $8048
    t_two_flats
    t_cell $02
    t_repeat 4, $03
    t_drop $41
    t_cell $08
    t_drop $46
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_repeat 6, $03
    t_drop $5C
    t_solid_lo

intermediate_surface_68:
    terrain_row $0F, $8048
    t_repeat 3, $03
    t_cell $02
    t_repeat 3, $03
    t_drop $41
    t_escape $40
    t_cell $17
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$0F)
    t_repeat 7, $03
    t_drop $5C
    t_solid_lo

intermediate_surface_69:
    terrain_row $10, $8048
    t_repeat 4, $03
    t_cell $02
    t_two_flats
    t_drop $41
    t_escape $40
    t_cell $17
    t_checkpoint $0C
    t_repeat 5, $03
    t_solid_hi
    ; Y-major branch (+$10)
    t_cell $03
    t_checkpoint $0D
    t_repeat 7, $03
    t_drop $5C
    t_solid_lo

intermediate_surface_70:
    terrain_row $0C, $8048
    t_repeat 5, $03
    t_cell $3A, $01, $01, $17
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_two_flats
    t_drop $5C
    t_repeat 5, $03
    t_drop $41
    t_repeat 3, $05
    t_checkpoint $11
    t_cell $05, $05
    t_drop $46
    t_solid_lo

intermediate_surface_71:
    terrain_row $06, $8048
    t_repeat 16, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_repeat 3, $03
    t_drop $5C
    t_repeat 5, $03
    t_drop $41
    t_repeat 3, $05
    t_checkpoint $11
    t_cell $05, $05
    t_drop $46
    t_solid_lo

intermediate_surface_72:
    terrain_row $0A, $804C
    t_cell $26
    t_drop $46
    t_cell $01, $0B
    t_checkpoint $0F
    t_solid_lo
    ; Y-major branch (+$0A)
    t_cell $26
    t_repeat 3, $03
    t_drop $5C
    t_repeat 5, $03
    t_drop $41
    t_repeat 3, $05
    t_checkpoint $11
    t_cell $05, $05
    t_drop $46
    t_solid_lo

intermediate_surface_73:
    terrain_row $0A, $80D8
    t_cell $03
    t_drop $5D
    t_cell $08
    t_drop $46
    t_cell $A8, $02
    t_solid_lo
    ; Y-major branch (+$0A)
    t_repeat 5, $03
    t_drop $43
    t_cell $03
    t_drop $4D
    t_drop $5E
    t_cell $83
    t_two_flats
    t_moving $12
    t_repeat 5, $01
    t_solid_lo

intermediate_surface_74:
    terrain_row $0C, $80D8
    t_two_flats
    t_drop $5D
    t_cell $08
    t_drop $46
    t_cell $A8, $02
    t_checkpoint $0F
    t_solid_lo
    ; Y-major branch (+$0C)
    t_repeat 6, $03
    t_drop $5E
    t_two_flats_hi
    t_two_flats
    t_moving $12
    t_repeat 5, $01
    t_solid_lo

intermediate_surface_75:
    terrain_row $0E, $8100
    t_cell $03
    t_drop $40
    t_two_flats
    t_drop $5D
    t_cell $27
    t_drop $46
    t_cell $05, $0C
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 7, $03
    t_two_flats_hi
    t_two_flats
    t_moving $12
    t_repeat 5, $01

intermediate_surface_76:
    terrain_row $0B, $8100
    t_two_flats
    t_drop $40
    t_two_flats
    t_drop $5D
    t_drop $46
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 8, $03
    t_two_flats_hi
    t_two_flats
    t_moving $12
    t_solid_hi

intermediate_surface_77:
    terrain_row $0C, $8100
    t_repeat 3, $03
    t_drop $40
    t_two_flats
    t_drop $5D
    t_drop $46
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_repeat 9, $03
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_78:
    terrain_row $0C, $8100
    t_repeat 4, $03
    t_drop $40
    t_two_flats
    t_drop $5D
    t_drop $46
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_repeat 10, $03
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi

intermediate_surface_79:
    terrain_row $08, $8100
    t_cell $83
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$08)
    t_repeat 3, $83
    t_two_flats
    t_repeat 8, $83
    t_repeat 3, $03
    t_cell $83

intermediate_surface_80:
    terrain_row $08, $8100
    t_two_flats_hi
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$08)
    t_repeat 4, $83
    t_two_flats
    t_repeat 6, $83
    t_solid_lo

intermediate_surface_81:
    terrain_row $09, $8100
    t_repeat 3, $83
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 5, $83
    t_moving $13
    t_moving $13
    t_repeat 6, $83
    t_checkpoint $14
    t_solid_lo

intermediate_surface_82:
    terrain_row $09, $8100
    t_repeat 4, $83
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$09)
    t_cell $83
    t_two_flats
    t_solid_lo

intermediate_surface_83:
    terrain_row $09, $8100
    t_repeat 5, $83
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$09)
    t_two_flats_hi
    t_solid_lo

intermediate_surface_84:
    terrain_row $09, $8100
    t_repeat 6, $83
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 3, $83
    t_checkpoint $15
    t_two_flats
    t_solid_hi

intermediate_surface_85:
    terrain_row $09, $8100
    t_repeat 7, $83
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 4, $83
    t_two_flats
    t_solid_hi

intermediate_surface_86:
    terrain_row $0F, $8100
    t_cell $03, $07, $07, $02, $02
    t_drop $4C
    t_repeat 3, $83
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$0F)
    t_cell $03
    t_repeat 4, $83
    t_two_flats
    t_solid_hi

intermediate_surface_87:
    terrain_row $10, $8118
    t_cell $03
    t_moving $18
    t_cell $07, $07, $02, $02
    t_moving $19
    t_repeat 6, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$10)
    t_cell $03
    t_drop $4B
    t_cell $03
    t_repeat 4, $83
    t_two_flats
    t_solid_hi

intermediate_surface_88:
    terrain_row $11, $811C
    t_cell $02, $03
    t_moving $18
    t_cell $07, $07, $02, $02
    t_moving $19
    t_repeat 6, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$11)
    t_cell $02, $02
    t_drop $4B
    t_cell $02
    t_drop $46
    t_repeat 4, $83
    t_two_flats
    t_solid_hi

intermediate_surface_89:
    terrain_row $10, $8120
    t_cell $82, $83, $01, $01
    t_drop $4B
    t_cell $01
    t_repeat 6, $83
    t_drop $46
    t_repeat 4, $03
    t_drop $40
    t_solid_lo
    ; Y-major branch (+$10)
    t_cell $82, $02, $02
    t_drop $4B
    t_cell $02
    t_repeat 4, $82
    t_drop $46
    t_cell $02, $02
    t_drop $4B
    t_cell $02
    t_solid_hi

intermediate_surface_90:
    terrain_row $10, $8128
    t_cell $87
    t_two_flats_hi
    t_cell $01, $01
    t_drop $4B
    t_cell $01
    t_drop $43
    t_repeat 6, $83
    t_repeat 4, $03
    t_drop $40
    t_cell $03
    ; Y-major branch (+$10)
    t_cell $87, $87, $07, $07
    t_drop $4B
    t_cell $07
    t_repeat 4, $87
    t_drop $43
    t_cell $02, $02
    t_drop $4B
    t_cell $02
    t_solid_hi

intermediate_surface_91:
    terrain_row $0B, $8130
    t_cell $87
    t_repeat 3, $83
    t_cell $04, $04
    t_drop $4B
    t_cell $04
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 3, $87
    t_cell $07, $07
    t_drop $4B
    t_cell $07
    t_repeat 4, $87
    t_drop $43
    t_cell $07, $07
    t_drop $4B
    t_cell $07
    t_solid_hi

intermediate_surface_92:
    terrain_row $0A, $8130
    t_repeat 5, $83
    t_cell $04, $04
    t_drop $4B
    t_cell $04
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 4, $83
    t_moving $17
    t_moving $17
    t_drop $4B
    t_cell $03, $04, $04, $01, $01
    t_drop $4C
    t_cell $07, $07
    t_drop $4B
    t_cell $07
    t_solid_hi

intermediate_surface_93:
    terrain_row $0C, $8130
    t_repeat 5, $83
    t_drop $4B
    t_cell $03
    t_drop $4C
    t_two_flats
    t_drop $4B
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_repeat 5, $83
    t_two_flats
    t_moving $17
    t_cell $04, $04, $01, $01
    t_moving $16
    t_moving $16
    t_drop $4B
    t_cell $03
    t_solid_hi

intermediate_surface_94:
    terrain_row $0C, $8130
    t_repeat 6, $83
    t_drop $4B
    t_cell $03
    t_drop $4C
    t_two_flats
    t_drop $4B
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_repeat 6, $83
    t_two_flats
    t_moving $17
    t_cell $04, $04, $01, $01
    t_two_flats
    t_drop $4B
    t_cell $03, $83

intermediate_surface_95:
    terrain_row $0D, $8130
    t_repeat 6, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_solid_hi

intermediate_surface_96:
    terrain_row $0D, $8130
    t_repeat 7, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_solid_hi

intermediate_surface_97:
    terrain_row $0D, $8130
    t_repeat 8, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_solid_hi

intermediate_surface_98:
    terrain_row $0D, $8130
    t_repeat 9, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_solid_hi

intermediate_surface_99:
    terrain_row $0D, $8130
    t_repeat 10, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_solid_hi

intermediate_surface_100:
    terrain_row $0D, $8130
    t_repeat 11, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_solid_hi

intermediate_surface_101:
    terrain_row $0B, $8130
    t_repeat 12, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_solid_hi
    ; Y-major branch (+$0B)
    t_solid_hi

intermediate_surface_102:
    terrain_row $0A, $8130
    t_repeat 13, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 3, $1C
    ; Y-major branch (+$0A)
    t_solid_hi

intermediate_surface_103:
    terrain_row $0A, $8130
    t_repeat 14, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_cell $1C, $1C
    ; Y-major branch (+$0A)
    t_solid_hi

intermediate_surface_104:
    terrain_row $09, $8130
    t_repeat 15, $83
    t_drop $43
    t_cell $03
    t_drop $4D
    t_cell $1C
    ; Y-major branch (+$09)
    t_solid_hi

intermediate_surface_105:
    terrain_row $06, $8128
    t_repeat 16, $83
    t_cell $03
    ; Y-major branch (+$06)
    t_solid_hi

; Bank 1: Ultimate surface lists.

ultimate_terrain_rows:  .word ultimate_surface_00, ultimate_surface_00, ultimate_surface_00, ultimate_surface_00
    .word ultimate_surface_00, ultimate_surface_00, ultimate_surface_00, ultimate_surface_00
    .word ultimate_surface_00, ultimate_surface_09, ultimate_surface_10, ultimate_surface_11
    .word ultimate_surface_12, ultimate_surface_13, ultimate_surface_14, ultimate_surface_15
    .word ultimate_surface_16, ultimate_surface_17, ultimate_surface_18, ultimate_surface_19
    .word ultimate_surface_20, ultimate_surface_21, ultimate_surface_22, ultimate_surface_23
    .word ultimate_surface_24, ultimate_surface_25, ultimate_surface_26, ultimate_surface_27
    .word ultimate_surface_28, ultimate_surface_29, ultimate_surface_30, ultimate_surface_31
    .word ultimate_surface_32, ultimate_surface_33, ultimate_surface_34, ultimate_surface_35
    .word ultimate_surface_36, ultimate_surface_37, ultimate_surface_38, ultimate_surface_39
    .word ultimate_surface_40, ultimate_surface_41, ultimate_surface_42, ultimate_surface_43
    .word ultimate_surface_44, ultimate_surface_45, ultimate_surface_46, ultimate_surface_47
    .word ultimate_surface_48, ultimate_surface_49, ultimate_surface_50, ultimate_surface_51
    .word ultimate_surface_52, ultimate_surface_53, ultimate_surface_54, ultimate_surface_55
    .word ultimate_surface_56, ultimate_surface_57, ultimate_surface_58, ultimate_surface_59
    .word ultimate_surface_60, ultimate_surface_61, ultimate_surface_62, ultimate_surface_63
    .word ultimate_surface_64, ultimate_surface_65, ultimate_surface_66, ultimate_surface_67
    .word ultimate_surface_68, ultimate_surface_69, ultimate_surface_70, ultimate_surface_71
    .word ultimate_surface_72, ultimate_surface_73, ultimate_surface_74, ultimate_surface_75
    .word ultimate_surface_76, ultimate_surface_77, ultimate_surface_78, ultimate_surface_79
    .word ultimate_surface_80, ultimate_surface_81, ultimate_surface_82, ultimate_surface_83
    .word ultimate_surface_84, ultimate_surface_85, ultimate_surface_86, ultimate_surface_87
    .word ultimate_surface_88, ultimate_surface_89, ultimate_surface_90, ultimate_surface_91
    .word ultimate_surface_92, ultimate_surface_93, ultimate_surface_94, ultimate_surface_95
    .word ultimate_surface_96, ultimate_surface_97, ultimate_surface_98, ultimate_surface_99
    .word ultimate_surface_100, ultimate_surface_101, ultimate_surface_101, ultimate_surface_101

ultimate_surface_00:
    terrain_row $03, $8020
    t_solid_hi

ultimate_surface_09:
    terrain_row $06, $8020
    t_cell $83
    t_repeat 4, $3C
    ; Y-major branch (+$06)
    t_solid_hi

ultimate_surface_10:
    terrain_row $06, $8020
    t_repeat 6, $3C
    t_solid_hi
    ; Y-major branch (+$06)
    t_cell $3C
    t_solid_hi

ultimate_surface_11:
    terrain_row $06, $8020
    t_repeat 7, $3C
    t_solid_hi
    ; Y-major branch (+$06)
    t_checkpoint $02
    t_repeat 5, $3C
    t_solid_hi

ultimate_surface_12:
    terrain_row $0B, $8020
    t_cell $3C
    t_checkpoint $07
    t_cell $3C
    t_two_flats_hi
    t_repeat 4, $3C
    t_solid_hi
    ; Y-major branch (+$0B)
    t_checkpoint $02
    t_repeat 6, $3C
    t_solid_hi

ultimate_surface_13:
    terrain_row $08, $8020
    t_checkpoint $07
    t_repeat 3, $3C
    t_solid_hi
    ; Y-major branch (+$08)
    t_checkpoint $02
    t_repeat 7, $3C
    t_solid_hi

ultimate_surface_14:
    terrain_row $08, $8020
    t_checkpoint $07
    t_repeat 4, $3C
    t_solid_hi
    ; Y-major branch (+$08)
    t_checkpoint $02
    t_repeat 8, $3C
    t_solid_hi

ultimate_surface_15:
    terrain_row $0E, $8020
    t_checkpoint $07
    t_cell $08
    t_drop $46
    t_repeat 4, $3C
    t_clear_cp
    t_two_flats_hi
    t_repeat 4, $3C
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 4, $08
    t_escape $45
    t_repeat 4, $3C
    t_solid_hi

ultimate_surface_16:
    terrain_row $06, $8020
    t_repeat 12, $3C
    t_solid_hi
    ; Y-major branch (+$06)
    t_cell $3C
    t_drop $46
    t_repeat 3, $09
    t_escape $46
    t_drop $41
    t_cell $05
    t_drop $46
    t_repeat 4, $3C
    t_solid_hi

ultimate_surface_17:
    terrain_row $14, $8014
    t_cell $03
    t_drop $4A
    t_repeat 12, $3C
    t_solid_hi

ultimate_surface_18:
    terrain_row $0B, $8014
    t_two_flats
    t_drop $4A
    t_repeat 6, $3C
    t_two_flats_hi
    t_repeat 4, $3C
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $03
    t_repeat 5, $03
    t_drop $4D
    t_cell $06
    t_drop $46
    t_cell $05
    t_drop $46
    t_repeat 4, $3C
    t_solid_hi

ultimate_surface_19:
    terrain_row $0A, $8020
    t_cell $3C
    t_drop $45
    t_two_flats
    t_drop $4A
    t_repeat 6, $3C
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 4, $3C
    t_drop $46
    t_repeat 3, $07
    t_cell $3F
    t_drop $41
    t_cell $05
    t_drop $46
    t_checkpoint $03
    t_repeat 4, $3C
    t_solid_hi

ultimate_surface_20:
    terrain_row $10, $8020
    t_checkpoint $05
    t_cell $3C, $3C
    t_drop $45
    t_cell $03
    t_checkpoint $06
    t_cell $03
    t_drop $4A
    t_repeat 6, $3C
    t_solid_hi
    ; Y-major branch (+$10)
    t_checkpoint $05
    t_repeat 5, $3C
    t_repeat 4, $02
    t_cell $39
    t_checkpoint $03
    t_repeat 4, $3C
    t_solid_hi

ultimate_surface_21:
    terrain_row $04, $8020
    t_solid_hi
    ; Y-major branch (+$04)
    t_cell $83
    t_checkpoint $05
    t_repeat 13, $3C
    t_checkpoint $03
    t_cell $3C
    t_solid_hi

ultimate_surface_22:
    terrain_row $04, $8020
    t_solid_hi
    ; Y-major branch (+$04)
    t_two_flats_hi
    t_checkpoint $05
    t_repeat 4, $3C
    t_checkpoint $04
    t_repeat 6, $3C
    t_checkpoint $03
    t_repeat 4, $3C
    t_cell $83

ultimate_surface_23:
    terrain_row $09, $8020
    t_cell $03
    t_two_flats_hi
    t_drop $46
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $03
    t_solid_hi

ultimate_surface_24:
    terrain_row $0D, $8020
    t_two_flats
    t_two_flats_hi
    t_drop $46
    t_cell $03
    t_drop $4D
    t_repeat 4, $03
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_two_flats
    t_solid_hi

ultimate_surface_25:
    terrain_row $14, $8018
    t_cell $10, $03
    t_drop $4D
    t_cell $03
    t_two_flats_hi
    t_drop $46
    t_cell $03
    t_drop $4D
    t_cell $03
    t_drop $4D
    t_cell $A8, $A8
    t_drop $43
    t_cell $03
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$14)
    t_cell $10
    t_drop $4D
    t_two_flats
    t_solid_hi

ultimate_surface_26:
    terrain_row $17, $8020
    t_escape $44
    t_drop $43
    t_cell $10, $03
    t_drop $4D
    t_cell $03
    t_two_flats_hi
    t_drop $46
    t_cell $03
    t_drop $4D
    t_cell $03
    t_drop $4D
    t_cell $A8, $A8
    t_drop $43
    t_cell $03
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$17)
    t_escape $44
    t_escape $43
    t_two_flats
    t_solid_hi

ultimate_surface_27:
    terrain_row $0E, $8020
    t_repeat 5, $03
    t_two_flats_hi
    t_drop $46
    t_cell $03
    t_drop $4D
    t_repeat 4, $03
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 5, $03
    t_solid_hi

ultimate_surface_28:
    terrain_row $0A, $8020
    t_repeat 6, $03
    t_two_flats_hi
    t_drop $46
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_checkpoint $08
    t_repeat 6, $03
    t_solid_hi

ultimate_surface_29:
    terrain_row $04, $8020
    t_solid_hi
    ; Y-major branch (+$04)
    t_repeat 3, $83
    t_two_flats
    t_solid_hi

ultimate_surface_30:
    terrain_row $04, $8020
    t_solid_hi
    ; Y-major branch (+$04)
    t_repeat 4, $83
    t_checkpoint $0A
    t_two_flats
    t_solid_hi

ultimate_surface_31:
    terrain_row $14, $8020
    t_cell $03
    t_two_flats_hi
    t_repeat 6, $03
    t_solid_hi

ultimate_surface_32:
    terrain_row $0B, $8020
    t_checkpoint $0E
    t_two_flats
    t_clear_cp
    t_two_flats_hi
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $03, $03
    t_two_flats_hi
    t_repeat 4, $03
    t_solid_hi

ultimate_surface_33:
    terrain_row $23, $8020
    t_cell $83
    t_two_flats
    t_moving $0D
    t_repeat 3, $03
    t_escape $43
    t_drop $43
    t_cell $10, $03
    t_drop $4D
    t_cell $03
    t_solid_hi

ultimate_surface_34:
    terrain_row $11, $8020
    t_two_flats_hi
    t_two_flats
    t_moving $0D
    t_repeat 3, $03
    t_escape $44
    t_drop $43
    t_cell $10, $03
    t_drop $4D
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$11)
    t_cell $83, $83
    t_checkpoint $0F
    t_two_flats
    t_two_flats_hi
    t_checkpoint $0B
    t_two_flats
    t_solid_hi

ultimate_surface_35:
    terrain_row $18, $8020
    t_phase_off
    t_cell $03
    t_repeat 6, $83
    t_phase_on
    t_repeat 6, $03
    t_solid_hi

ultimate_surface_36:
    terrain_row $0B, $8020
    t_phase_off
    t_two_flats
    t_repeat 6, $83
    t_phase_on
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_phase_off
    t_cell $03
    t_phase_off
    t_cell $03
    t_phase_on
    t_repeat 4, $03
    t_two_flats_hi
    t_phase_off
    t_two_flats
    t_solid_hi

ultimate_surface_37:
    terrain_row $0F, $8020
    t_cell $83
    t_phase_off
    t_two_flats
    t_solid_hi

ultimate_surface_38:
    terrain_row $07, $8020
    t_two_flats_hi
    t_phase_off
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$07)
    t_cell $83
    t_repeat 9, $83
    t_phase_off
    t_two_flats
    t_solid_hi

ultimate_surface_39:
    terrain_row $0E, $8020
    t_repeat 3, $83
    t_checkpoint $10
    t_cell $3D, $3D
    t_clear_cp
    t_two_flats_hi
    t_cell $3D, $3D
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 11, $83
    t_checkpoint $0C
    t_cell $3E, $3E
    t_solid_hi

ultimate_surface_40:
    terrain_row $0B, $8020
    t_repeat 4, $83
    t_cell $3D, $3D
    t_two_flats_hi
    t_cell $3D, $3D
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 12, $83
    t_cell $3E, $3E
    t_solid_hi

ultimate_surface_41:
    terrain_row $08, $8020
    t_repeat 5, $83
    t_repeat 6, $3D
    t_solid_hi
    ; Y-major branch (+$08)
    t_checkpoint $14
    t_two_flats_hi
    t_repeat 4, $3E
    t_clear_cp
    t_repeat 3, $3E
    t_checkpoint $11
    t_cell $3E
    t_clear_cp
    t_repeat 5, $3E
    t_solid_hi

ultimate_surface_42:
    terrain_row $0A, $8040
    t_cell $3D
    t_repeat 5, $83
    t_drop $51
    t_repeat 6, $3D
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $3D
    t_drop $51
    t_checkpoint $14
    t_repeat 6, $3E
    t_clear_cp
    t_repeat 3, $3E
    t_checkpoint $11
    t_cell $3E
    t_clear_cp
    t_repeat 5, $3E
    t_solid_hi

ultimate_surface_43:
    terrain_row $0B, $8040
    t_cell $3D, $3D
    t_repeat 5, $83
    t_drop $51
    t_repeat 6, $3D
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $3D, $3D
    t_drop $51
    t_checkpoint $14
    t_repeat 6, $3E
    t_clear_cp
    t_repeat 3, $3E
    t_checkpoint $11
    t_cell $3E
    t_clear_cp
    t_repeat 3, $3E
    t_solid_hi

ultimate_surface_44:
    terrain_row $0B, $8040
    t_repeat 3, $3D
    t_repeat 5, $83
    t_drop $51
    t_repeat 6, $3D
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 3, $3D
    t_drop $51
    t_repeat 6, $3E
    t_two_flats_hi
    t_checkpoint $11
    t_cell $3E
    t_clear_cp
    t_repeat 4, $3E
    t_solid_hi

ultimate_surface_45:
    terrain_row $0D, $8040
    t_repeat 4, $3D
    t_repeat 5, $83
    t_drop $51
    t_checkpoint $13
    t_repeat 6, $3D
    t_solid_hi
    ; Y-major branch (+$0D)
    t_repeat 6, $3D
    t_drop $51
    t_repeat 4, $3E
    t_two_flats_hi
    t_checkpoint $11
    t_repeat 5, $3E

ultimate_surface_46:
    terrain_row $0B, $8040
    t_repeat 5, $3D
    t_repeat 7, $83
    t_drop $51
    t_cell $3D, $3D
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 7, $3D
    t_drop $51
    t_repeat 4, $3E
    t_solid_hi

ultimate_surface_47:
    terrain_row $0B, $8040
    t_repeat 3, $3D
    t_repeat 10, $83
    t_drop $51
    t_cell $3D, $3D
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 8, $3D
    t_drop $51
    t_repeat 4, $3E
    t_solid_hi

ultimate_surface_48:
    terrain_row $0D, $8040
    t_repeat 4, $3D
    t_repeat 3, $83
    t_drop $51
    t_checkpoint $15
    t_repeat 9, $3D
    t_solid_hi
    ; Y-major branch (+$0D)
    t_repeat 9, $3D
    t_drop $51
    t_checkpoint $12
    t_repeat 8, $3E

ultimate_surface_49:
    terrain_row $09, $8040
    t_repeat 7, $83
    t_cell $3E
    t_drop $51
    t_repeat 9, $3D
    ; Y-major branch (+$09)
    t_cell $83
    t_repeat 9, $3D
    t_drop $51
    t_repeat 7, $3E

ultimate_surface_50:
    terrain_row $0B, $8040
    t_repeat 7, $83
    t_cell $3E, $3E
    t_drop $51
    t_repeat 7, $3D
    t_cell $83
    ; Y-major branch (+$0B)
    t_two_flats_hi
    t_repeat 10, $3D
    t_drop $51
    t_repeat 5, $3E

ultimate_surface_51:
    terrain_row $1A, $8040
    t_repeat 7, $83
    t_repeat 3, $3E
    t_drop $51
    t_repeat 7, $3D

ultimate_surface_52:
    terrain_row $0F, $8040
    t_checkpoint $21
    t_repeat 8, $3E
    t_checkpoint $20
    t_repeat 3, $3E
    t_repeat 4, $07
    t_cell $3D, $3D
    ; Y-major branch (+$0F)
    t_cell $3E
    t_checkpoint $16
    t_repeat 3, $83
    t_repeat 7, $3D
    t_clear_cp
    t_repeat 4, $04
    t_cell $03, $3E, $3E

ultimate_surface_53:
    terrain_row $14, $8040
    t_cell $83
    t_repeat 11, $3E
    t_repeat 4, $07
    t_cell $3D, $3D

ultimate_surface_54:
    terrain_row $09, $8040
    t_two_flats_hi
    t_repeat 11, $3E
    t_drop $51
    t_repeat 4, $3D
    ; Y-major branch (+$09)
    t_cell $83
    t_repeat 5, $83
    t_checkpoint $1A
    t_repeat 3, $3D
    t_solid_hi

ultimate_surface_55:
    terrain_row $19, $8040
    t_repeat 3, $83
    t_repeat 11, $3E
    t_drop $51
    t_repeat 3, $3D

ultimate_surface_56:
    terrain_row $0E, $8040
    t_repeat 4, $83
    t_repeat 4, $3E
    t_repeat 3, $83
    t_repeat 4, $3E
    t_drop $51
    t_cell $3D, $3D
    ; Y-major branch (+$0E)
    t_cell $83
    t_repeat 7, $83
    t_repeat 7, $3D
    t_solid_hi

ultimate_surface_57:
    terrain_row $1D, $8040
    t_repeat 5, $83
    t_checkpoint $24
    t_repeat 4, $3E
    t_repeat 3, $83
    t_checkpoint $23
    t_repeat 4, $3E
    t_drop $51
    t_cell $3D

ultimate_surface_58:
    terrain_row $0B, $8040
    t_repeat 6, $83
    t_repeat 4, $3E
    t_repeat 3, $83
    t_repeat 4, $3E
    ; Y-major branch (+$0B)
    t_cell $83
    t_repeat 12, $83
    t_repeat 4, $3D
    t_solid_hi

ultimate_surface_59:
    terrain_row $19, $8040
    t_repeat 7, $83
    t_repeat 4, $3E
    t_repeat 3, $83
    t_repeat 3, $3E

ultimate_surface_60:
    terrain_row $0D, $8040
    t_repeat 8, $83
    t_checkpoint $26
    t_repeat 4, $3E
    t_repeat 3, $83
    t_cell $3E, $3E
    ; Y-major branch (+$0D)
    t_cell $83
    t_repeat 11, $83
    t_checkpoint $1B
    t_repeat 6, $3D

ultimate_surface_61:
    terrain_row $0B, $8040
    t_cell $03
    t_repeat 8, $83
    t_repeat 4, $3E
    t_repeat 3, $83
    t_cell $3E
    ; Y-major branch (+$0B)
    t_checkpoint $1D
    t_repeat 4, $03
    t_clear_cp
    t_cell $01, $3A
    t_drop $41
    t_escape $42
    t_cell $39
    t_checkpoint $1C
    t_repeat 7, $03
    t_solid_hi

ultimate_surface_62:
    terrain_row $09, $8040
    t_two_flats
    t_repeat 8, $83
    t_repeat 4, $3E
    t_solid_hi
    ; Y-major branch (+$09)
    t_checkpoint $1D
    t_repeat 5, $03
    t_clear_cp
    t_cell $3A, $02, $39
    t_checkpoint $1C
    t_repeat 8, $03
    t_solid_hi

ultimate_surface_63:
    terrain_row $13, $8040
    t_repeat 6, $03
    t_moving $28
    t_drop $41
    t_escape $40
    t_cell $01, $0B
    t_moving $27
    t_checkpoint $25
    t_repeat 4, $3E
    t_solid_hi
    ; Y-major branch (+$13)
    t_moving $1E
    t_solid_hi

ultimate_surface_64:
    terrain_row $19, $8040
    t_cell $03
    t_moving $1E
    t_repeat 4, $03
    t_moving $28
    t_drop $41
    t_escape $40
    t_drop $41
    t_escape $49
    t_cell $0B, $02
    t_moving $27
    t_checkpoint $25
    t_repeat 4, $3E
    t_solid_hi
    ; Y-major branch (+$19)
    t_two_flats
    t_solid_hi

ultimate_surface_65:
    terrain_row $16, $8040
    t_phase_off
    t_repeat 3, $03
    t_phase_on
    t_checkpoint $1F
    t_two_flats
    t_solid_hi

ultimate_surface_66:
    terrain_row $09, $8040
    t_phase_off
    t_repeat 4, $03
    t_phase_on
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$09)
    t_phase_off
    t_cell $03
    t_phase_off
    t_cell $03
    t_phase_on
    t_two_flats
    t_solid_hi

ultimate_surface_67:
    terrain_row $0B, $8038
    t_phase_off
    t_cell $03
    t_drop $4D
    t_repeat 4, $03
    t_phase_on
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$0B)
    t_phase_off
    t_cell $03
    t_drop $4D
    t_cell $03, $03
    t_phase_on
    t_two_flats
    t_solid_hi

ultimate_surface_68:
    terrain_row $0D, $8038
    t_phase_off
    t_cell $03
    t_drop $4D
    t_escape $48
    t_repeat 4, $03
    t_phase_on
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$0D)
    t_phase_off
    t_cell $03
    t_drop $4D
    t_escape $47
    t_cell $03, $03
    t_phase_on
    t_checkpoint $29
    t_two_flats
    t_solid_hi

ultimate_surface_69:
    terrain_row $2D, $8040
    t_phase_off
    t_repeat 7, $03
    t_phase_on
    t_two_flats
    t_solid_hi

ultimate_surface_70:
    terrain_row $22, $8040
    t_phase_off
    t_repeat 5, $03
    t_escape $47
    t_drop $43
    t_cell $03
    t_drop $4D
    t_cell $03
    t_phase_on
    t_checkpoint $2B
    t_two_flats
    t_solid_hi

ultimate_surface_71:
    terrain_row $0F, $8040
    t_phase_off
    t_repeat 6, $03
    t_drop $43
    t_cell $03
    t_drop $4D
    t_escape $48
    t_cell $03
    t_phase_on
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$0F)
    t_phase_off
    t_cell $03
    t_phase_off
    t_cell $03
    t_phase_off
    t_repeat 5, $03
    t_phase_on
    t_two_flats
    t_solid_hi

ultimate_surface_72:
    terrain_row $09, $8040
    t_phase_off
    t_repeat 10, $03
    t_phase_on
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$09)
    t_phase_off
    t_cell $03
    t_escape $48
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 5, $03
    t_phase_on
    t_two_flats
    t_solid_hi

ultimate_surface_73:
    terrain_row $0B, $8040
    t_repeat 3, $03
    t_phase_off
    t_repeat 8, $03
    t_phase_on
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $03
    t_phase_off
    t_cell $03
    t_drop $43
    t_cell $03
    t_escape $47
    t_drop $4D
    t_repeat 5, $03
    t_phase_on
    t_checkpoint $2A
    t_two_flats
    t_solid_hi

ultimate_surface_74:
    terrain_row $11, $8040
    t_repeat 4, $03
    t_phase_off
    t_cell $03
    t_escape $47
    t_drop $43
    t_cell $03
    t_drop $4D
    t_repeat 5, $03
    t_phase_on
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$11)
    t_checkpoint $2E
    t_two_flats
    t_solid_hi

ultimate_surface_75:
    terrain_row $16, $8040
    t_checkpoint $2D
    t_repeat 5, $03
    t_clear_cp
    t_phase_off
    t_cell $03
    t_drop $43
    t_cell $03
    t_escape $48
    t_drop $4D
    t_repeat 5, $03
    t_phase_on
    t_checkpoint $2C
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$16)
    t_repeat 3, $03
    t_solid_hi

ultimate_surface_76:
    terrain_row $06, $8040
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_checkpoint $30
    t_repeat 4, $03
    t_solid_hi

ultimate_surface_77:
    terrain_row $19, $8040
    t_interval $00
    t_cell $03
    t_no_interval
    t_checkpoint $2F
    t_repeat 6, $03
    t_solid_hi

ultimate_surface_78:
    terrain_row $0A, $8040
    t_interval $00
    t_two_flats
    t_no_interval
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_interval $00
    t_cell $03
    t_interval $00
    t_two_flats
    t_no_interval
    t_solid_hi

ultimate_surface_79:
    terrain_row $0D, $805C
    t_repeat 9, $03
    t_solid_hi

ultimate_surface_80:
    terrain_row $06, $805C
    t_repeat 10, $03
    t_solid_hi
    ; Y-major branch (+$06)
    t_cell $03, $03
    t_drop $42
    t_interval $00
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_81:
    terrain_row $1B, $8040
    t_interval $14
    t_repeat 3, $3D
    t_no_interval
    t_raise_1c
    t_repeat 8, $03
    t_solid_hi

ultimate_surface_82:
    terrain_row $0C, $8040
    t_interval $14
    t_repeat 4, $3D
    t_no_interval
    t_raise_1c
    t_repeat 8, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_interval $14
    t_cell $3E
    t_interval $14
    t_cell $3E
    t_no_interval
    t_raise_1c
    t_two_flats
    t_drop $42
    t_interval $01
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_83:
    terrain_row $26, $8040
    t_cell $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $13
    t_two_flats
    t_raise_1c
    t_no_interval
    t_repeat 8, $03
    t_solid_hi

ultimate_surface_84:
    terrain_row $13, $8040
    t_cell $1C, $1C
    t_drop $43
    t_cell $04
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $13
    t_two_flats
    t_raise_1c
    t_no_interval
    t_repeat 8, $03
    t_solid_hi
    ; Y-major branch (+$13)
    t_cell $1C
    t_repeat 3, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $01
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_85:
    terrain_row $28, $8040
    t_repeat 3, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $13
    t_two_flats
    t_raise_1c
    t_no_interval
    t_repeat 8, $03
    t_solid_hi

ultimate_surface_86:
    terrain_row $14, $8040
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $12
    t_cell $3D, $3D
    t_raise_1c
    t_no_interval
    t_repeat 8, $03
    t_solid_hi
    ; Y-major branch (+$14)
    t_cell $1C
    t_repeat 5, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $02
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_87:
    terrain_row $14, $8038
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $12
    t_cell $3D, $3D
    t_raise_1c
    t_no_interval
    t_solid_lo
    ; Y-major branch (+$14)
    t_repeat 8, $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $02
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_88:
    terrain_row $16, $805C
    t_cell $03
    t_drop $4F
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $12
    t_cell $3D, $3D
    t_raise_1c
    t_no_interval
    t_solid_lo
    ; Y-major branch (+$16)
    t_repeat 10, $03
    t_drop $42
    t_interval $02
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_89:
    terrain_row $2C, $805C
    t_two_flats
    t_drop $4F
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $11
    t_two_flats
    t_raise_1c
    t_no_interval
    t_solid_lo

ultimate_surface_90:
    terrain_row $16, $805C
    t_repeat 3, $03
    t_drop $4F
    t_cell $03
    t_drop $4D
    t_repeat 4, $1C
    t_drop $43
    t_cell $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $11
    t_two_flats
    t_raise_1c
    t_no_interval
    t_solid_lo
    ; Y-major branch (+$16)
    t_cell $03
    t_repeat 11, $03
    t_drop $42
    t_interval $03
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_91:
    terrain_row $12, $805C
    t_repeat 4, $03
    t_drop $4F
    t_repeat 6, $03
    t_raise_1c
    t_drop $4D
    t_cell $03
    t_drop $42
    t_interval $11
    t_two_flats
    t_raise_1c
    t_no_interval
    t_solid_lo
    ; Y-major branch (+$12)
    t_two_flats
    t_drop $42
    t_interval $07
    t_two_flats
    t_interval $06
    t_repeat 4, $03
    t_no_interval
    t_raise_1c
    t_repeat 5, $03
    t_drop $42
    t_interval $03
    t_repeat 3, $03
    t_no_interval
    t_solid_hi

ultimate_surface_92:
    terrain_row $0D, $805C
    t_repeat 12, $03
    t_drop $42
    t_interval $10
    t_cell $3D, $3D
    t_raise_1c
    t_no_interval
    t_solid_lo
    ; Y-major branch (+$0D)
    t_repeat 3, $03
    t_drop $42
    t_interval $07
    t_two_flats
    t_interval $06
    t_repeat 4, $03
    t_no_interval
    t_raise_1c
    t_repeat 3, $03
    t_drop $42
    t_checkpoint $31
    t_solid_lo

ultimate_surface_93:
    terrain_row $1B, $805C
    t_repeat 13, $03
    t_drop $42
    t_interval $10
    t_cell $3D, $3D
    t_raise_1c
    t_no_interval
    t_solid_lo

ultimate_surface_94:
    terrain_row $0D, $805C
    t_repeat 14, $03
    t_drop $42
    t_interval $10
    t_cell $3D, $3D
    t_raise_1c
    t_no_interval
    t_cell $03
    ; Y-major branch (+$0D)
    t_cell $03
    t_repeat 4, $03
    t_interval $07
    t_drop $42
    t_two_flats
    t_no_interval
    t_raise_1c
    t_two_flats
    t_drop $42
    t_interval $05
    t_two_flats
    t_no_interval
    t_raise_1c
    t_repeat 3, $03
    t_drop $42
    t_solid_lo

ultimate_surface_95:
    terrain_row $1B, $805C
    t_repeat 11, $03
    t_drop $42
    t_repeat 4, $03
    t_interval $0F
    t_cell $3D, $3D

ultimate_surface_96:
    terrain_row $0E, $805C
    t_repeat 12, $03
    t_drop $42
    t_checkpoint $38
    t_repeat 4, $03
    t_clear_cp
    t_interval $0F
    t_cell $3D
    ; Y-major branch (+$0E)
    t_cell $03
    t_two_flats
    t_drop $42
    t_interval $09
    t_two_flats
    t_interval $08
    t_repeat 4, $03
    t_no_interval
    t_raise_1c
    t_two_flats
    t_drop $42
    t_interval $05
    t_two_flats
    t_interval $04
    t_repeat 3, $03
    t_no_interval
    t_solid_lo

ultimate_surface_97:
    terrain_row $3B, $8040
    t_checkpoint $36
    t_repeat 3, $03
    t_clear_cp
    t_interval $0B
    t_repeat 3, $02
    t_interval $0C
    t_drop $41
    t_repeat 3, $08
    t_drop $46
    t_interval $0D
    t_repeat 3, $03
    t_interval $0E
    t_repeat 3, $03
    t_no_interval
    t_checkpoint $38
    t_solid_lo

ultimate_surface_98:
    terrain_row $1C, $8040
    t_checkpoint $36
    t_repeat 4, $03
    t_clear_cp
    t_interval $0B
    t_repeat 3, $02
    t_interval $0C
    t_drop $41
    t_repeat 3, $08
    t_drop $46
    t_interval $0D
    t_repeat 3, $03
    t_interval $0E
    t_repeat 3, $03
    t_no_interval
    t_solid_lo
    ; Y-major branch (+$1C)
    t_cell $03, $03
    t_interval $0A
    t_repeat 3, $03
    t_interval $09
    t_two_flats
    t_raise_1c
    t_no_interval
    t_solid_lo

ultimate_surface_99:
    terrain_row $18, $805C
    t_cell $03
    t_drop $42
    t_repeat 4, $03
    t_interval $0B
    t_repeat 3, $02
    t_interval $0C
    t_drop $41
    t_repeat 3, $08
    t_drop $46
    t_interval $0D
    t_repeat 3, $03
    t_interval $0E
    t_solid_lo
    ; Y-major branch (+$18)
    t_solid_lo

ultimate_surface_100:
    terrain_row $0B, $805C
    t_two_flats
    t_drop $42
    t_checkpoint $37
    t_repeat 4, $03
    t_raise_1c
    t_solid_lo
    ; Y-major branch (+$0B)
    t_solid_lo

ultimate_surface_101:
    terrain_row $03, $805C
    t_solid_lo

; Bank 1: Aerial surface lists and pre-mask fill.

aerial_terrain_rows:  .word aerial_surface_00, aerial_surface_00, aerial_surface_00, aerial_surface_00
    .word aerial_surface_00, aerial_surface_00, aerial_surface_00, aerial_surface_00
    .word aerial_surface_00, aerial_surface_00, aerial_surface_00, aerial_surface_00
    .word aerial_surface_00, aerial_surface_00, aerial_surface_00, aerial_surface_00
    .word aerial_surface_00, aerial_surface_00, aerial_surface_18, aerial_surface_19
    .word aerial_surface_20, aerial_surface_21, aerial_surface_22, aerial_surface_23
    .word aerial_surface_24, aerial_surface_25, aerial_surface_26, aerial_surface_27
    .word aerial_surface_28, aerial_surface_29, aerial_surface_30, aerial_surface_31
    .word aerial_surface_32, aerial_surface_33, aerial_surface_34, aerial_surface_35
    .word aerial_surface_36, aerial_surface_37, aerial_surface_38, aerial_surface_39
    .word aerial_surface_40, aerial_surface_41, aerial_surface_42, aerial_surface_43
    .word aerial_surface_44, aerial_surface_45, aerial_surface_46, aerial_surface_47
    .word aerial_surface_48, aerial_surface_49, aerial_surface_50, aerial_surface_51
    .word aerial_surface_52, aerial_surface_53, aerial_surface_54, aerial_surface_55
    .word aerial_surface_56, aerial_surface_57, aerial_surface_58, aerial_surface_59
    .word aerial_surface_60, aerial_surface_61, aerial_surface_62, aerial_surface_63
    .word aerial_surface_64, aerial_surface_65, aerial_surface_66, aerial_surface_67
    .word aerial_surface_68, aerial_surface_69, aerial_surface_70, aerial_surface_71
    .word aerial_surface_72, aerial_surface_73, aerial_surface_74, aerial_surface_75
    .word aerial_surface_76, aerial_surface_77, aerial_surface_78, aerial_surface_79
    .word aerial_surface_80, aerial_surface_81, aerial_surface_82, aerial_surface_83
    .word aerial_surface_84, aerial_surface_85, aerial_surface_86, aerial_surface_87
    .word aerial_surface_88, aerial_surface_89, aerial_surface_90, aerial_surface_91
    .word aerial_surface_92, aerial_surface_93, aerial_surface_94, aerial_surface_95
    .word aerial_surface_96, aerial_surface_97, aerial_surface_98, aerial_surface_99
    .word aerial_surface_100, aerial_surface_101, aerial_surface_102, aerial_surface_103
    .word aerial_surface_104, aerial_surface_105, aerial_surface_106, aerial_surface_107
    .word beginner_surface_00, beginner_surface_00, beginner_surface_00
; Extra shared surface word beyond side limit
    .word beginner_surface_00

aerial_surface_00:
    terrain_row $05, $8030
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $83
    t_solid_hi

aerial_surface_18:
    terrain_row $0E, $8030
    t_phase_off
    t_repeat 4, $03
    t_cell $02, $02
    t_repeat 4, $07
    t_cell $02, $02, $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_phase_off
    t_repeat 6, $03
    t_cell $01, $01
    t_repeat 4, $04
    t_cell $01, $01, $03
    t_solid_hi

aerial_surface_19:
    terrain_row $03, $8030
    t_cell $83
    t_phase_off
    t_cell $03
    t_solid_hi

aerial_surface_20:
    terrain_row $03, $8030
    t_two_flats_hi
    t_phase_off
    t_cell $03
    t_solid_hi

aerial_surface_21:
    terrain_row $03, $8030
    t_repeat 3, $83
    t_phase_off
    t_cell $03
    t_solid_hi

aerial_surface_22:
    terrain_row $07, $8048
    t_repeat 4, $83
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 4, $83
    t_drop $4B
    t_phase_off
    t_cell $03
    t_solid_hi

aerial_surface_23:
    terrain_row $07, $8048
    t_repeat 5, $83
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 5, $83
    t_drop $4B
    t_phase_off
    t_cell $03
    t_solid_hi

aerial_surface_24:
    terrain_row $03, $8048
    t_repeat 6, $83
    t_cell $03
    t_solid_hi

aerial_surface_25:
    terrain_row $07, $8048
    t_cell $83
    t_repeat 9, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 7, $83
    t_cell $03
    t_solid_hi

aerial_surface_26:
    terrain_row $07, $8048
    t_two_flats_hi
    t_repeat 9, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 8, $83
    t_cell $03
    t_solid_hi

aerial_surface_27:
    terrain_row $09, $805C
    t_cell $03
    t_two_flats_hi
    t_drop $49
    t_repeat 9, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 3, $03
    t_moving $20
    t_cell $04, $04, $01
    t_repeat 5, $03
    t_solid_hi

aerial_surface_28:
    terrain_row $0D, $805C
    t_two_flats
    t_two_flats_hi
    t_drop $44
    t_repeat 3, $01
    t_two_flats_hi
    t_drop $46
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_repeat 4, $03
    t_moving $20
    t_cell $04, $04, $01
    t_repeat 5, $03
    t_solid_hi

aerial_surface_29:
    terrain_row $12, $805C
    t_moving $03
    t_moving $03
    t_moving $03
    t_two_flats_hi
    t_drop $43
    t_repeat 3, $04
    t_two_flats_hi
    t_drop $45
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$12)
    t_repeat 5, $03
    t_moving $20
    t_cell $04, $04, $01
    t_repeat 5, $03
    t_solid_hi

aerial_surface_30:
    terrain_row $0D, $805C
    t_repeat 4, $03
    t_two_flats_hi
    t_repeat 3, $04
    t_repeat 3, $83
    t_drop $49
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_cell $03
    t_repeat 6, $83
    t_cell $84, $84, $81, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_31:
    terrain_row $0D, $805C
    t_repeat 5, $03
    t_two_flats_hi
    t_repeat 3, $03
    t_repeat 3, $83
    t_drop $49
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_two_flats
    t_repeat 6, $83
    t_cell $84, $84, $81, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_32:
    terrain_row $09, $805C
    t_repeat 6, $03
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 3, $03
    t_repeat 6, $83
    t_cell $84, $84, $81
    t_two_flats_hi
    t_cell $03
    t_solid_hi

aerial_surface_33:
    terrain_row $0A, $805C
    t_repeat 9, $83
    t_checkpoint $02
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $83
    t_repeat 3, $03
    t_repeat 6, $83
    t_cell $84, $84, $81
    t_two_flats_hi
    t_cell $03
    t_solid_hi

aerial_surface_34:
    terrain_row $08, $805C
    t_repeat 10, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_two_flats_hi
    t_checkpoint $22
    t_repeat 3, $03
    t_solid_hi

aerial_surface_35:
    terrain_row $08, $805C
    t_repeat 11, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_36:
    terrain_row $0A, $805C
    t_repeat 6, $03
    t_moving $21
    t_repeat 8, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_37:
    terrain_row $0C, $805C
    t_moving $05
    t_repeat 6, $03
    t_moving $21
    t_repeat 8, $03
    t_cell $83
    ; Y-major branch (+$0C)
    t_moving $05
    t_moving $05
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_38:
    terrain_row $04, $805C
    t_solid_lo
    ; Y-major branch (+$04)
    t_cell $03
    t_moving $05
    t_cell $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_39:
    terrain_row $05, $805C
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$05)
    t_repeat 4, $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_40:
    terrain_row $08, $805C
    t_checkpoint $24
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 5, $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_41:
    terrain_row $07, $805C
    t_cell $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 9, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_42:
    terrain_row $07, $805C
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 10, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_43:
    terrain_row $0A, $805C
    t_repeat 3, $83
    t_checkpoint $24
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 11, $83
    t_checkpoint $04
    t_repeat 3, $03
    t_solid_hi

aerial_surface_44:
    terrain_row $09, $805C
    t_cell $03
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 6, $03
    t_moving $23
    t_repeat 8, $03
    t_solid_hi

aerial_surface_45:
    terrain_row $09, $805C
    t_two_flats
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 7, $03
    t_moving $23
    t_repeat 8, $03
    t_cell $83

aerial_surface_46:
    terrain_row $0E, $805C
    t_moving $06
    t_moving $06
    t_moving $06
    t_repeat 3, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 8, $03
    t_moving $23
    t_solid_lo

aerial_surface_47:
    terrain_row $0E, $8054
    t_cell $03
    t_drop $4D
    t_repeat 3, $03
    t_repeat 3, $83
    t_checkpoint $07
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 4, $03
    t_solid_hi

aerial_surface_48:
    terrain_row $0C, $8054
    t_cell $03
    t_drop $4D
    t_cell $10
    t_two_flats
    t_repeat 5, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_repeat 5, $03
    t_solid_hi

aerial_surface_49:
    terrain_row $0F, $8054
    t_cell $03
    t_drop $4D
    t_cell $10
    t_repeat 3, $03
    t_repeat 5, $83
    t_repeat 4, $03
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$0F)
    t_repeat 6, $03
    t_solid_hi

aerial_surface_50:
    terrain_row $0B, $805C
    t_cell $83, $04
    t_drop $4D
    t_repeat 13, $04
    t_drop $43
    t_cell $04
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $83
    t_repeat 6, $03
    t_solid_hi

aerial_surface_51:
    terrain_row $0A, $8064
    t_two_flats_hi
    t_cell $84
    t_drop $4D
    t_repeat 13, $04
    t_drop $43
    t_cell $04
    ; Y-major branch (+$0A)
    t_two_flats_hi
    t_drop $43
    t_repeat 3, $03
    t_checkpoint $28
    t_repeat 3, $03
    t_solid_hi

aerial_surface_52:
    terrain_row $0B, $805C
    t_repeat 3, $03
    t_drop $47
    t_cell $84
    t_drop $4D
    t_cell $84
    t_repeat 12, $04
    ; Y-major branch (+$0B)
    t_cell $03
    t_two_flats_hi
    t_two_flats
    t_two_flats_hi
    t_repeat 5, $03
    t_checkpoint $29
    t_solid_lo

aerial_surface_53:
    terrain_row $0D, $805C
    t_moving $27
    t_repeat 3, $03
    t_drop $4C
    t_repeat 6, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_moving $27
    t_moving $27
    t_two_flats_hi
    t_two_flats
    t_two_flats_hi
    t_solid_lo

aerial_surface_54:
    terrain_row $12, $8054
    t_repeat 3, $03
    t_drop $4D
    t_moving $0E
    t_moving $0E
    t_drop $4C
    t_repeat 6, $83
    t_checkpoint $08
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$12)
    t_cell $03
    t_drop $4D
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_two_flats_hi
    t_solid_lo

aerial_surface_55:
    terrain_row $0D, $8054
    t_repeat 4, $03
    t_drop $4D
    t_two_flats
    t_drop $4C
    t_repeat 6, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_two_flats
    t_drop $4D
    t_repeat 3, $03
    t_moving $0D
    t_two_flats
    t_two_flats_hi
    t_solid_lo

aerial_surface_56:
    terrain_row $0C, $8084
    t_repeat 5, $07
    t_two_flats
    t_drop $4C
    t_repeat 5, $83
    t_repeat 4, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $07
    t_drop $4E
    t_drop $46
    t_two_flats
    t_drop $4D
    t_repeat 3, $03
    t_moving $0D
    t_two_flats
    t_two_flats_hi
    t_solid_lo

aerial_surface_57:
    terrain_row $0C, $8084
    t_moving $0F
    t_repeat 5, $07
    t_two_flats
    t_drop $4C
    t_repeat 4, $83
    t_solid_lo
    ; Y-major branch (+$0C)
    t_moving $0F
    t_moving $0F
    t_repeat 10, $83
    t_drop $4F
    t_drop $46
    t_solid_lo

aerial_surface_58:
    terrain_row $0F, $808C
    t_cell $04, $04
    t_drop $4E
    t_two_flats
    t_drop $45
    t_repeat 5, $03
    t_drop $47
    t_drop $47
    t_repeat 3, $83
    t_solid_lo
    ; Y-major branch (+$0F)
    t_cell $04
    t_two_flats
    t_repeat 10, $83
    t_drop $4F
    t_drop $46
    t_solid_lo

aerial_surface_59:
    terrain_row $11, $8094
    t_cell $84, $04, $04
    t_drop $50
    t_two_flats
    t_drop $45
    t_checkpoint $25
    t_repeat 5, $03
    t_drop $47
    t_drop $4A
    t_two_flats_hi
    t_solid_lo
    ; Y-major branch (+$11)
    t_cell $84, $84
    t_repeat 11, $83
    t_drop $40
    t_moving $80
    t_solid_lo

aerial_surface_60:
    terrain_row $12, $809C
    t_cell $84, $84, $04, $04
    t_drop $40
    t_cell $13, $13, $03
    t_moving $0A
    t_repeat 3, $03
    t_moving $26
    t_solid_lo
    ; Y-major branch (+$12)
    t_repeat 3, $84
    t_repeat 10, $83
    t_drop $40
    t_checkpoint $10
    t_moving $81
    t_moving $83
    t_solid_lo

aerial_surface_61:
    terrain_row $15, $807C
    t_cell $03, $84, $84
    t_drop $47
    t_drop $4C
    t_cell $04, $04
    t_drop $50
    t_cell $13, $13, $03
    t_moving $0A
    t_repeat 3, $03
    t_moving $26
    t_solid_lo
    ; Y-major branch (+$15)
    t_repeat 3, $03
    t_moving $11
    t_cell $03
    t_moving $8C
    t_moving $8D
    t_moving $8F
    t_moving $92
    t_checkpoint $3D
    t_cell $04
    t_checkpoint $3C
    t_cell $04
    t_checkpoint $3B
    t_cell $04
    t_checkpoint $3A
    t_cell $04
    t_checkpoint $10
    t_moving $82
    t_moving $84
    t_moving $86
    t_cell $03

aerial_surface_62:
    terrain_row $0A, $807C
    t_repeat 4, $83
    t_drop $4C
    t_drop $4C
    t_cell $04, $04
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $83
    t_repeat 3, $03
    t_moving $11
    t_cell $03
    t_moving $8E
    t_moving $90
    t_moving $93
    t_moving $95
    t_checkpoint $3D
    t_cell $04
    t_checkpoint $3C
    t_cell $04
    t_checkpoint $3B
    t_cell $04
    t_checkpoint $3A
    t_cell $04
    t_checkpoint $10
    t_moving $85
    t_moving $87
    t_moving $89

aerial_surface_63:
    terrain_row $0C, $807C
    t_repeat 5, $83
    t_drop $4C
    t_drop $4C
    t_moving $13
    t_moving $13
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $83, $83
    t_repeat 3, $03
    t_moving $11
    t_cell $03
    t_moving $91
    t_moving $94
    t_moving $96
    t_moving $97
    t_checkpoint $3D
    t_cell $04
    t_checkpoint $3C
    t_cell $04
    t_checkpoint $3B
    t_cell $04
    t_checkpoint $3A
    t_cell $04
    t_checkpoint $10
    t_moving $88
    t_moving $8A

aerial_surface_64:
    terrain_row $0A, $80AC
    t_repeat 6, $83
    t_moving $13
    t_moving $13
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 3, $83
    t_drop $50
    t_repeat 3, $03
    t_solid_hi

aerial_surface_65:
    terrain_row $07, $80AC
    t_repeat 7, $83
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 4, $83
    t_drop $50
    t_checkpoint $2C
    t_repeat 3, $03
    t_solid_hi

aerial_surface_66:
    terrain_row $07, $80AC
    t_repeat 8, $83
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 5, $83
    t_drop $50
    t_repeat 3, $03
    t_solid_hi

aerial_surface_67:
    terrain_row $07, $80AC
    t_repeat 9, $83
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 6, $83
    t_drop $50
    t_repeat 3, $03
    t_solid_hi

aerial_surface_68:
    terrain_row $0E, $807C
    t_moving $99
    t_repeat 9, $83
    t_drop $4C
    t_drop $4C
    t_moving $2E
    t_moving $2E
    t_solid_hi
    ; Y-major branch (+$0E)
    t_moving $99
    t_moving $9B
    t_moving $9E
    t_moving $2D
    t_two_flats
    t_moving $12
    t_repeat 3, $03
    t_solid_hi

aerial_surface_69:
    terrain_row $0D, $807C
    t_moving $9A
    t_moving $98
    t_repeat 9, $83
    t_drop $4C
    t_drop $4C
    t_two_flats
    t_solid_hi
    ; Y-major branch (+$0D)
    t_moving $9A
    t_moving $9C
    t_moving $9F
    t_moving $A1
    t_moving $2D
    t_two_flats
    t_moving $12
    t_repeat 3, $03
    t_solid_hi

aerial_surface_70:
    terrain_row $0C, $80AC
    t_moving $15
    t_repeat 9, $03
    t_moving $14
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_moving $15
    t_drop $50
    t_moving $9D
    t_moving $A0
    t_moving $A2
    t_moving $A3
    t_moving $2D
    t_two_flats
    t_moving $12
    t_repeat 3, $03
    t_solid_hi

aerial_surface_71:
    terrain_row $0D, $80AC
    t_cell $03
    t_moving $15
    t_repeat 9, $03
    t_moving $14
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0D)
    t_two_flats
    t_solid_hi

aerial_surface_72:
    terrain_row $0C, $80AC
    t_two_flats
    t_moving $15
    t_repeat 10, $03
    t_moving $14
    t_two_flats
    t_cell $83
    ; Y-major branch (+$0C)
    t_repeat 3, $03
    t_solid_hi

aerial_surface_73:
    terrain_row $09, $80AC
    t_repeat 3, $83
    t_drop $4F
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_74:
    terrain_row $09, $80AC
    t_repeat 4, $83
    t_drop $4F
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_two_flats_hi
    t_checkpoint $30
    t_repeat 3, $03
    t_solid_hi

aerial_surface_75:
    terrain_row $15, $80AC
    t_repeat 5, $83
    t_drop $4F
    t_checkpoint $16
    t_repeat 3, $03
    t_solid_hi

aerial_surface_76:
    terrain_row $09, $80AC
    t_repeat 6, $83
    t_drop $4F
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $83
    t_repeat 3, $83
    t_repeat 8, $03
    t_solid_hi

aerial_surface_77:
    terrain_row $09, $80AC
    t_repeat 7, $83
    t_drop $4F
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$09)
    t_repeat 10, $83
    t_checkpoint $31
    t_repeat 3, $03
    t_solid_hi

aerial_surface_78:
    terrain_row $0B, $80AC
    t_repeat 8, $83
    t_drop $4F
    t_checkpoint $2F
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_repeat 11, $83
    t_repeat 3, $03
    t_solid_hi

aerial_surface_79:
    terrain_row $21, $80AC
    t_cell $03
    t_repeat 8, $83
    t_drop $4F
    t_repeat 3, $03
    t_solid_hi

aerial_surface_80:
    terrain_row $16, $80AC
    t_two_flats
    t_repeat 8, $83
    t_drop $4F
    t_repeat 3, $03
    t_solid_hi

aerial_surface_81:
    terrain_row $0B, $80AC
    t_repeat 3, $03
    t_repeat 8, $83
    t_drop $4F
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $03, $03
    t_repeat 3, $03
    t_moving $1B
    t_repeat 3, $03
    t_moving $32
    t_two_flats
    t_moving $1A
    t_repeat 4, $03
    t_solid_hi

aerial_surface_82:
    terrain_row $0D, $80AC
    t_cell $83
    t_repeat 3, $03
    t_drop $4F
    t_repeat 8, $83
    t_moving $17
    t_two_flats
    t_cell $83
    ; Y-major branch (+$0D)
    t_cell $83
    t_solid_hi

aerial_surface_83:
    terrain_row $0E, $8088
    t_cell $04, $04
    t_drop $61
    t_repeat 3, $03
    t_drop $4F
    t_repeat 8, $03
    t_moving $17
    t_solid_lo
    ; Y-major branch (+$0E)
    t_cell $04
    t_solid_hi

aerial_surface_84:
    terrain_row $10, $8088
    t_cell $03
    t_moving $18
    t_cell $03
    t_drop $61
    t_repeat 3, $03
    t_drop $4F
    t_repeat 8, $03
    t_moving $17
    t_solid_lo
    ; Y-major branch (+$10)
    t_cell $10, $04
    t_solid_hi

aerial_surface_85:
    terrain_row $0E, $8088
    t_repeat 4, $10
    t_drop $61
    t_repeat 3, $03
    t_drop $4F
    t_repeat 8, $03
    t_moving $17
    t_solid_lo
    ; Y-major branch (+$0E)
    t_cell $10, $10, $04
    t_solid_hi

aerial_surface_86:
    terrain_row $14, $8088
    t_cell $83
    t_escape $41
    t_escape $41
    t_escape $41
    t_escape $41
    t_drop $61
    t_repeat 3, $03
    t_drop $4F
    t_repeat 8, $03
    t_moving $17
    ; Y-major branch (+$14)
    t_cell $83
    t_drop $4D
    t_cell $07, $07
    t_solid_hi

aerial_surface_87:
    terrain_row $0A, $80AC
    t_repeat 6, $83
    t_checkpoint $1C
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0A)
    t_two_flats_hi
    t_drop $49
    t_cell $07, $07
    t_solid_hi

aerial_surface_88:
    terrain_row $08, $80AC
    t_repeat 7, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 3, $83
    t_drop $45
    t_cell $07, $07
    t_solid_hi

aerial_surface_89:
    terrain_row $08, $80AC
    t_repeat 8, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 4, $83
    t_drop $46
    t_cell $07, $07
    t_solid_hi

aerial_surface_90:
    terrain_row $08, $80AC
    t_repeat 9, $83
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 5, $83
    t_cell $02, $02
    t_solid_hi

aerial_surface_91:
    terrain_row $0E, $80AC
    t_repeat 6, $03
    t_moving $34
    t_cell $03
    t_two_flats_hi
    t_checkpoint $35
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 3, $03
    t_moving $33
    t_two_flats
    t_moving $1E
    t_moving $1E
    t_solid_hi

aerial_surface_92:
    terrain_row $10, $80AC
    t_moving $1F
    t_moving $1F
    t_repeat 5, $03
    t_moving $34
    t_cell $03
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$10)
    t_moving $1F
    t_repeat 3, $03
    t_moving $33
    t_repeat 4, $03
    t_solid_hi

aerial_surface_93:
    terrain_row $0C, $80AC
    t_cell $83
    t_two_flats
    t_repeat 5, $83
    t_two_flats
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $83
    t_solid_hi

aerial_surface_94:
    terrain_row $0C, $80AC
    t_two_flats_hi
    t_two_flats
    t_repeat 5, $83
    t_two_flats
    t_two_flats_hi
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0C)
    t_cell $83
    t_solid_hi

aerial_surface_95:
    terrain_row $1B, $80AC
    t_cell $03
    t_two_flats_hi
    t_two_flats
    t_repeat 5, $83
    t_repeat 3, $03
    t_moving $1D
    t_solid_lo

aerial_surface_96:
    terrain_row $0D, $80AC
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_repeat 5, $83
    t_repeat 3, $03
    t_moving $1D
    t_solid_lo
    ; Y-major branch (+$0D)
    t_cell $03
    t_repeat 4, $03
    t_moving $0C
    t_cell $03
    t_solid_hi

aerial_surface_97:
    terrain_row $39, $80AC
    t_cell $83
    t_two_flats
    t_two_flats_hi
    t_moving $36
    t_moving $36
    t_solid_hi

aerial_surface_98:
    terrain_row $2D, $80AC
    t_two_flats_hi
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_solid_hi

aerial_surface_99:
    terrain_row $24, $80AC
    t_repeat 3, $83
    t_two_flats
    t_two_flats_hi
    t_two_flats
    t_solid_hi

aerial_surface_100:
    terrain_row $1A, $80AC
    t_repeat 4, $83
    t_two_flats
    t_moving $19
    t_cell $03
    t_moving $37
    t_moving $37
    t_solid_hi

aerial_surface_101:
    terrain_row $0B, $80AC
    t_repeat 5, $83
    t_two_flats
    t_moving $19
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$0B)
    t_cell $83, $83, $83, $83
    t_repeat 6, $83
    t_moving $38
    t_moving $38
    t_solid_hi

aerial_surface_102:
    terrain_row $05, $80A4
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$05)
    t_repeat 8, $03
    t_drop $4D
    t_repeat 3, $83
    t_two_flats
    t_solid_hi

aerial_surface_103:
    terrain_row $07, $80AC
    t_cell $1C
    t_drop $43
    t_cell $03
    t_solid_hi
    ; Y-major branch (+$07)
    t_repeat 9, $1C
    t_drop $43
    t_cell $03
    t_two_flats_hi
    t_drop $4D
    t_moving $09
    t_moving $09
    t_solid_hi

aerial_surface_104:
    terrain_row $0D, $80A4
    t_cell $1C, $1C, $03
    t_solid_hi

aerial_surface_105:
    terrain_row $05, $80A4
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $83, $1C
    t_drop $4D
    t_repeat 9, $1C
    t_repeat 5, $03
    t_solid_hi

aerial_surface_106:
    terrain_row $05, $80A4
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_cell $83, $03
    t_drop $4D
    t_repeat 10, $1C
    t_drop $43
    t_cell $03
    t_solid_hi

aerial_surface_107:
    terrain_row $05, $80AC
    t_cell $83
    t_solid_hi
    ; Y-major branch (+$05)
    t_two_flats_hi
    t_repeat 12, $03
    t_solid_hi
; Trailing $FF page-alignment slack (3 bytes EU, 8 bytes US) before pattern_masks
; is emitted automatically by the `align = $100` BANK1_MASKS segment.

; Bank 1: Terrain and checkpoint directories, Practice lists, height delta columns.

; Index each course by twice max(x,y). The row starts with a direction
; offset and a little-endian base height; controls follow at +3 or +offset.
terrain_directories:  .word practice_terrain_rows, beginner_terrain_rows, intermediate_terrain_rows, aerial_terrain_rows
    .word silly_terrain_rows, ultimate_terrain_rows

checkpoint_directories:  .word practice_checkpoint_remap, beginner_checkpoint_remap, intermediate_checkpoint_remap
    .word aerial_checkpoint_remap, silly_checkpoint_remap, ultimate_checkpoint_remap

practice_terrain_rows:  .word practice_surface_00, practice_surface_00, practice_surface_00, practice_surface_00
    .word practice_surface_00, practice_surface_00, practice_surface_00, practice_surface_07
    .word practice_surface_08, practice_surface_09, practice_surface_10, practice_surface_11
    .word practice_surface_12, practice_surface_13, practice_surface_14, practice_surface_15
    .word practice_surface_16, practice_surface_17, practice_surface_18, practice_surface_19
    .word practice_surface_20, practice_surface_21, practice_surface_22, practice_surface_23
    .word practice_surface_24, practice_surface_25, practice_surface_26, practice_surface_27
    .word practice_surface_28, practice_surface_29, practice_surface_30, practice_surface_31
    .word practice_surface_32, practice_surface_33, practice_surface_34, practice_surface_35
    .word practice_surface_36, practice_surface_37, practice_surface_38, practice_surface_39
    .word practice_surface_40, practice_surface_41, practice_surface_42, practice_surface_43
    .word practice_surface_44, practice_surface_45, practice_surface_46, practice_surface_47
    .word practice_surface_48, practice_surface_49, practice_surface_50, practice_surface_51
    .word practice_surface_52, practice_surface_53, practice_surface_54, practice_surface_55
    .word practice_surface_56, practice_surface_57, practice_surface_58, practice_surface_59
    .word practice_surface_60, practice_surface_61, practice_surface_62, practice_surface_63
    .word practice_surface_64, practice_surface_65, practice_surface_66, practice_surface_67
    .word practice_surface_68, practice_surface_69, practice_surface_70, practice_surface_71
    .word practice_surface_72, practice_surface_73, practice_surface_74

practice_surface_00:
    terrain_row $03, $8000
    t_solid_hi

practice_surface_07:
    terrain_row $03, $8008
    t_cell $00
    t_solid_hi

practice_surface_08:
    terrain_row $03, $8010
    t_cell $00, $00
    t_solid_hi

practice_surface_09:
    terrain_row $03, $8018
    t_repeat 3, $00
    t_solid_hi

practice_surface_10:
    terrain_row $08, $8018
    t_moving $00
    t_repeat 3, $02
    t_solid_hi
    ; Y-major branch (+$08)
    t_moving $00
    t_repeat 3, $01
    t_solid_hi

practice_surface_11:
    terrain_row $09, $8018
    t_cell $03
    t_moving $01
    t_repeat 3, $02
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $03
    t_moving $00
    t_repeat 3, $01
    t_solid_hi

practice_surface_12:
    terrain_row $09, $8018
    t_two_flats
    t_moving $01
    t_repeat 3, $02
    t_solid_hi
    ; Y-major branch (+$09)
    t_two_flats
    t_moving $00
    t_repeat 3, $01
    t_solid_hi

practice_surface_13:
    terrain_row $0D, $8020
    t_cell $00
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    t_repeat 3, $00
    t_solid_hi
    ; Y-major branch (+$0D)
    t_cell $00
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02
    t_repeat 3, $00
    t_solid_hi

practice_surface_14:
    terrain_row $0E, $8028
    t_cell $00, $00
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    t_repeat 3, $00
    t_solid_hi
    ; Y-major branch (+$0E)
    t_cell $00, $00
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02
    t_repeat 3, $00
    t_solid_hi

practice_surface_15:
    terrain_row $0E, $8030
    t_repeat 3, $00
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    t_repeat 3, $00
    t_solid_hi
    ; Y-major branch (+$0E)
    t_repeat 3, $00
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02
    t_repeat 3, $00
    t_solid_hi

practice_surface_16:
    terrain_row $11, $8030
    t_cell $03
    t_repeat 3, $02
    t_repeat 3, $03
    t_repeat 3, $02
    t_checkpoint $01
    t_repeat 3, $03
    t_repeat 3, $02
    t_cell $83
    ; Y-major branch (+$11)
    t_cell $03
    t_repeat 3, $01
    t_repeat 3, $03
    t_repeat 3, $01
    t_checkpoint $00
    t_repeat 3, $03
    t_repeat 3, $01
    t_cell $83

practice_surface_17:
    terrain_row $0F, $8030
    t_two_flats
    t_repeat 3, $02
    t_repeat 3, $03
    t_repeat 3, $02
    t_two_flats
    t_moving $01
    t_repeat 3, $02
    ; Y-major branch (+$0F)
    t_two_flats
    t_repeat 3, $01
    t_repeat 3, $03
    t_repeat 3, $01
    t_two_flats
    t_moving $00
    t_repeat 3, $01

practice_surface_18:
    terrain_row $13, $8030
    t_repeat 3, $03
    t_repeat 3, $02
    t_two_flats
    t_drop $4B
    t_cell $03
    t_repeat 3, $02
    t_cell $03
    t_drop $4C
    t_cell $03
    t_moving $01
    t_repeat 3, $02
    ; Y-major branch (+$13)
    t_repeat 3, $03
    t_repeat 3, $01
    t_two_flats
    t_drop $4B
    t_cell $03
    t_repeat 3, $01
    t_cell $03
    t_drop $4C
    t_cell $03
    t_moving $00
    t_repeat 3, $01

practice_surface_19:
    terrain_row $0F, $8038
    t_cell $80
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    t_repeat 3, $80
    t_repeat 3, $01
    t_cell $00
    ; Y-major branch (+$0F)
    t_cell $80
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02
    t_repeat 3, $80
    t_repeat 3, $02
    t_cell $00

practice_surface_20:
    terrain_row $0F, $8040
    t_cell $80, $80
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    t_repeat 3, $80
    t_repeat 3, $01
    ; Y-major branch (+$0F)
    t_cell $80, $80
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02
    t_repeat 3, $80
    t_repeat 3, $02

practice_surface_21:
    terrain_row $10, $8048
    t_cell $00, $80, $80
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    t_repeat 3, $80
    t_cell $01, $01
    ; Y-major branch (+$10)
    t_cell $00, $80, $80
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02
    t_repeat 3, $80
    t_cell $02, $02

practice_surface_22:
    terrain_row $15, $8060
    t_cell $03
    t_drop $50
    t_repeat 3, $03
    t_drop $4A
    t_checkpoint $07
    t_repeat 3, $03
    t_repeat 3, $02
    t_checkpoint $03
    t_repeat 3, $03
    t_repeat 3, $02
    t_cell $03
    ; Y-major branch (+$15)
    t_cell $03
    t_drop $50
    t_repeat 3, $03
    t_drop $4A
    t_checkpoint $06
    t_repeat 3, $03
    t_repeat 3, $01
    t_checkpoint $02
    t_repeat 3, $03
    t_repeat 3, $01
    t_cell $03

practice_surface_23:
    terrain_row $13, $8060
    t_cell $10, $03
    t_drop $50
    t_repeat 3, $03
    t_drop $4A
    t_moving $07
    t_two_flats
    t_repeat 3, $02
    t_two_flats
    t_moving $03
    t_repeat 3, $02
    ; Y-major branch (+$13)
    t_cell $10, $03
    t_drop $50
    t_repeat 3, $03
    t_drop $4A
    t_moving $06
    t_two_flats
    t_repeat 3, $01
    t_two_flats
    t_moving $02
    t_repeat 3, $01

practice_surface_24:
    terrain_row $14, $8060
    t_cell $10, $10
    t_drop $42
    t_cell $03
    t_drop $49
    t_repeat 3, $03
    t_drop $4A
    t_moving $07
    t_two_flats
    t_repeat 3, $02
    t_repeat 3, $03
    t_cell $02, $02
    ; Y-major branch (+$14)
    t_cell $10, $10
    t_drop $42
    t_cell $03
    t_drop $49
    t_repeat 3, $03
    t_drop $4A
    t_moving $06
    t_two_flats
    t_repeat 3, $01
    t_repeat 3, $03
    t_cell $01, $01

practice_surface_25:
    terrain_row $11, $8060
    t_two_flats
    t_drop $44
    t_cell $03
    t_drop $45
    t_two_flats
    t_two_flats_hi
    t_drop $46
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    t_cell $00
    ; Y-major branch (+$11)
    t_two_flats
    t_drop $44
    t_cell $03
    t_drop $45
    t_two_flats
    t_two_flats_hi
    t_drop $46
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02
    t_cell $00

practice_surface_26:
    terrain_row $10, $8060
    t_repeat 3, $03
    t_drop $44
    t_two_flats
    t_repeat 3, $83
    t_drop $45
    t_repeat 3, $01
    t_repeat 3, $00
    t_repeat 3, $01
    ; Y-major branch (+$10)
    t_repeat 3, $03
    t_drop $44
    t_two_flats
    t_repeat 3, $83
    t_drop $45
    t_repeat 3, $02
    t_repeat 3, $00
    t_repeat 3, $02

practice_surface_27:
    terrain_row $11, $8060
    t_repeat 3, $03
    t_cell $10
    t_drop $44
    t_two_flats
    t_repeat 3, $83
    t_drop $43
    t_repeat 3, $01
    t_repeat 3, $00
    t_cell $01, $01
    ; Y-major branch (+$11)
    t_repeat 3, $03
    t_cell $10
    t_drop $44
    t_two_flats
    t_repeat 3, $83
    t_drop $43
    t_repeat 3, $02
    t_repeat 3, $00
    t_cell $02, $02

practice_surface_28:
    terrain_row $0D, $8060
    t_repeat 4, $03
    t_repeat 6, $02
    t_moving $05
    t_two_flats
    t_repeat 3, $02
    t_cell $03
    ; Y-major branch (+$0D)
    t_repeat 4, $03
    t_repeat 6, $01
    t_moving $04
    t_two_flats
    t_repeat 3, $01
    t_cell $03

practice_surface_29:
    terrain_row $0C, $8060
    t_repeat 5, $03
    t_repeat 6, $02
    t_moving $05
    t_two_flats
    t_repeat 3, $02
    ; Y-major branch (+$0C)
    t_repeat 5, $03
    t_repeat 6, $01
    t_moving $04
    t_two_flats
    t_repeat 3, $01

practice_surface_30:
    terrain_row $0C, $8060
    t_repeat 6, $03
    t_repeat 6, $02
    t_moving $05
    t_two_flats
    t_cell $02, $02
    ; Y-major branch (+$0C)
    t_repeat 6, $03
    t_repeat 6, $01
    t_moving $04
    t_two_flats
    t_cell $01, $01

practice_surface_31:
    terrain_row $0B, $8060
    t_repeat 7, $03
    t_repeat 6, $02
    t_moving $05
    t_two_flats
    t_cell $02
    ; Y-major branch (+$0B)
    t_repeat 7, $03
    t_repeat 6, $01
    t_moving $04
    t_two_flats
    t_cell $01

practice_surface_32:
    terrain_row $0A, $8060
    t_repeat 8, $03
    t_repeat 6, $02
    t_moving $05
    t_solid_lo
    ; Y-major branch (+$0A)
    t_repeat 8, $03
    t_repeat 6, $01
    t_moving $04
    t_solid_lo

practice_surface_33:
    terrain_row $13, $8060
    t_moving $0E
    t_moving $0E
    t_checkpoint $09
    t_repeat 3, $03
    t_clear_cp
    t_repeat 4, $03
    t_repeat 6, $02
    t_moving $05
    t_solid_lo
    ; Y-major branch (+$13)
    t_moving $0E
    t_moving $0E
    t_checkpoint $08
    t_repeat 3, $03
    t_clear_cp
    t_repeat 4, $03
    t_repeat 6, $01
    t_moving $04
    t_solid_lo

practice_surface_34:
    terrain_row $08, $8060
    t_repeat 3, $03
    t_moving $09
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 3, $03
    t_moving $08
    t_solid_hi

practice_surface_35:
    terrain_row $08, $8060
    t_repeat 4, $03
    t_moving $0B
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 4, $03
    t_moving $0A
    t_solid_hi

practice_surface_36:
    terrain_row $08, $8060
    t_repeat 5, $03
    t_moving $0B
    t_solid_hi
    ; Y-major branch (+$08)
    t_repeat 5, $03
    t_moving $0A
    t_solid_hi

practice_surface_37:
    terrain_row $10, $8068
    t_repeat 3, $04
    t_cell $0A
    t_two_flats
    t_moving $0B
    t_cell $03
    t_repeat 4, $83
    t_drop $41
    t_repeat 3, $03
    t_solid_hi
    ; Y-major branch (+$10)
    t_cell $04
    t_repeat 5, $03
    t_moving $0A
    t_cell $03
    t_repeat 4, $83
    t_drop $41
    t_repeat 3, $03
    t_solid_hi

practice_surface_38:
    terrain_row $11, $806C
    t_repeat 3, $01
    t_cell $0B, $07
    t_two_flats
    t_moving $0B
    t_cell $03
    t_repeat 4, $83
    t_drop $41
    t_repeat 3, $03
    t_cell $83
    ; Y-major branch (+$11)
    t_cell $01, $04
    t_repeat 5, $03
    t_moving $0A
    t_cell $03
    t_repeat 4, $83
    t_drop $41
    t_repeat 3, $03
    t_cell $83

practice_surface_39:
    terrain_row $0E, $806C
    t_repeat 4, $03
    t_cell $02, $07
    t_two_flats
    t_moving $0B
    t_repeat 4, $83
    t_drop $41
    t_solid_lo
    ; Y-major branch (+$0E)
    t_cell $03, $01, $04
    t_repeat 5, $03
    t_moving $0A
    t_repeat 4, $83
    t_drop $41
    t_solid_lo

practice_surface_40:
    terrain_row $0E, $806C
    t_repeat 5, $05
    t_cell $0C, $07
    t_two_flats
    t_moving $0D
    t_repeat 4, $83
    t_drop $41
    t_solid_lo
    ; Y-major branch (+$0E)
    t_cell $05
    t_drop $46
    t_cell $03, $01, $04
    t_repeat 5, $03
    t_moving $0C
    t_repeat 4, $83
    t_drop $41
    t_solid_lo

practice_surface_41:
    terrain_row $0A, $8068
    t_repeat 7, $06
    t_cell $0D
    t_two_flats
    t_moving $0D
    t_solid_hi
    ; Y-major branch (+$0A)
    t_cell $06
    t_drop $46
    t_cell $05
    t_drop $46
    t_cell $03, $01, $04
    t_repeat 5, $03
    t_moving $0C
    t_solid_hi

practice_surface_42:
    terrain_row $08, $8060
    t_repeat 11, $03
    t_moving $0D
    t_solid_hi
    ; Y-major branch (+$08)
    t_cell $03
    t_drop $4D
    t_cell $06
    t_drop $46
    t_cell $05
    t_drop $46
    t_cell $17
    t_drop $41
    t_cell $0F, $0E
    t_repeat 5, $03
    t_moving $0C
    t_solid_hi

practice_surface_43:
    terrain_row $09, $8068
    t_cell $07
    t_repeat 11, $03
    t_moving $0D
    t_solid_hi
    ; Y-major branch (+$09)
    t_cell $07, $07
    t_drop $41
    t_cell $19
    t_drop $46
    t_cell $18
    t_drop $41
    t_cell $0F, $0E
    t_repeat 6, $03
    t_moving $0C
    t_solid_hi

practice_surface_44:
    terrain_row $0A, $806C
    t_cell $02, $07
    t_repeat 11, $03
    t_moving $0D
    t_solid_hi
    ; Y-major branch (+$0A)
    t_repeat 3, $02
    t_cell $18
    t_drop $41
    t_cell $0F, $0E
    t_repeat 7, $03
    t_moving $0C
    t_solid_hi

practice_surface_45:
    terrain_row $10, $806C
    t_cell $08
    t_drop $46
    t_cell $02, $07
    t_checkpoint $0F
    t_repeat 6, $03
    t_checkpoint $0D
    t_repeat 6, $03
    t_solid_hi
    ; Y-major branch (+$10)
    t_repeat 4, $08
    t_cell $0F, $0E
    t_repeat 8, $03
    t_moving $0C
    t_solid_hi

practice_surface_46:
    terrain_row $0E, $8068
    t_cell $09
    t_drop $46
    t_cell $08
    t_drop $46
    t_cell $02, $07
    t_repeat 3, $03
    t_moving $0F
    t_solid_hi
    ; Y-major branch (+$0E)
    t_cell $09
    t_checkpoint $11
    t_cell $09, $09
    t_checkpoint $0E
    t_cell $09, $09, $0E
    t_repeat 10, $03
    t_cell $83

practice_surface_47:
    terrain_row $0F, $8068
    t_cell $83, $09
    t_drop $46
    t_cell $08
    t_drop $46
    t_cell $02, $07, $10
    t_two_flats
    t_moving $0F
    t_solid_hi
    ; Y-major branch (+$0F)
    t_cell $83
    t_solid_hi

practice_surface_48:
    terrain_row $10, $8068
    t_cell $04, $04
    t_drop $41
    t_cell $0F, $17, $23, $20
    t_repeat 3, $10
    t_checkpoint $0F
    t_cell $10
    t_solid_hi
    ; Y-major branch (+$10)
    t_cell $04
    t_checkpoint $11
    t_solid_hi

practice_surface_49:
    terrain_row $13, $806C
    t_repeat 3, $01
    t_cell $17, $25
    t_drop $4D
    t_cell $22, $20
    t_drop $4D
    t_drop $58
    t_repeat 3, $10
    t_checkpoint $0F
    t_cell $10
    t_two_flats_hi
    t_solid_lo
    ; Y-major branch (+$13)
    t_cell $01
    t_checkpoint $11
    t_cell $04
    t_solid_hi

practice_surface_50:
    terrain_row $11, $806C
    t_repeat 4, $03
    t_cell $24
    t_repeat 3, $20
    t_drop $4A
    t_cell $10, $10
    t_checkpoint $0F
    t_cell $10, $03
    t_two_flats_hi
    t_solid_lo
    ; Y-major branch (+$11)
    t_cell $03, $01
    t_checkpoint $11
    t_cell $04
    t_drop $4D
    t_repeat 5, $83
    t_checkpoint $14
    t_repeat 11, $03

practice_surface_51:
    terrain_row $13, $806C
    t_cell $05
    t_checkpoint $11
    t_repeat 4, $05
    t_cell $21
    t_repeat 3, $20
    t_drop $48
    t_drop $58
    t_checkpoint $10
    t_repeat 4, $10
    t_two_flats_hi
    t_solid_lo
    ; Y-major branch (+$13)
    t_cell $05
    t_drop $46
    t_cell $03, $01
    t_checkpoint $12
    t_cell $04
    t_drop $4D
    t_repeat 5, $83
    t_checkpoint $14
    t_solid_lo

practice_surface_52:
    terrain_row $06, $806C
    t_repeat 16, $83
    t_cell $03
    ; Y-major branch (+$06)
    t_cell $83, $05
    t_drop $46
    t_cell $03, $01
    t_checkpoint $12
    t_cell $04
    t_drop $4D
    t_repeat 5, $83
    t_checkpoint $14
    t_solid_lo

practice_surface_53:
    terrain_row $0F, $8070
    t_cell $07
    t_drop $4D
    t_repeat 7, $83
    t_checkpoint $15
    t_cell $03
    t_repeat 4, $32
    t_checkpoint $1D
    t_solid_lo
    ; Y-major branch (+$0F)
    t_cell $07
    t_checkpoint $12
    t_cell $07, $2B, $03, $29
    t_drop $4D
    t_cell $2C
    t_drop $4D
    t_drop $58
    t_repeat 5, $83
    t_checkpoint $16
    t_solid_lo

practice_surface_54:
    terrain_row $10, $8074
    t_cell $02
    t_checkpoint $12
    t_cell $07
    t_drop $4D
    t_repeat 7, $83
    t_checkpoint $1F
    t_cell $03
    t_repeat 3, $33
    t_solid_lo
    ; Y-major branch (+$10)
    t_cell $02
    t_checkpoint $12
    t_cell $02, $02, $30, $2F
    t_drop $4A
    t_cell $2E
    t_drop $57
    t_cell $2D
    t_drop $47
    t_drop $58
    t_repeat 5, $83
    t_checkpoint $16
    t_solid_lo

practice_surface_55:
    terrain_row $12, $8074
    t_cell $08
    t_drop $46
    t_cell $02
    t_checkpoint $12
    t_cell $07
    t_drop $4D
    t_repeat 6, $83
    t_checkpoint $15
    t_two_flats
    t_repeat 3, $34
    t_solid_lo
    ; Y-major branch (+$12)
    t_cell $08
    t_checkpoint $12
    t_repeat 3, $08
    t_cell $2A
    t_drop $4D
    t_cell $2E
    t_drop $57
    t_cell $2D, $2D
    t_drop $48
    t_repeat 5, $83
    t_checkpoint $16
    t_solid_lo

practice_surface_56:
    terrain_row $14, $8070
    t_cell $09
    t_drop $46
    t_cell $08
    t_drop $46
    t_cell $02
    t_checkpoint $13
    t_cell $07
    t_drop $4D
    t_repeat 7, $83
    t_checkpoint $15
    t_cell $03
    t_repeat 3, $35
    t_two_flats
    ; Y-major branch (+$14)
    t_cell $09
    t_checkpoint $13
    t_cell $09, $09
    t_checkpoint $12
    t_cell $09, $09, $31
    t_repeat 3, $2D
    t_drop $4C
    t_repeat 5, $83
    t_checkpoint $17
    t_solid_lo

practice_surface_57:
    terrain_row $14, $8070
    t_cell $83
    t_checkpoint $13
    t_cell $09
    t_drop $46
    t_cell $08
    t_drop $46
    t_cell $02
    t_checkpoint $13
    t_cell $07
    t_drop $4D
    t_repeat 7, $83
    t_checkpoint $1A
    t_solid_lo
    ; Y-major branch (+$14)
    t_cell $83
    t_drop $43
    t_repeat 12, $83
    t_checkpoint $17
    t_solid_lo

practice_surface_58:
    terrain_row $12, $8070
    t_cell $04
    t_checkpoint $13
    t_cell $04
    t_drop $41
    t_cell $0F, $17, $23, $20
    t_drop $4D
    t_repeat 5, $83
    t_checkpoint $1A
    t_solid_lo
    ; Y-major branch (+$12)
    t_cell $04
    t_repeat 13, $83
    t_checkpoint $17
    t_solid_lo

practice_surface_59:
    terrain_row $11, $8074
    t_repeat 3, $01
    t_cell $17, $25
    t_drop $4D
    t_cell $22, $20
    t_drop $47
    t_drop $58
    t_repeat 5, $83
    t_checkpoint $1A
    t_solid_lo
    ; Y-major branch (+$11)
    t_cell $01
    t_checkpoint $13
    t_cell $04
    t_repeat 12, $83
    t_checkpoint $17
    t_solid_lo

practice_surface_60:
    terrain_row $11, $8074
    t_cell $03
    t_checkpoint $13
    t_repeat 3, $03
    t_cell $24
    t_repeat 3, $20
    t_drop $48
    t_repeat 5, $83
    t_checkpoint $1F
    t_solid_lo
    ; Y-major branch (+$11)
    t_cell $03, $01
    t_checkpoint $13
    t_cell $04
    t_repeat 6, $83
    t_checkpoint $18
    t_repeat 4, $32
    t_solid_lo

practice_surface_61:
    terrain_row $13, $8074
    t_cell $05
    t_checkpoint $13
    t_repeat 4, $05
    t_cell $21
    t_repeat 3, $20
    t_drop $4C
    t_drop $41
    t_drop $58
    t_repeat 3, $83
    t_checkpoint $1F
    t_solid_lo
    ; Y-major branch (+$13)
    t_cell $05
    t_checkpoint $13
    t_drop $46
    t_cell $03, $01, $04
    t_repeat 6, $83
    t_checkpoint $18
    t_repeat 3, $33
    t_solid_lo

practice_surface_62:
    terrain_row $09, $8074
    t_repeat 13, $83
    t_drop $46
    t_checkpoint $1F
    t_solid_lo
    ; Y-major branch (+$09)
    t_cell $83
    t_checkpoint $13
    t_cell $05
    t_drop $46
    t_cell $03, $01, $04
    t_repeat 6, $83
    t_checkpoint $19
    t_cell $03
    t_repeat 3, $34
    t_solid_lo

practice_surface_63:
    terrain_row $09, $8074
    t_repeat 14, $83
    t_drop $46
    t_checkpoint $1F
    t_solid_lo
    ; Y-major branch (+$09)
    t_two_flats_hi
    t_checkpoint $13
    t_cell $05
    t_drop $46
    t_cell $03, $01, $04
    t_repeat 6, $83
    t_checkpoint $19
    t_repeat 3, $35
    t_solid_lo

practice_surface_64:
    terrain_row $09, $8074
    t_repeat 14, $83
    t_drop $46
    t_checkpoint $1F
    t_solid_lo
    ; Y-major branch (+$09)
    t_repeat 3, $83
    t_checkpoint $13
    t_cell $05
    t_drop $46
    t_cell $03, $01, $04
    t_repeat 6, $83
    t_checkpoint $19
    t_solid_lo

practice_surface_65:
    terrain_row $0D, $8070
    t_cell $03
    t_checkpoint $1E
    t_repeat 10, $03
    t_checkpoint $1F
    t_repeat 4, $32
    t_solid_lo
    ; Y-major branch (+$0D)
    t_cell $03
    t_drop $45
    t_two_flats_hi
    t_checkpoint $13
    t_cell $03
    t_drop $47
    t_cell $05
    t_drop $46
    t_cell $03, $01, $04
    t_repeat 6, $83
    t_checkpoint $19
    t_solid_lo

practice_surface_66:
    terrain_row $0D, $8070
    t_cell $03
    t_checkpoint $1E
    t_repeat 11, $03
    t_checkpoint $1F
    t_repeat 3, $33
    t_solid_lo
    ; Y-major branch (+$0D)
    t_cell $03
    t_checkpoint $1E
    t_cell $03
    t_drop $45
    t_two_flats_hi
    t_checkpoint $13
    t_cell $03
    t_drop $47
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_drop $44
    t_cell $03
    t_drop $47
    t_cell $83
    t_checkpoint $1B
    t_solid_lo

practice_surface_67:
    terrain_row $0A, $8070
    t_repeat 13, $83
    t_checkpoint $1E
    t_cell $03
    t_repeat 3, $34
    ; Y-major branch (+$0A)
    t_cell $83
    t_checkpoint $1E
    t_two_flats
    t_drop $45
    t_two_flats_hi
    t_checkpoint $13
    t_cell $03
    t_drop $47
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_drop $44
    t_cell $03
    t_drop $47
    t_cell $83
    t_checkpoint $1B
    t_solid_lo

practice_surface_68:
    terrain_row $09, $8070
    t_repeat 14, $83
    t_checkpoint $1E
    t_repeat 3, $35
    ; Y-major branch (+$09)
    t_two_flats_hi
    t_checkpoint $1C
    t_repeat 5, $03
    t_checkpoint $13
    t_drop $41
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_drop $44
    t_cell $03
    t_drop $47
    t_cell $83
    t_checkpoint $1B
    t_two_flats
    t_two_flats_hi

practice_surface_69:
    terrain_row $08, $8070
    t_repeat 15, $83
    t_checkpoint $1E
    t_solid_lo
    ; Y-major branch (+$08)
    t_repeat 3, $83
    t_checkpoint $1C
    t_repeat 5, $03
    t_drop $41
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_checkpoint $1B
    t_repeat 4, $03
    t_cell $83

practice_surface_70:
    terrain_row $08, $8060
    t_repeat 16, $83
    t_moving $1E
    t_cell $03
    ; Y-major branch (+$08)
    t_repeat 8, $83
    t_cell $03
    t_drop $48
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_checkpoint $1B
    t_solid_lo

practice_surface_71:
    terrain_row $04, $8060
    t_solid_hi
    ; Y-major branch (+$04)
    t_repeat 9, $83
    t_cell $03
    t_drop $48
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_drop $51
    t_cell $03
    t_solid_hi

practice_surface_72:
    terrain_row $04, $8060
    t_solid_hi
    ; Y-major branch (+$04)
    t_repeat 10, $83
    t_cell $03
    t_drop $48
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_drop $51
    t_two_flats

practice_surface_73:
    terrain_row $04, $8060
    t_solid_hi
    ; Y-major branch (+$04)
    t_repeat 11, $83
    t_cell $03
    t_drop $48
    t_cell $1D
    t_drop $46
    t_cell $1C, $1B, $1A
    t_drop $51
    t_cell $03

practice_surface_74:
    terrain_row $03, $8000
    t_solid_lo

x_drop_lo:  .byte $04, $00, $04, $00, $00, $00, $00, $08, $FC, $F8, $08, $04, $04, $08, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $04, $F0, $00, $00, $00, $00, $00, $00
    .byte $08, $06, $0A, $04, $00, $08, $FC, $FC, $00, $F8, $F4, $00, $FA, $FA, $FA, $F4
    .byte $00, $FA, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

x_drop_hi:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FF, $FF, $00, $00, $00, $00, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $FF, $00, $00, $00, $00, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $FF, $FF, $00, $FF, $FF, $00, $FF, $FF, $FF, $FF
    .byte $00, $FF, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

y_drop_lo:  .byte $04, $04, $00, $00, $08, $FC, $F8, $00, $00, $00, $08, $04, $FC, $F8, $08, $04
    .byte $00, $00, $00, $00, $00, $04, $FC, $04, $04, $FC, $08, $04, $00, $FC, $F8, $08
    .byte $00, $00, $00, $00, $00, $00, $04, $00, $00, $0C, $10, $04, $06, $06, $06, $0C
    .byte $08, $0E, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    .byte $00, $F8, $00, $00, $00, $00, $00, $00, $00, $00

y_drop_hi:  .byte $00, $00, $00, $00, $00, $FF, $FF, $00, $00, $00, $00, $00, $FF, $FF, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $FF, $00, $00, $FF, $00, $00, $00, $FF, $FF, $00
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    .byte $00, $FF, $00, $00, $00, $00, $00, $00, $00, $00

extended_drop_lo:  .byte $28, $FC, $1C, $08, $10, $0C, $04, $F0, $EC, $14, $F4, $18, $E8, $F8, $2C, $24
    .byte $30, $20, $34, $48, $44, $58, $FA, $06, $02, $3C, $99, $99, $70, $8C, $D8, $99
    .byte $99, $DC

extended_drop_hi:  .byte $00, $FF, $00, $00, $00, $00, $00, $FF, $FF, $00, $FF, $00, $FF, $FF, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $FF, $00, $00, $00, $99, $99, $FF, $00, $FF, $99
    .byte $99, $FF

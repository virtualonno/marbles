; Bank 0: Actor pattern words and sources, duplicate draw columns and group 7 runs.

; Every pointer produces 80 bytes. A $00 or $FF consumes the following
; repeat count. Entries share sources, including the first and penultimate.
actor_pattern_sources:  .word actor_pattern_00, actor_pattern_01, actor_pattern_02, actor_pattern_03
    .word actor_pattern_04, actor_pattern_05, actor_pattern_06, actor_pattern_07
    .word actor_pattern_01, actor_pattern_02, actor_pattern_03, actor_pattern_04
    .word actor_pattern_05, actor_pattern_06, actor_pattern_07, actor_pattern_15
    .word actor_pattern_16, actor_pattern_17, actor_pattern_18, actor_pattern_19
    .word actor_pattern_20, actor_pattern_00, actor_pattern_22

actor_pattern_00:
    chr_lit $78, $FE
    chr_ones 2
    chr_lit $FE, $F8, $E0, $F8, $78, $86, $01, $01, $87, $FE, $FE, $FE, $7C, $7E, $7C, $7E
    chr_lit $FC, $FE, $7F, $1C, $7F, $7F, $7F, $7F
    chr_ones 2
    chr_lit $7F, $1E, $F0, $F8, $F0, $F8, $F0, $F8, $FC, $70, $FE, $FE, $FE, $FE
    chr_ones 2
    chr_lit $FE, $78, $1E, $7F
    chr_ones 3
    chr_lit $7E, $78, $7E, $1E, $61, $80, $80, $E1, $7F, $7F, $7F

actor_pattern_01:
    chr_lit $80, $E0, $60, $90, $C0, $40, $80
    chr_zero 1
    chr_lit $80, $E0, $F0, $F8, $F8, $F8, $F0, $E0, $7E, $7E, $7C, $7E, $FC, $FE, $7F, $18
    chr_lit $7F, $7F, $7F, $7F
    chr_ones 2
    chr_lit $7F, $1E
    chr_zero 8
    chr_lit $C0, $80, $80, $80, $C0, $C0, $80
    chr_zero 1
    chr_lit $07, $07, $0F, $1F, $3F, $3F, $7E, $7F, $07, $1F, $3F, $3F, $3F, $3F, $7F, $7F

actor_pattern_02:
    chr_lit $18, $FC, $FE, $FA, $FA, $52, $06, $0C, $18, $FC, $FE, $FE, $FE, $FE, $FE, $FC
    chr_lit $7E, $7C, $7E, $FC, $FE, $70, $1E
    chr_zero 1
    chr_lit $7F, $7F, $7F
    chr_ones 2
    chr_lit $7F, $1E
    chr_zero 1
    chr_lit $38
    chr_zero 7
    chr_lit $F8, $80, $80, $C0, $C0, $80
    chr_zero 3
    chr_lit $03, $0F, $1F, $3F, $3F, $7D, $7E
    chr_zero 1
    chr_lit $03, $0F, $1F, $3F, $3F, $7F, $7F

actor_pattern_03:
    chr_lit $F8, $FC, $FE
    chr_ones 1
    chr_lit $5E, $0A, $06
    chr_zero 1
    chr_lit $F8, $FE
    chr_ones 6
    chr_lit $E0, $F0, $F8, $FE, $7B, $2B, $1B, $02, $E0, $F8, $FC, $FE
    chr_ones 3
    chr_lit $FE, $7E, $7C, $7E, $FC, $FE, $70, $1E
    chr_zero 1
    chr_lit $7F, $7F, $7F
    chr_ones 2
    chr_lit $7F, $1E
    chr_zero 1
    chr_lit $03
    chr_zero 7
    chr_lit $BF, $9C, $C0, $C0, $80
    chr_zero 4
    chr_lit $03, $0F, $1F, $3F, $3F, $7D, $7E
    chr_zero 1
    chr_lit $03, $0F, $1F, $3F, $3F, $7F, $7F

actor_pattern_04:
    chr_zero 2
    chr_lit $70, $FC, $F6, $FA, $FD, $F9
    chr_zero 2
    chr_lit $70, $FC, $FE, $FE
    chr_ones 2
    chr_lit $3F, $7D, $7E, $7E, $FC, $FE, $70, $1F, $3F, $7F, $7F, $7F
    chr_ones 2
    chr_lit $7F, $1F, $5E, $0C, $1E, $04, $01, $1E, $40
    chr_zero 1
    chr_ones 5
    chr_lit $DE, $C0
    chr_zero 1
    chr_lit $7A, $32, $79, $11, $06, $78
    chr_zero 2
    chr_lit $FE, $FE
    chr_ones 2
    chr_lit $FE, $78
    chr_zero 5
    chr_lit $0F, $1F, $3F, $7F
    chr_ones 1
    chr_zero 3
    chr_lit $0F, $1F, $3F, $7F
    chr_ones 1

actor_pattern_05:
    chr_zero 4
    chr_lit $C0, $E0, $E0, $F0
    chr_zero 4
    chr_lit $C0, $F8, $FC, $FC, $1F, $03, $3C, $7F, $7F, $3F, $07
    chr_zero 1
    chr_lit $1F, $7F, $C3, $80, $80, $40, $38
    chr_zero 1
    chr_lit $7F, $0F, $F3, $FD, $FE, $FE, $1C
    chr_zero 1
    chr_lit $7F
    chr_ones 1
    chr_lit $0F, $03, $01, $01, $E3
    chr_zero 1
    chr_lit $F8, $D0, $38, $30, $79, $71, $06, $78, $FE, $FE, $FE, $FE
    chr_ones 2
    chr_lit $FE, $78
    chr_zero 4
    chr_lit $07, $1F, $3F, $7F
    chr_zero 4
    chr_lit $07, $1F, $3F, $7F

actor_pattern_06:
    chr_zero 3
    chr_lit $E0, $F4, $F0, $F8, $5C
    chr_zero 3
    chr_lit $E0, $FC, $FE, $FE
    chr_ones 1
    chr_lit $7E, $7F, $3F, $0C
    chr_zero 4
    chr_lit $81, $80, $40, $33, $0F, $01
    chr_zero 2
    chr_lit $6E, $C6, $CE, $86, $9E, $78
    chr_zero 2
    chr_lit $FE, $FE, $FE
    chr_ones 2
    chr_lit $FE, $78
    chr_zero 4
    chr_lit $03, $07, $39, $7E, $7F
    chr_zero 3
    chr_lit $03, $3F, $47, $81, $80

actor_pattern_07:
    chr_zero 1
    chr_lit $E0, $F0, $F0, $F0, $F0, $F0, $E0
    chr_zero 1
    chr_lit $E0, $30, $18, $1C, $1C, $3E, $7E
    chr_zero 1
    chr_lit $03, $01, $01, $03, $03, $01
    chr_zero 1
    chr_lit $07, $03, $01, $01, $03, $03, $01
    chr_zero 1
    chr_lit $18, $F0, $F8, $F0, $F8, $E1, $86, $78, $FE, $FE, $FE, $FE
    chr_ones 2
    chr_lit $FE, $78
    chr_zero 1
    chr_lit $03, $03, $07, $07, $07, $07, $03
    chr_zero 1
    chr_lit $03, $06, $0C, $08, $08, $08, $0C

actor_pattern_15:
    chr_lit $E0, $F8, $0C, $FC, $F8, $E0
    chr_zero 1
    chr_lit $C0, $E0, $18, $F4, $04, $18, $F0, $F0, $F0, $0F, $0F, $0F, $0F, $1F, $1F, $0E
    chr_lit $03, $0F, $0F, $0F, $0F, $1F, $1F, $0F, $03, $80, $C0
    chr_zero 1
    chr_lit $80
    chr_zero 1
    chr_lit $80, $30, $C0, $F0, $F0, $F0, $F0, $F8, $F8, $F0, $C0, $07, $1F, $30, $3F, $1F
    chr_lit $0F, $0E, $0F, $07, $18, $2F, $20, $18, $0F, $0F, $0F

actor_pattern_16:
    chr_lit $E0, $F8, $FC, $FC, $F8, $E0
    chr_zero 1
    chr_lit $F0, $E0, $18, $04, $04, $1C, $FC, $FE, $FE, $7F, $3F, $3F, $1F, $3F, $3F, $1E
    chr_lit $07, $7F, $3F, $3F, $1F, $3F, $3F, $1F, $07, $E0, $D0, $C0, $C0, $80, $C0
    chr_zero 1
    chr_lit $E0, $FE, $FC, $FC, $F8, $FC, $FC, $F8, $E0, $07, $1F, $3F, $3F, $3F, $3F, $7C
    chr_lit $7F, $07, $18, $20, $20, $38, $3F, $7F, $7F

actor_pattern_17:
    chr_zero 1
    chr_lit $E0, $80, $C0, $80, $C0, $80, $C0, $FC, $F8, $F8, $F0, $F0, $F8, $FC, $FC, $1C
    chr_lit $07
    chr_zero 6
    chr_lit $1F, $07
    chr_zero 6
    chr_lit $18, $E0
    chr_zero 6
    chr_lit $F8, $E0
    chr_zero 6
    chr_lit $3C, $1F, $1F, $0F, $0F, $1F, $3F, $3F, $3F, $1F, $1F, $0F, $0F, $1F, $3F, $3F

actor_pattern_18:
    chr_lit $1F
    chr_ones 5
    chr_lit $FA, $FD, $1F
    chr_ones 7
    chr_lit $80, $D0, $E0, $D4, $A4
    chr_zero 1
    chr_lit $30
    chr_zero 1
    chr_lit $80, $F0, $F8, $FC, $FC, $F8, $F0, $E0, $1F, $3F, $3F, $3F, $1F, $0F, $03
    chr_zero 1
    chr_lit $1F, $3F, $1F, $1F, $0F, $03
    chr_zero 2
    chr_lit $FE
    chr_ones 1
    chr_lit $FE, $FD, $EA, $50, $A1, $7E
    chr_ones 6
    chr_lit $7E
    chr_zero 3
    chr_lit $01, $03, $07, $0F, $1F, $1F
    chr_zero 2
    chr_lit $01, $03, $07, $0F, $1F, $1F

actor_pattern_19:
    chr_lit $E0, $F0, $F8, $F0, $E0
    chr_zero 1
    chr_lit $80, $D0, $E0, $10, $08, $18, $F8, $F8, $FC, $FC, $07, $0F, $1F, $1F, $3F, $3F
    chr_lit $3F, $3F, $07, $0F, $1F, $1F, $3F, $3F, $3F, $3F, $FE
    chr_ones 1
    chr_lit $FE
    chr_ones 13
    chr_zero 2
    chr_lit $80, $40, $A0, $40, $A0, $40, $E0, $F0, $F8, $F8, $FC, $FC, $FC, $FC, $07, $0F
    chr_lit $1F, $1F, $1F, $1F, $3F, $3F, $07, $08, $10, $18, $1F, $1F, $3F, $3F

actor_pattern_20:
    chr_zero 5
    chr_lit $E0, $F0, $F8
    chr_zero 5
    chr_lit $E0, $10, $08, $01, $03, $03, $0F, $0F, $1F, $1F, $1F, $01, $03, $03, $0F, $0F
    chr_lit $1F, $1F, $1F
    chr_ones 1
    chr_lit $FE, $F0, $FD, $FE
    chr_ones 1
    chr_lit $FE
    chr_ones 1
    chr_lit $81
    chr_ones 7
    chr_zero 4
    chr_lit $80, $40, $80, $40, $80, $C0, $E0, $F0, $F0, $F8, $F8, $F8
    chr_zero 5
    chr_lit $0F, $1F, $1F
    chr_zero 5
    chr_lit $0F, $18, $10

actor_pattern_22:
    chr_zero 3
    chr_lit $07, $1F, $3F, $7C, $78
    chr_zero 2
    chr_lit $03, $07, $18, $20, $43, $47, $30
    chr_zero 1
    chr_ones 3
    chr_zero 3
    chr_lit $3C
    chr_ones 2
    chr_zero 2
    chr_ones 3
    chr_lit $78, $7C, $3F, $1F, $07
    chr_zero 1
    chr_lit $01
    chr_zero 1
    chr_lit $47, $43, $20, $18, $07
    chr_zero 1
    chr_lit $01
    chr_zero 4
    chr_ones 3
    chr_zero 1
    chr_lit $70
    chr_ones 3
    chr_zero 2
    chr_ones 2
    chr_lit $7E, $1E, $3E, $FC, $F8, $E0
    chr_zero 3
    chr_lit $E2, $C2, $04, $18, $E0
    chr_zero 1
    chr_lit $80
    chr_zero 1
; Preserved 21-byte copy of bank 2's drawing escape columns (unused in bank 0).
unused_drawing_escape_copy:  .byte $3F, $3F, $40, $40, $40, $3F, $3F, $03, $03, $03, $03, $03, $43, $43, $01, $02
    .byte $03, $04, $05, $05, $06

pattern_run_192:
    chr_zero 2
    chr_lit $07, $0F, $1F, $3F, $7F
    chr_ones 1
    chr_zero 11
    chr_lit $F0, $FC, $FE, $FE
    chr_ones 1
    chr_zero 4
    chr_lit $04, $0E, $1E, $3F
    chr_zero 4
    chr_lit $03, $0F, $1F
    chr_ones 1
    chr_lit $0F, $07, $03, $01
    chr_zero 3
    chr_lit $C0, $7F, $07, $23, $F1, $F9, $FC, $FE, $FE, $87
    chr_ones 1
    chr_lit $DF, $0F, $0F, $07, $07, $0F

pattern_run_193:
    chr_lit $F8, $F8, $FC, $FE, $FE
    chr_ones 1
    chr_lit $FE, $78, $F8, $F8, $FC, $FE, $FE
    chr_ones 1
    chr_lit $FE, $F8, $3F
    chr_ones 2
    chr_lit $7F, $7F, $3F, $33, $03, $38, $F0, $F0, $78, $78, $3C, $30, $02
    chr_ones 1
    chr_lit $AF, $EE, $94, $E0, $FC, $FE
    chr_ones 1
    chr_lit $03, $57, $1E, $7C, $1C, $1C, $0E, $07, $C7, $02
    chr_zero 6
    chr_ones 1
    chr_lit $7E
    chr_zero 6

pattern_run_194:
    chr_ones 2
    chr_lit $3C
    chr_zero 5
    chr_lit $C3
    chr_ones 1
    chr_lit $3C
    chr_zero 5
    chr_ones 1
    chr_lit $FC, $F0
    chr_zero 5
    chr_lit $0F, $FC, $F0
    chr_zero 8
    chr_lit $3F, $3F, $7F, $7F, $7F
    chr_zero 11
    chr_lit $C0, $F0, $F8, $FE
    chr_ones 1
    chr_zero 3
    chr_lit $40, $70, $78, $FE
    chr_ones 1

pattern_run_195:
    chr_ones 2
    chr_lit $03
    chr_zero 1
    chr_lit $04, $0F, $0F, $0F, $01, $01
    chr_ones 1
    chr_lit $1F, $03
    chr_zero 3
    chr_ones 4
    chr_lit $1F, $83, $F1, $F8
    chr_ones 5
    chr_lit $7F, $1F, $3F, $FC, $FE
    chr_ones 1
    chr_lit $FE, $FE, $3C, $1C, $88, $FC, $FE
    chr_ones 1
    chr_lit $FE, $FE, $FC, $FC, $F8, $0F, $0F, $3F
    chr_ones 2
    chr_lit $7F, $7F, $3F
    chr_zero 2
    chr_lit $30, $E0, $E0, $70, $78, $38

pattern_run_196:
    chr_ones 2
    chr_lit $DE, $EA, $D0, $EC, $FE
    chr_ones 1
    chr_lit $07, $0F, $2E, $1E, $3C, $1E, $0E, $0F, $67, $07, $07, $07, $01
    chr_zero 3
    chr_lit $60, $04, $06, $07, $01
    chr_zero 3
    chr_lit $FC, $FE, $FE, $F8, $E0
    chr_zero 3
    chr_lit $3C, $1E, $3E, $F8, $E0
    chr_zero 4
    chr_lit $01, $07, $1F, $3F, $7F
    chr_ones 2
    chr_zero 6
    chr_lit $01, $63

pattern_run_197:
    chr_lit $7E
    chr_ones 7
    chr_zero 2
    chr_lit $03, $0F, $3F, $7F
    chr_ones 2
    chr_lit $F0, $F8, $FC, $FC, $FE
    chr_ones 2
    chr_lit $FC
    chr_zero 2
    chr_lit $1C, $7C, $FE
    chr_ones 4
    chr_lit $7F, $3F, $1F, $07, $19, $0E, $0F, $1F, $07, $07, $03, $19, $1E, $0D, $0C, $FE
    chr_lit $F8, $F4, $EC, $DC, $B8, $42, $F7
    chr_ones 1
    chr_lit $FE, $FC, $FC, $FC, $DC, $BE, $0F

pattern_run_198:
    chr_lit $FC, $F0, $E8, $D8, $B8, $70, $84, $EF
    chr_ones 1
    chr_lit $FC, $F8, $F8, $F8, $D8, $BC, $1F, $F7
    chr_ones 1
    chr_lit $7F, $1E
    chr_zero 4
    chr_lit $09
    chr_zero 7
    chr_lit $BF
    chr_ones 1
    chr_lit $FC, $F0
    chr_zero 4
    chr_lit $4F, $07, $04
    chr_zero 5
    chr_lit $07, $0F, $0F, $0F, $0F, $3F
    chr_ones 2
    chr_zero 1
    chr_lit $0F
    chr_zero 3
    chr_lit $40, $E0, $E0

pattern_run_199:
    chr_lit $E0, $FE, $FE, $FE, $FE, $FC, $FC, $FC
    chr_zero 1
    chr_lit $80, $7E, $3E, $3E, $7C, $7C, $7C, $7F, $7F, $3F, $3F, $0F, $0F, $03
    chr_zero 1
    chr_lit $60, $60, $20, $30
    chr_zero 4
    chr_lit $FC, $FC, $FC, $FC, $FE, $FE, $FC
    chr_zero 1
    chr_lit $7C, $7C, $7C, $3C, $3E, $3E, $3C
    chr_zero 1
    chr_lit $01, $3F
    chr_ones 2
    chr_lit $7F, $7F, $3F, $3F
    chr_zero 1
    chr_lit $38, $E0, $C0, $60, $68, $22, $21

pattern_run_200:
    chr_lit $C0, $F0, $FC, $FE, $FE, $FE, $FE, $FE
    chr_zero 4
    chr_lit $06, $1E, $7E, $FE
    chr_ones 1
    chr_lit $FE, $3C
    chr_zero 5
    chr_lit $1F, $07, $07
    chr_zero 5
    chr_ones 1
    chr_lit $FE, $F8
    chr_zero 5
    chr_ones 1
    chr_lit $3E, $38
    chr_zero 9
    chr_lit $03, $0F, $3E, $FE
    chr_zero 4
    chr_lit $03, $0F, $3E, $FE

pattern_run_201:
    chr_lit $7F, $7F, $FC, $E0
    chr_zero 4
    chr_lit $7F, $7F, $FC, $E0
    chr_zero 4

pattern_run_202:
    chr_lit $0F, $27, $17, $07

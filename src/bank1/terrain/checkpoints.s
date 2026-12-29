; Bank 1: Checkpoint remap and placement, X/Y columns and six remap vectors.

; Remaps player X's checkpoint ID through (zp_checkpoint_remap) and places the player there.
; Precondition: X = player slot (0..1), zp_checkpoint_remap and zp_course_surface_ptr initialized.
; In: X, zp_arg0+1, zp_course, zp_player_grounded, zp_checkpoint, zp_racing
; In: zp_course_surface_ptr, zp_course_surface_ptr+1, zp_checkpoint_remap, zp_checkpoint_remap+1, zp_marble_phase
; Out: A, Z, N
; Clobbers: X, Y, C, V, zp_arg0, zp_arg0+1, zp_name_key, zp_input_state, zp_src_lo, zp_src_hi
; Clobbers: zp_dispatch_lo, zp_dispatch_hi, zp_cursor_x, zp_cursor_y, zp_surface_result, zp_surface_distance
; Clobbers: zp_surface_height_lo, zp_surface_height_hi, zp_wall_response_gate, zp_probe_slot
; Clobbers: zp_probe_mode, zp_pending_player_phase, zp_marble_position
remap_checkpoint:
    ldy zp_checkpoint,x
    lda (zp_checkpoint_remap),y
    sta zp_checkpoint,x

; Places actor X at the center of checkpoint cell zp_checkpoint[X] and probes surface Z.
; Precondition: X = player slot (0..1), zp_course and zp_course_surface_ptr initialized.
; In: X, zp_arg0+1, zp_course, zp_player_grounded, zp_checkpoint, zp_racing
; In: zp_course_surface_ptr, zp_course_surface_ptr+1, zp_marble_phase
; Out: A, Z, N
; Clobbers: X, Y, C, V, zp_arg0, zp_arg0+1, zp_name_key, zp_input_state, zp_src_lo, zp_src_hi
; Clobbers: zp_dispatch_lo, zp_dispatch_hi, zp_cursor_x, zp_cursor_y, zp_surface_result, zp_surface_distance
; Clobbers: zp_surface_height_lo, zp_surface_height_hi, zp_wall_response_gate, zp_probe_slot
; Clobbers: zp_probe_mode, zp_pending_player_phase, zp_marble_position
place_at_checkpoint:
    ldy zp_course
    lda checkpoint_bases,y
    clc
    adc zp_checkpoint,x
    tay
    bcs place_from_upper_checkpoint_table
    lda checkpoint_x,y
    jsr set_x_cell_center
    lda checkpoint_y,y

; Sets actor X's world Y to center of cell Y in A and falls through to probe surface Z.
set_checkpoint_y_and_probe:
    jsr set_y_cell_center

; Probes height-only terrain surface Z for actor X and stores zp_arg0 into ram_z_lo/hi[X].
; Precondition: X = actor slot (0..7), world X/Y already set, zp_course_surface_ptr initialized.
; In: X, zp_arg0, zp_arg0+1, zp_course, zp_player_grounded, zp_racing
; In: zp_course_surface_ptr, zp_course_surface_ptr+1, zp_marble_phase
; Out: A, Z, N
; Clobbers: X, Y, C, V, zp_arg0, zp_arg0+1, zp_name_key, zp_input_state, zp_src_lo, zp_src_hi
; Clobbers: zp_dispatch_lo, zp_dispatch_hi, zp_cursor_x, zp_cursor_y, zp_surface_result, zp_surface_distance
; Clobbers: zp_surface_height_lo, zp_surface_height_hi, zp_wall_response_gate, zp_probe_slot
; Clobbers: zp_probe_mode, zp_pending_player_phase, zp_marble_position
probe_checkpoint_height:
    lda #PROBE_MODE_HEIGHT_ONLY
    sta zp_probe_mode
    sta ram_z_frac,x
    jsr probe_course_surface
    lda zp_arg0
    sta ram_z_lo,x
    lda zp_arg0 + 1
    sta ram_z_hi,x
    rts

; Places actor X from the upper checkpoint table (indices >= 256) and probes surface Z.
place_from_upper_checkpoint_table:
    lda checkpoint_x + 256,y
    jsr set_x_cell_center
    lda checkpoint_y + 256,y
    jmp set_checkpoint_y_and_probe

; Converts 8-bit cell X in A to world X center ((A << 3) | 4) for actor slot X.
; In: A, X
; Out: A, C, Z, N, zp_arg0
; Clobbers: none
set_x_cell_center:
    pha
    lda #$00
    sta zp_arg0
    sta ram_x_frac,x
    pla
    asl a
    rol zp_arg0
    asl a
    rol zp_arg0
    asl a
    rol zp_arg0
    ora #$04
    sta ram_x_lo,x
    lda zp_arg0
    sta ram_x_hi,x
    rts

; Converts 8-bit cell Y in A to world Y center ((A << 3) | 4) for actor slot X.
; In: A, X
; Out: A, C, Z, N, zp_arg0
; Clobbers: none
set_y_cell_center:
    pha
    lda #$00
    sta zp_arg0
    sta ram_y_frac,x
    pla
    asl a
    rol zp_arg0
    asl a
    rol zp_arg0
    asl a
    rol zp_arg0
    ora #$04
    sta ram_y_lo,x
    lda zp_arg0
    sta ram_y_hi,x
    rts
; 00 60 following cell setter, before bases (explicitly open in docs/module-map.md)
unused_checkpoint_gap:
    .byte $00, $60


; Per-course checkpoint base indices into checkpoint_x/checkpoint_y (301 total pairs).
CHECKPOINT_PRACTICE_COUNT     = 43
CHECKPOINT_BEGINNER_COUNT     = 40
CHECKPOINT_INTERMEDIATE_COUNT = 40
CHECKPOINT_AERIAL_COUNT       = 62
CHECKPOINT_SILLY_COUNT        = 57
CHECKPOINT_ULTIMATE_COUNT     = 59
CHECKPOINT_TOTAL_COUNT        = 301

checkpoint_bases:
    .byte 0
    .byte CHECKPOINT_PRACTICE_COUNT
    .byte CHECKPOINT_PRACTICE_COUNT + CHECKPOINT_BEGINNER_COUNT
    .byte CHECKPOINT_PRACTICE_COUNT + CHECKPOINT_BEGINNER_COUNT + CHECKPOINT_INTERMEDIATE_COUNT
    .byte CHECKPOINT_PRACTICE_COUNT + CHECKPOINT_BEGINNER_COUNT + CHECKPOINT_INTERMEDIATE_COUNT + CHECKPOINT_AERIAL_COUNT
    .byte CHECKPOINT_PRACTICE_COUNT + CHECKPOINT_BEGINNER_COUNT + CHECKPOINT_INTERMEDIATE_COUNT + CHECKPOINT_AERIAL_COUNT + CHECKPOINT_SILLY_COUNT

; Single-source (cell_x, cell_y) checkpoint pairs emitted as split X then Y columns.
.macro ckpt_cell col, cx, cy
    .if col = 0
        .byte cx
    .else
        .byte cy
    .endif
.endmacro

.macro CHECKPOINT_TABLE col
    ; Practice (43 checkpoints, base $00)
    ckpt_cell col, $04, $10
    ckpt_cell col, $10, $04
    ckpt_cell col, $0B, $17
    ckpt_cell col, $17, $0B
    ckpt_cell col, $12, $1D
    ckpt_cell col, $1D, $12
    ckpt_cell col, $11, $17
    ckpt_cell col, $17, $11
    ckpt_cell col, $1E, $20
    ckpt_cell col, $20, $1E
    ckpt_cell col, $1F, $25
    ckpt_cell col, $25, $1F
    ckpt_cell col, $1F, $29
    ckpt_cell col, $29, $1F
    ckpt_cell col, $27, $2D
    ckpt_cell col, $30, $27
    ckpt_cell col, $32, $29
    ckpt_cell col, $31, $2E
    ckpt_cell col, $34, $37
    ckpt_cell col, $3C, $39
    ckpt_cell col, $28, $34
    ckpt_cell col, $36, $2C
    ckpt_cell col, $2A, $37
    ckpt_cell col, $2B, $3A
    ckpt_cell col, $30, $3D
    ckpt_cell col, $33, $3F
    ckpt_cell col, $3A, $2E
    ckpt_cell col, $37, $45
    ckpt_cell col, $41, $45
    ckpt_cell col, $36, $27
    ckpt_cell col, $41, $3A
    ckpt_cell col, $3E, $30
    ckpt_cell col, $0B, $11
    ckpt_cell col, $11, $0B
    ckpt_cell col, $19, $1C
    ckpt_cell col, $1C, $19
    ckpt_cell col, $22, $27
    ckpt_cell col, $27, $24
    ckpt_cell col, $42, $40
    ckpt_cell col, $43, $35
    ckpt_cell col, $2B, $2A
    ckpt_cell col, $36, $44
    ckpt_cell col, $3C, $3C
    ; Beginner (40 checkpoints, base $2B)
    ckpt_cell col, $08, $15
    ckpt_cell col, $08, $0B
    ckpt_cell col, $1C, $1B
    ckpt_cell col, $2C, $1F
    ckpt_cell col, $1F, $2C
    ckpt_cell col, $1F, $20
    ckpt_cell col, $20, $1F
    ckpt_cell col, $2A, $32
    ckpt_cell col, $32, $2A
    ckpt_cell col, $32, $33
    ckpt_cell col, $3B, $2D
    ckpt_cell col, $3B, $35
    ckpt_cell col, $2F, $3B
    ckpt_cell col, $33, $40
    ckpt_cell col, $42, $41
    ckpt_cell col, $49, $41
    ckpt_cell col, $3F, $44
    ckpt_cell col, $3B, $49
    ckpt_cell col, $43, $51
    ckpt_cell col, $4C, $52
    ckpt_cell col, $52, $54
    ckpt_cell col, $52, $5D
    ckpt_cell col, $5A, $62
    ckpt_cell col, $51, $4C
    ckpt_cell col, $58, $50
    ckpt_cell col, $58, $5B
    ckpt_cell col, $6B, $61
    ckpt_cell col, $6C, $75
    ckpt_cell col, $74, $7A
    ckpt_cell col, $6D, $7A
.ifdef VERSION_EU
    ckpt_cell col, $57, $55
.else
    ckpt_cell col, $56, $55
.endif
    ckpt_cell col, $5E, $5D
    ckpt_cell col, $41, $39
    ckpt_cell col, $42, $3E
    ckpt_cell col, $42, $4A
    ckpt_cell col, $4A, $46
    ckpt_cell col, $48, $4A
    ckpt_cell col, $70, $63
    ckpt_cell col, $39, $3C
    ckpt_cell col, $5E, $62
    ; Intermediate (40 checkpoints, base $53)
    ckpt_cell col, $04, $11
    ckpt_cell col, $11, $04
    ckpt_cell col, $22, $26
    ckpt_cell col, $26, $22
    ckpt_cell col, $2C, $25
    ckpt_cell col, $24, $2C
    ckpt_cell col, $2E, $2C
    ckpt_cell col, $33, $2E
    ckpt_cell col, $2E, $37
    ckpt_cell col, $33, $3E
    ckpt_cell col, $38, $3B
    ckpt_cell col, $44, $3F
    ckpt_cell col, $45, $39
    ckpt_cell col, $3F, $44
    ckpt_cell col, $3A, $35
    ckpt_cell col, $4C, $44
    ckpt_cell col, $41, $47
    ckpt_cell col, $38, $47
    ckpt_cell col, $41, $4A
    ckpt_cell col, $4B, $4F
    ckpt_cell col, $47, $53
    ckpt_cell col, $51, $55
    ckpt_cell col, $51, $5E
    ckpt_cell col, $57, $5E
    ckpt_cell col, $58, $56
    ckpt_cell col, $57, $51
    ckpt_cell col, $0D, $11
    ckpt_cell col, $10, $0E
    ckpt_cell col, $0F, $1B
    ckpt_cell col, $1C, $11
    ckpt_cell col, $17, $1C
    ckpt_cell col, $1E, $17
    ckpt_cell col, $19, $24
    ckpt_cell col, $24, $19
    ckpt_cell col, $37, $37
    ckpt_cell col, $38, $50
    ckpt_cell col, $36, $3E
    ckpt_cell col, $33, $28
    ckpt_cell col, $33, $32
    ckpt_cell col, $46, $44
    ; Aerial (62 checkpoints, base $7B)
    ckpt_cell col, $12, $1C
    ckpt_cell col, $1A, $12
    ckpt_cell col, $21, $17
    ckpt_cell col, $1F, $1C
    ckpt_cell col, $1F, $2D
    ckpt_cell col, $25, $27
    ckpt_cell col, $2F, $2D
    ckpt_cell col, $30, $26
    ckpt_cell col, $37, $2A
    ckpt_cell col, $5B, $68
    ckpt_cell col, $3C, $36
    ckpt_cell col, $2A, $37
    ckpt_cell col, $5A, $5F
    ckpt_cell col, $33, $38
    ckpt_cell col, $37, $32
    ckpt_cell col, $38, $3A
    ckpt_cell col, $2D, $3B
    ckpt_cell col, $3B, $3E
    ckpt_cell col, $3F, $46
    ckpt_cell col, $40, $39
    ckpt_cell col, $47, $3E
    ckpt_cell col, $47, $46
    ckpt_cell col, $4B, $45
    ckpt_cell col, $54, $45
    ckpt_cell col, $54, $53
    ckpt_cell col, $65, $60
    ckpt_cell col, $45, $50
    ckpt_cell col, $4C, $50
    ckpt_cell col, $57, $50
    ckpt_cell col, $5F, $52
    ckpt_cell col, $54, $5C
    ckpt_cell col, $5C, $5B
    ckpt_cell col, $19, $1C
    ckpt_cell col, $25, $1E
    ckpt_cell col, $1F, $23
    ckpt_cell col, $27, $2D
    ckpt_cell col, $2B, $27
    ckpt_cell col, $3C, $2E
    ckpt_cell col, $3D, $33
    ckpt_cell col, $35, $33
    ckpt_cell col, $2D, $33
    ckpt_cell col, $28, $35
    ckpt_cell col, $2D, $3A
    ckpt_cell col, $39, $39
    ckpt_cell col, $3C, $41
    ckpt_cell col, $41, $44
    ckpt_cell col, $45, $39
    ckpt_cell col, $50, $45
    ckpt_cell col, $48, $4C
    ckpt_cell col, $42, $4E
    ckpt_cell col, $49, $50
    ckpt_cell col, $59, $5C
    ckpt_cell col, $5B, $56
    ckpt_cell col, $5C, $4F
    ckpt_cell col, $62, $5B
    ckpt_cell col, $65, $5D
    ckpt_cell col, $5A, $63
    ckpt_cell col, $5A, $69
    ckpt_cell col, $31, $3F
    ckpt_cell col, $32, $3D
    ckpt_cell col, $33, $3F
    ckpt_cell col, $34, $3D
    ; Silly (57 checkpoints, base $B9)
    ckpt_cell col, $70, $72
    ckpt_cell col, $72, $70
    ckpt_cell col, $68, $70
    ckpt_cell col, $70, $68
    ckpt_cell col, $67, $68
    ckpt_cell col, $68, $67
    ckpt_cell col, $67, $61
    ckpt_cell col, $61, $67
    ckpt_cell col, $61, $62
    ckpt_cell col, $62, $61
    ckpt_cell col, $62, $5D
    ckpt_cell col, $5D, $62
    ckpt_cell col, $5B, $5D
    ckpt_cell col, $5D, $5B
    ckpt_cell col, $5D, $53
    ckpt_cell col, $53, $5D
    ckpt_cell col, $49, $53
    ckpt_cell col, $48, $4C
    ckpt_cell col, $48, $44
    ckpt_cell col, $41, $50
    ckpt_cell col, $3F, $49
    ckpt_cell col, $49, $3D
    ckpt_cell col, $43, $40
    ckpt_cell col, $3A, $42
    ckpt_cell col, $40, $3B
    ckpt_cell col, $3D, $3C
    ckpt_cell col, $3A, $34
    ckpt_cell col, $38, $2B
    ckpt_cell col, $33, $2A
    ckpt_cell col, $35, $3B
    ckpt_cell col, $33, $35
    ckpt_cell col, $30, $2E
    ckpt_cell col, $2F, $38
    ckpt_cell col, $22, $24
    ckpt_cell col, $26, $2D
    ckpt_cell col, $29, $2A
    ckpt_cell col, $2B, $23
    ckpt_cell col, $29, $1D
    ckpt_cell col, $1C, $2A
    ckpt_cell col, $1C, $1F
    ckpt_cell col, $17, $21
    ckpt_cell col, $13, $21
    ckpt_cell col, $14, $17
    ckpt_cell col, $0B, $16
    ckpt_cell col, $07, $16
    ckpt_cell col, $08, $12
    ckpt_cell col, $08, $0C
    ckpt_cell col, $03, $0F
    ckpt_cell col, $4E, $56
    ckpt_cell col, $56, $4E
    ckpt_cell col, $4D, $4F
    ckpt_cell col, $4F, $4D
    ckpt_cell col, $1F, $1A
    ckpt_cell col, $22, $1C
    ckpt_cell col, $22, $15
    ckpt_cell col, $1F, $11
    ckpt_cell col, $1A, $15
    ; Ultimate (59 checkpoints, base $F2)
    ckpt_cell col, $0A, $06
    ckpt_cell col, $10, $06
    ckpt_cell col, $08, $0C
    ckpt_cell col, $07, $14
    ckpt_cell col, $0E, $16
    ckpt_cell col, $14, $15
    ckpt_cell col, $14, $0E
    ckpt_cell col, $0E, $0B
    ckpt_cell col, $1A, $1C
    ckpt_cell col, $22, $1C
    ckpt_cell col, $1A, $1F
    ckpt_cell col, $1C, $22
    ckpt_cell col, $1B, $28
    ckpt_cell col, $22, $20
    ckpt_cell col, $1F, $21
    ckpt_cell col, $21, $24
    ckpt_cell col, $28, $23
    ckpt_cell col, $20, $2D
    ckpt_cell col, $25, $32
    ckpt_cell col, $2D, $24
    ckpt_cell col, $28, $2A
    ckpt_cell col, $30, $29
    ckpt_cell col, $2B, $34
    ckpt_cell col, $28, $3D
    ckpt_cell col, $2C, $2A
    ckpt_cell col, $30, $31
    ckpt_cell col, $30, $38
    ckpt_cell col, $2D, $3C
    ckpt_cell col, $33, $3E
    ckpt_cell col, $3C, $3E
    ckpt_cell col, $40, $3F
    ckpt_cell col, $41, $3E
    ckpt_cell col, $33, $2A
    ckpt_cell col, $34, $2F
    ckpt_cell col, $36, $34
    ckpt_cell col, $3A, $2D
    ckpt_cell col, $39, $31
    ckpt_cell col, $40, $31
    ckpt_cell col, $3D, $34
    ckpt_cell col, $40, $35
    ckpt_cell col, $3F, $3A
    ckpt_cell col, $3F, $44
    ckpt_cell col, $40, $49
    ckpt_cell col, $46, $3D
    ckpt_cell col, $4B, $3E
    ckpt_cell col, $4A, $48
    ckpt_cell col, $4A, $4A
    ckpt_cell col, $4D, $4A
    ckpt_cell col, $4C, $4C
    ckpt_cell col, $4E, $5D
    ckpt_cell col, $50, $5D
    ckpt_cell col, $50, $5F
    ckpt_cell col, $61, $61
    ckpt_cell col, $61, $5F
    ckpt_cell col, $63, $61
    ckpt_cell col, $64, $60
    ckpt_cell col, $5F, $54
    ckpt_cell col, $60, $52
.ifdef VERSION_EU
    ckpt_cell col, $60, $51
.else
    ckpt_cell col, $61, $51
.endif
.endmacro

checkpoint_x:
    CHECKPOINT_TABLE 0
    .assert * - checkpoint_x = CHECKPOINT_TOTAL_COUNT, error, "checkpoint_x count"

checkpoint_y:
    CHECKPOINT_TABLE 1
    .assert * - checkpoint_y = CHECKPOINT_TOTAL_COUNT, error, "checkpoint_y count"

practice_checkpoint_remap:  .byte $20, $21, $06, $07, $22, $23, $04, $05, $0A, $0B, $0C, $0D, $24, $25, $28, $10
    .byte $11, $12, $13, $2A, $16, $1A, $17, $18, $19, $1B, $1F, $29, $26, $15, $26, $27
    .byte $02, $03, $08, $09, $0E, $28, $1C, $1E, $0F, $1B, $12

beginner_checkpoint_remap:  .byte $02, $02, $05, $08, $07, $04, $03, $09, $09, $0C, $0B, $26, $26, $0E, $10, $23
    .byte $11, $22, $13, $14, $15, $16, $27, $18, $1E, $1F, $25, $1D, $1D, $1C, $19, $1A
    .byte $21, $0D, $12, $24, $17, $1A, $21, $25

intermediate_checkpoint_remap:  .byte $1A, $1B, $05, $04, $25, $06, $08, $26, $09, $0A, $0D, $27, $0B, $27, $0C, $10
    .byte $11, $12, $14, $15, $13, $16, $24, $24, $17, $22, $1C, $1D, $1E, $1F, $20, $21
    .byte $02, $03, $17, $18, $17, $07, $08, $0F

aerial_checkpoint_remap:  .byte $20, $02, $21, $22, $23, $24, $08, $08, $25, $39, $0F, $2A, $38, $0E, $0F, $2B
    .byte $3A, $2C, $2D, $2E, $15, $30, $2F, $18, $1E, $0C, $32, $1C, $35, $34, $33, $36
    .byte $03, $05, $04, $06, $07, $26, $0A, $0E, $0D, $28, $10, $13, $12, $16, $14, $17
    .byte $31, $1A, $1B, $1F, $1F, $1D, $37, $19, $09, $38, $3B, $3C, $3D, $11

silly_checkpoint_remap:  .byte $02, $03, $05, $04, $07, $06, $08, $09, $0B, $0A, $0C, $0D, $0F, $0E, $31, $30
    .byte $13, $12, $15, $14, $17, $16, $18, $18, $19, $1A, $1B, $1C, $1F, $1E, $1F, $22
    .byte $22, $35, $23, $24, $25, $35, $27, $28, $29, $2A, $2B, $2C, $2D, $2E, $2F, $2B
    .byte $32, $33, $11, $10, $38, $36, $37, $38, $2A

ultimate_checkpoint_remap:  .byte $02, $07, $03, $04, $05, $09, $08, $06, $0A, $0D, $0B, $0C, $11, $0E, $0F, $10
    .byte $13, $12, $16, $15, $20, $14, $1A, $19, $19, $1A, $1B, $1C, $1D, $1E, $29, $2B
    .byte $21, $22, $24, $25, $26, $27, $27, $28, $1F, $2A, $2D, $2C, $2D, $2E, $2F, $30
    .byte $31, $32, $33, $31, $35, $37, $34, $36, $39, $3A, $38

; Bank 2: Event scan, allocation, six spawn lists and separate path pool.

; Inspects one scroll-event record against the camera window, spawning or retiring its actor slot.
; In: zp_camera_lo, zp_camera_hi, zp_course, zp_scroll_events, zp_scroll_events+1, zp_event_offset, zp_event_index
; Out: A, Y, C, Z, N, V, zp_name_key, zp_kernel_count, zp_event_offset, zp_event_index
; Clobbers: X, zp_arg0, zp_arg0+1, zp_local0, zp_local0+2, zp_spawn_z_lo, zp_path_contact
scan_scroll_events:
    lda zp_camera_lo
    sta zp_name_key
    lda zp_camera_hi
    lsr a
    ror zp_name_key
    lsr a
    ror zp_name_key
    lsr a
    ror zp_name_key
    lda zp_name_key
    clc
    adc #$1C
    sta zp_kernel_count
    ldy zp_event_offset
    lda (zp_scroll_events),y
    bne @read_event_flags
    jmp @rewind_events
@jump_past_window:
    jmp @skip_window_byte
@read_event_flags:
    sta zp_arg0
    iny
    ldx zp_event_index
    lda ram_event_flags,x
    bmi @jump_past_window
    beq @test_spawn_window
    lda (zp_scroll_events),y
    iny
    cmp zp_kernel_count
    bcs @retire_spawn
    lda (zp_scroll_events),y
    cmp zp_name_key
    bcc @below_window
    lda zp_course
    cmp #COURSE_SILLY
    bne @skip_base_tail
    ldx zp_event_index
    lda ram_event_actor_slot,x
    tax
    lda ram_actor_state,x
    bne @skip_base_tail
    ldx zp_event_index
    sta ram_event_flags,x
    jmp @skip_base_tail
@below_window:
    lda zp_course
    cmp #COURSE_SILLY
    bne @retire_spawn
    ldx zp_event_index
    lda ram_event_actor_slot,x
    tax
    lda ram_actor_state,x
    cmp #STATE_SILLY_FIXED
    bcc @retire_spawn
    cmp #STATE_ADVANCE_ANIM
    bcc @skip_base_tail
@retire_spawn:
    ldx zp_event_index
    lda #$00
    sta ram_event_flags,x
    lda ram_event_actor_slot,x
    tax
    lda #STATE_INACTIVE
    sta ram_actor_state,x
    beq @skip_base_tail
@test_spawn_window:
    lda (zp_scroll_events),y
    cmp zp_kernel_count
    bcs @skip_window_byte
    iny
    lda (zp_scroll_events),y
    cmp zp_name_key
    bcc @skip_base_tail
    iny
    jsr allocate_scroll_event_slot
    sty zp_event_offset
    inc zp_event_index
    rts
@skip_window_byte:
    iny
@skip_base_tail:
    iny
    iny
    iny
    iny
    lda zp_arg0
    cmp #STATE_SILLY_FIXED
    bcc @classify_payload
    cmp #STATE_MOVING_REENTRY
    bcc @skip_last_arg
@classify_payload:
    cmp #STATE_MOVING_PRESS
    beq @skip_last_arg
    cmp #STATE_MARBLE_MOVER
    beq @skip_two_args
    cmp #STATE_CAPTOR
    beq @skip_two_args
    cmp #STATE_PATH_MOVER
    bne @commit_event_cursor
@skip_two_args:
    iny
@skip_last_arg:
    iny
@commit_event_cursor:
    sty zp_event_offset
    inc zp_event_index
    rts
@rewind_events:
    ldy #$00
    sty zp_event_offset
    sty zp_event_index
    rts

; Finds a free actor slot (2..7) to spawn the scroll event, or skips its remaining bytes if full.
; In: Y, zp_arg0, zp_scroll_events, zp_scroll_events+1, zp_event_index
; Out: A, X, Y, C, Z, N
; Clobbers: V, zp_arg0+1, zp_local0, zp_local0+2, zp_spawn_z_lo, zp_path_contact
allocate_scroll_event_slot:
    ldx #FIRST_SPAWN_SLOT
@find_free_slot:
    lda ram_actor_state,x
    beq initialize_event_actor
    inx
    cpx #OBJECT_SLOT_COUNT
    bcc @find_free_slot
    iny
    iny
    iny
    lda zp_arg0
    cmp #STATE_MARBLE_MOVER
    bne @check_one_arg_full
    iny
    iny
    rts
@check_one_arg_full:
    cmp #STATE_MOVING_PRESS
    beq @skip_one_arg_full
    cmp #STATE_SILLY_FIXED
    bcc @check_path_args_full
    cmp #STATE_MOVING_REENTRY
    bcc @skip_one_arg_full
@check_path_args_full:
    cmp #STATE_CAPTOR
    beq @skip_two_args_full
    cmp #STATE_PATH_MOVER
    bne @pool_full_done
@skip_two_args_full:
    iny
@skip_one_arg_full:
    iny
@pool_full_done:
    rts

; Initializes spawned actor X from the scroll-event record (coords, origin, payload) and binds event flags.
initialize_event_actor:
    lda zp_arg0
    sta ram_actor_state,x
    lda #$80
    sta ram_screen_y_hi,x
    lda #$00
    sta ram_x_frac,x
    sta ram_y_frac,x
    sta ram_z_frac,x
    sta ram_actor_phase,x
    sta ram_x_subtract,x
    sta ram_y_subtract,x
    sta ram_vx_frac,x
    sta ram_vx_int,x
    sta ram_vy_frac,x
    sta ram_vy_int,x
    sta ram_vz_frac,x
    sta ram_vz_int,x
    sta zp_local0 + 2
    sta zp_arg0 + 1
    sta zp_local0
    lda (zp_scroll_events),y
    asl a
    rol zp_local0 + 2
    asl a
    rol zp_local0 + 2
    asl a
    rol zp_local0 + 2
    sta ram_x_lo,x
    lda zp_local0 + 2
    sta ram_x_hi,x
    iny
    lda (zp_scroll_events),y
    asl a
    rol zp_arg0 + 1
    asl a
    rol zp_arg0 + 1
    asl a
    rol zp_arg0 + 1
    sta ram_y_lo,x
    lda zp_arg0 + 1
    sta ram_y_hi,x
    iny
    lda (zp_scroll_events),y
    asl a
    rol zp_local0
    asl a
    rol zp_local0
    sta ram_z_lo,x
    lda zp_local0
    clc
    adc #$80
    sta ram_z_hi,x
    lda zp_arg0
    cmp #STATE_CAPTOR
    beq @save_path_origin
    cmp #STATE_PATH_MOVER
    bne @read_payload_args
@save_path_origin:
    lda ram_z_lo,x
    sta zp_spawn_z_lo
    lda ram_z_hi,x
    sta zp_path_contact
    lda ram_x_lo,x
    ora #$04
    sta ram_origin_x_lo,x
    sta ram_x_lo,x
    lda ram_x_hi,x
    sta ram_origin_x_hi,x
    lda ram_y_lo,x
    ora #$04
    sta ram_origin_y_lo,x
    sta ram_y_lo,x
    lda ram_y_hi,x
    sta ram_origin_y_hi,x
@read_payload_args:
    iny
    lda zp_arg0
    cmp #STATE_SILLY_FIXED
    bcc @check_press_or_marble
    cmp #STATE_MOVING_REENTRY
    bcc @store_aux_arg
@check_press_or_marble:
    cmp #STATE_MOVING_PRESS
    beq @store_aux_arg
    cmp #STATE_MARBLE_MOVER
    bne @check_path_payload
    lda (zp_scroll_events),y
    sta ram_actor_aux,x
    iny
    lda (zp_scroll_events),y
    sta ram_contact_handler,x
    iny
    jmp @bind_event_slot
@store_aux_arg:
    lda (zp_scroll_events),y
    sta ram_actor_aux,x
    iny
    jmp @bind_event_slot
@check_path_payload:
    cmp #STATE_CAPTOR
    beq @store_path_payload
    cmp #STATE_PATH_MOVER
    bne @bind_event_slot
@store_path_payload:
    lda (zp_scroll_events),y
    sta ram_actor_aux,x
    sta ram_origin_path,x
    iny
    lda (zp_scroll_events),y
    sta ram_contact_handler,x
    iny
    lda #$00
    sta ram_draw_id,x
@bind_event_slot:
    lda zp_event_index
    sta ram_actor_event_index,x
    txa
    ldx zp_event_index
    sta ram_event_actor_slot,x
    inc ram_event_flags,x
    rts

; Declarative scroll-event spawn record macros:
;   spawn        state, win_lo, win_hi, x_cell, y_cell, z_qtr
;   spawn_aux    state, win_lo, win_hi, x_cell, y_cell, z_qtr, aux
;   spawn_path   state, win_lo, win_hi, x_cell, y_cell, z_qtr, path_off, contact
;   spawn_marble state, win_lo, win_hi, x_cell, y_cell, z_qtr, aux, contact
.macro spawn state, win_lo, win_hi, x_cell, y_cell, z_qtr
    .assert (state) <> STATE_INACTIVE, error, "spawn state must be nonzero"
    .byte state, win_lo, win_hi, x_cell, y_cell, z_qtr
.endmacro

.macro spawn_aux state, win_lo, win_hi, x_cell, y_cell, z_qtr, aux
    .assert ((state) >= STATE_SILLY_FIXED && (state) < STATE_MOVING_REENTRY) || (state) = STATE_MOVING_PRESS, error, "spawn_aux requires a 1-arg state"
    .byte state, win_lo, win_hi, x_cell, y_cell, z_qtr, aux
.endmacro

.macro spawn_path state, win_lo, win_hi, x_cell, y_cell, z_qtr, path_off, contact
    .assert (state) = STATE_CAPTOR || (state) = STATE_PATH_MOVER, error, "spawn_path requires STATE_CAPTOR or STATE_PATH_MOVER"
    .byte state, win_lo, win_hi, x_cell, y_cell, z_qtr, path_off, contact
.endmacro

.macro spawn_marble state, win_lo, win_hi, x_cell, y_cell, z_qtr, aux, contact
    .assert (state) = STATE_MARBLE_MOVER, error, "spawn_marble requires STATE_MARBLE_MOVER"
    .byte state, win_lo, win_hi, x_cell, y_cell, z_qtr, aux, contact
.endmacro

.macro end_events
    .byte STATE_INACTIVE
.endmacro

; Directional bytecode pool for STATE_PATH_MOVER / STATE_CAPTOR (PATH_* steps, PATH_LOOP <offset> jump).
.macro path_jump target
    .byte PATH_LOOP, target - path_programs
.endmacro

practice_events:
    spawn STATE_PRACTICE_FIXED_A, $27, $2B, $0A, $13, $09
    spawn STATE_PRACTICE_FIXED_B, $27, $2B, $13, $0B, $09
    spawn STATE_FINISH_SPRITE,    $60, $63, $3B, $43, $16
    spawn STATE_FINISH_SPRITE,    $63, $66, $40, $44, $16
    spawn STATE_DEFERRED_ANIM,    $65, $69, $3D, $4B, $18
    end_events

beginner_events:
    spawn_marble STATE_MARBLE_MOVER,  $30, $49, $1F, $1D, $1A, $00, $02
    spawn_path   STATE_PATH_MOVER,    $50, $57, $28, $2B, $24, path_beg_a - path_programs, $00
    spawn_path   STATE_PATH_MOVER,    $50, $57, $2B, $28, $24, path_beg_b - path_programs, $01
    spawn_path   STATE_PATH_MOVER,    $5A, $61, $2F, $39, $24, path_beg_c - path_programs, $02
    spawn        STATE_FINISH_SPRITE, $B5, $B7, $76, $78, $4E
    spawn        STATE_FINISH_SPRITE, $B7, $B9, $76, $7C, $4E
    end_events

path_programs:
path_beg_a:
    .byte PATH_POS_Y, PATH_POS_X, PATH_POS_Y, PATH_POS_Y, PATH_NEG_X, PATH_NEG_X, PATH_POS_Y, PATH_POS_X
    .byte PATH_NEG_Y, PATH_NEG_X, PATH_NEG_Y, PATH_NEG_X, PATH_NEG_Y, PATH_NEG_Y, PATH_POS_X, PATH_POS_X
    path_jump path_beg_a
path_beg_b:
    .byte PATH_POS_X, PATH_POS_Y, PATH_POS_X, PATH_POS_X, PATH_NEG_Y, PATH_NEG_Y, PATH_POS_X, PATH_POS_Y
    .byte PATH_NEG_X, PATH_NEG_Y, PATH_NEG_X, PATH_NEG_Y, PATH_NEG_X, PATH_NEG_X, PATH_POS_Y, PATH_POS_Y
    path_jump path_beg_b
path_beg_c:
    .byte PATH_NEG_Y, PATH_POS_X, PATH_NEG_Y, PATH_POS_X, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_X, PATH_POS_Y
    .byte PATH_NEG_X, PATH_POS_Y, PATH_POS_Y, PATH_POS_X, PATH_POS_X, PATH_POS_Y, PATH_NEG_X, PATH_NEG_X
    path_jump path_beg_c
path_int_a:
    .byte PATH_POS_X, PATH_POS_X, PATH_POS_X, PATH_POS_X, PATH_NEG_Y, PATH_NEG_Y
    .byte PATH_POS_Y, PATH_POS_Y, PATH_NEG_X, PATH_NEG_X, PATH_NEG_X, PATH_NEG_X
    path_jump path_int_a
path_int_b:
    .byte PATH_POS_Y, PATH_POS_Y, PATH_POS_Y, PATH_POS_Y, PATH_NEG_X, PATH_NEG_X
    .byte PATH_POS_X, PATH_POS_X, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y
    path_jump path_int_b
path_int_c:
    .byte PATH_POS_Y, PATH_NEG_X, PATH_POS_Y, PATH_POS_X, PATH_POS_X, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_X
    path_jump path_int_c
path_int_d:
    .byte PATH_NEG_X, PATH_POS_Y, PATH_POS_X
path_int_d_mid:
    .byte PATH_POS_Y, PATH_POS_Y, PATH_POS_Y, PATH_POS_Y, PATH_POS_Y, PATH_POS_Y, PATH_POS_X
    .byte PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_X, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y
    path_jump path_int_d
path_int_e:
    .byte PATH_POS_X, PATH_POS_Y, PATH_POS_Y, PATH_POS_Y
path_int_e_mid:
    .byte PATH_POS_X, PATH_NEG_Y, PATH_NEG_X, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y, PATH_NEG_Y
path_int_e_tail:
    .byte PATH_NEG_X, PATH_POS_Y, PATH_POS_Y, PATH_POS_Y, PATH_POS_Y
    path_jump path_int_e
path_ult_loop:
    .byte PATH_NEG_X, PATH_NEG_Y, PATH_NEG_X, PATH_POS_Y, PATH_NEG_X, PATH_NEG_Y, PATH_POS_Y
    .byte PATH_POS_X, PATH_NEG_Y, PATH_POS_X, PATH_POS_Y, PATH_POS_X, PATH_NEG_Y, PATH_POS_Y
    path_jump path_ult_loop
    .assert (* - path_programs) = 148, error, "path_programs pool must stay 148 bytes"

intermediate_events:
    spawn_path STATE_PATH_MOVER,    $40, $46, $1C, $27, $10, path_int_a - path_programs, $00
    spawn_path STATE_PATH_MOVER,    $40, $46, $27, $1C, $10, path_int_b - path_programs, $01
    spawn_path STATE_CAPTOR,        $54, $5B, $33, $35, $10, path_int_c - path_programs, $00
    spawn_path STATE_CAPTOR,        $5A, $61, $3D, $37, $10, path_int_d - path_programs, $01
    spawn_path STATE_CAPTOR,        $5A, $61, $3D, $38, $10, path_int_d_mid - path_programs, $00
    spawn_path STATE_CAPTOR,        $5E, $65, $3D, $40, $10, path_int_e - path_programs, $01
    spawn_path STATE_CAPTOR,        $5E, $65, $3F, $44, $10, path_int_e_mid - path_programs, $00
    spawn_path STATE_CAPTOR,        $5E, $65, $3F, $3D, $10, path_int_e_tail - path_programs, $00
    spawn      STATE_FINISH_SPRITE, $93, $95, $5F, $56, $44
    spawn      STATE_FINISH_SPRITE, $94, $97, $5F, $59, $44
    end_events

aerial_events:
    spawn_aux STATE_MOVING_PRESS,   $42, $44, $1C, $21, $15, $00
    spawn_aux STATE_MOVING_PRESS,   $42, $44, $22, $1B, $15, $01
    spawn_aux STATE_MOVING_PRESS,   $44, $46, $1C, $28, $15, $02
    spawn_aux STATE_MOVING_PRESS,   $44, $46, $22, $20, $15, $03
    spawn_aux STATE_MOVING_PRESS,   $4A, $4C, $23, $2A, $15, $04
    spawn_aux STATE_MOVING_PRESS,   $4A, $4C, $2C, $24, $15, $05
    spawn     STATE_GROUP_ASSIGN,   $54, $5D, $30, $3F, $17
    spawn     STATE_GROUP_ASSIGN,   $5E, $65, $38, $3F, $1F
    spawn     STATE_GROUP_ASSIGN,   $68, $6F, $45, $46, $1F
    spawn     STATE_CONTACT_HAZARD, $89, $8E, $5C, $60, $29
    spawn     STATE_CONTACT_HAZARD, $8A, $8F, $5E, $60, $29
    spawn     STATE_CONTACT_HAZARD, $8B, $90, $60, $60, $29
    spawn     STATE_CONTACT_HAZARD, $8C, $91, $62, $60, $29
    spawn     STATE_FINISH_SPRITE,  $8D, $91, $5F, $67, $29
    spawn     STATE_FINISH_SPRITE,  $90, $93, $5F, $6B, $29
    end_events

silly_events:
    spawn     STATE_FINISH_SPRITE, $21, $27, $0A, $0C, $00
    spawn     STATE_FINISH_SPRITE, $21, $27, $0A, $10, $00
    spawn_aux STATE_ADVANCE_ANIM,  $42, $50, $36, $2F, $06, $00
    spawn_aux STATE_ADVANCE_ANIM,  $42, $50, $35, $2E, $06, $01
    spawn_aux STATE_ADVANCE_ANIM,  $42, $4A, $2F, $26, $06, $02
    spawn_aux STATE_ADVANCE_ANIM,  $42, $4A, $30, $25, $06, $03
    spawn_aux STATE_ADVANCE_ANIM,  $38, $44, $29, $20, $06, $04
    spawn_aux STATE_ADVANCE_ANIM,  $38, $44, $2B, $1E, $06, $05
    spawn_aux STATE_ADVANCE_ANIM,  $42, $49, $2A, $29, $06, $05
    spawn_aux STATE_SILLY_FIXED,   $7C, $89, $52, $5A, $28, $00
    spawn_aux STATE_SILLY_FIXED,   $7C, $89, $58, $5A, $28, $01
    spawn_aux STATE_SILLY_AXIS,    $7C, $89, $5A, $54, $28, $02
    spawn_aux STATE_SILLY_AXIS,    $7C, $89, $58, $50, $28, $03
    spawn_aux STATE_SILLY_DIR,     $7C, $89, $51, $54, $28, $04
    spawn_aux STATE_SILLY_DIR,     $7C, $89, $56, $51, $28, $05
    end_events

ultimate_events:
    spawn_path   STATE_CAPTOR,        $40, $45, $23, $2B, $06, path_ult_loop - path_programs, $00
    spawn_path   STATE_CAPTOR,        $55, $59, $3C, $33, $0E, path_ult_loop - path_programs, $00
    spawn_marble STATE_MARBLE_MOVER,  $68, $73, $4D, $4C, $0E, $03, $03
    spawn        STATE_FINISH_SPRITE, $70, $72, $51, $53, $0E
    spawn        STATE_FINISH_SPRITE, $71, $73, $53, $53, $0E
    end_events

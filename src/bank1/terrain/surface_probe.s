; Bank 1: Terrain coordinate walk, dispatch, height grids and contact tests.

; Runs height-only surface probe (zp_probe_mode=0) after clearing actor X's ram_z_frac.
; In: X, zp_course, zp_player_grounded, zp_racing, zp_course_surface_ptr, zp_course_surface_ptr+1, zp_marble_phase
; Out: none
; Clobbers: A, X, Y, C, Z, N, V, zp_arg0, zp_arg0+1, zp_name_key, zp_input_state, zp_src_lo, zp_src_hi, zp_dispatch_lo, zp_dispatch_hi, zp_cursor_x, zp_cursor_y, zp_surface_result, zp_surface_distance, zp_surface_height_lo, zp_surface_height_hi, zp_wall_response_gate, zp_probe_slot, zp_pending_player_phase, zp_probe_mode, zp_marble_position
probe_surface_zero_z_frac:
    lda #PROBE_MODE_HEIGHT_ONLY
    sta zp_probe_mode
    sta ram_z_frac,x
    jmp probe_course_surface

; Sets player slot X (< FIRST_SPAWN_SLOT) to STATE_RESPAWN and returns zp_surface_result = $FF (no contact).
surface_respawn_player:
    cpx #FIRST_SPAWN_SLOT
    bcs @mark_no_contact
    lda #STATE_RESPAWN
    sta ram_actor_state,x
@mark_no_contact:
    lda #$FF
    sta zp_surface_result
    rts

; Probes terrain height/contact for actor X by walking its diagonal stream along X- or Y-major axis.
; In: X, zp_course, zp_player_grounded, zp_racing, zp_course_surface_ptr, zp_course_surface_ptr+1, zp_probe_mode, zp_marble_phase
; Out: none
; Clobbers: A, X, Y, C, Z, N, V, zp_arg0, zp_arg0+1, zp_name_key, zp_input_state, zp_src_lo, zp_src_hi, zp_dispatch_lo, zp_dispatch_hi, zp_cursor_x, zp_cursor_y, zp_surface_result, zp_surface_distance, zp_surface_height_lo, zp_surface_height_hi, zp_wall_response_gate, zp_probe_slot, zp_pending_player_phase, zp_marble_position
probe_course_surface:
    lda #$FF
    sta zp_input_state
    sta zp_probe_slot
    lda #$01
    sta ram_probe_continue_fall
    sta zp_surface_result
    sta zp_wall_response_gate
    sta zp_pending_player_phase
    cpx #FIRST_SPAWN_SLOT
    bcs @extract_cell_coords
    sta zp_surface_step,x
    lda #$00
    sta zp_player_timer,x
    lda zp_marble_phase,x
    sta zp_marble_position
    lda #$01
    sta zp_marble_phase,x
    lda #$FF
    sta zp_surface_control,x
    lda zp_racing,x
    beq @extract_cell_coords
    lda zp_player_grounded,x
    bne @extract_cell_coords
    lda zp_probe_mode
    beq @extract_cell_coords
    lda ram_screen_y_hi,x
    cmp #$81
    bcs surface_respawn_player
@extract_cell_coords:
    lda ram_x_lo,x
    and #$07
    sta zp_cursor_x
    lda ram_x_lo,x
    sta zp_arg0
    lda ram_x_hi,x
    lsr a
    ror zp_arg0
    lsr a
    ror zp_arg0
    lsr a
    ror zp_arg0
    lda ram_y_lo,x
    and #$07
    sta zp_cursor_y
    lda ram_y_lo,x
    sta zp_arg0 + 1
    lda ram_y_hi,x
    lsr a
    ror zp_arg0 + 1
    lsr a
    ror zp_arg0 + 1
    lsr a
    ror zp_arg0 + 1
    lda zp_arg0
    cmp zp_arg0 + 1
    bcs @check_course_bound
    lda zp_arg0 + 1
@check_course_bound:
    ldy zp_course
    cmp course_side_limits,y
    bcc @load_diagonal_stream
    jmp surface_respawn_player
@load_diagonal_stream:
    asl a
    tay
    lda (zp_course_surface_ptr),y
    sta zp_src_lo
    iny
    lda (zp_course_surface_ptr),y
    sta zp_src_hi
    ldy #$01
    lda (zp_src_lo),y
    sta zp_surface_height_lo
    iny
    lda (zp_src_lo),y
    sta zp_surface_height_hi
    lda zp_arg0
    sec
    sbc zp_arg0 + 1
    bcc @walk_y_major
    jmp surface_step_column_stream
@walk_y_major:
    eor #$FF
    clc
    adc #$01
    sta zp_surface_distance
    ldy #$00
    lda (zp_src_lo),y
    clc
    adc zp_src_lo
    sta zp_src_lo
    lda zp_src_hi
    adc #$00
    sta zp_src_hi
    lda zp_surface_distance
    bne @step_y_major
    beq surface_read_column_control
@step_y_major:
    lda (zp_src_lo),y
    and #$7F
    tax
    cpx #TERRAIN_CTRL_BASE
    bcc @consume_y_major_cell
    cpx #TERRAIN_CTRL_ESCAPE
    beq @escape_y_major_cell
    jsr decode_y_major_control
    jmp @step_y_major
@step_repeat_flat:
    dec zp_surface_distance
    beq surface_branch_cell_code
    iny
    dec zp_surface_distance
    bne @step_y_major
    jmp surface_read_column_control
@escape_y_major_cell:
    iny
    lda (zp_src_lo),y
    tax
@consume_y_major_cell:
    cpx #TERRAIN_CELL_TWO_FLATS
    beq @step_repeat_flat
    jsr subtract_y_major_step
    dec zp_surface_distance
    bne @step_y_major

; Consumes leading Y-major control opcodes (and TERRAIN_CTRL_ESCAPE) at the target cell before cell dispatch.
surface_read_column_control:
    lda (zp_src_lo),y
    tax
    and #TERRAIN_CTRL_BASE
    beq surface_resolve_special_code
    cpx #TERRAIN_CTRL_ESCAPE
    beq @skip_y_escape_prefix
    jsr decode_y_major_control
    jmp surface_read_column_control
@skip_y_escape_prefix:
    iny

; Branch relay to surface_resolve_special_code when a 2-flat ($14) cell lands directly on target.
surface_branch_cell_code:
    jmp surface_resolve_special_code

; Walks zp_surface_distance = cell_x - cell_y steps along the X-major terrain stream from offset +3.
surface_step_column_stream:
    sta zp_surface_distance
    iny
    lda zp_surface_distance
    bne @step_x_major
    beq surface_check_cell_control
@step_x_major:
    lda (zp_src_lo),y
    and #$7F
    tax
    cpx #TERRAIN_CTRL_BASE
    bcc @consume_x_major_cell
    cpx #TERRAIN_CTRL_ESCAPE
    beq @escape_x_major_cell
    jsr decode_x_major_control
    jmp @step_x_major
@step_repeat_flat:
    dec zp_surface_distance
    beq surface_resolve_special_code
    iny
    dec zp_surface_distance
    bne @step_x_major
    jmp surface_check_cell_control
@escape_x_major_cell:
    iny
    lda (zp_src_lo),y
    tax
@consume_x_major_cell:
    cmp #TERRAIN_CELL_TWO_FLATS
    beq @step_repeat_flat
    jsr subtract_x_major_step
    dec zp_surface_distance
    bne @step_x_major

; Consumes leading X-major control opcodes (and TERRAIN_CTRL_ESCAPE) at the target cell before cell dispatch.
surface_check_cell_control:
    lda (zp_src_lo),y
    tax
    and #TERRAIN_CTRL_BASE
    beq surface_resolve_special_code
    cpx #TERRAIN_CTRL_ESCAPE
    beq @skip_x_escape_prefix
    jsr decode_x_major_control
    jmp surface_check_cell_control
@skip_x_escape_prefix:
    iny

; Maps packed double-flat cell codes $14/$94 to flat solid codes $03/$83 before handler dispatch.
surface_resolve_special_code:
    lda (zp_src_lo),y
    cmp #TERRAIN_CELL_TWO_FLATS_HI
    beq @flat_high_bit
    cmp #TERRAIN_CELL_TWO_FLATS
    bne surface_dispatch_cell_handler
    lda #TERRAIN_CELL_FLAT_LO
    bne surface_dispatch_cell_handler
@flat_high_bit:
    lda #TERRAIN_CELL_FLAT_HI

; Latches raw surface cell code (bit 7 = snap-bypass flag) in zp_name_key ($1C) and dispatches via surface_handlers[A & $7F].
surface_dispatch_cell_handler:
    sta zp_name_key         ; phase role: raw Bank 1 surface cell code (read back at surface_finalize_contact)
    and #$7F
    asl a
    tax
    lda surface_handlers,x
    sta zp_dispatch_lo
    lda surface_handlers + 1,x
    sta zp_dispatch_hi
    jmp (zp_dispatch_lo)

surface_handlers:  .word surface_half_sum_uv, surface_half_u, surface_half_v, surface_flat
    .word surface_forward_u, surface_half_reverse_u, surface_reverse_u, surface_forward_v
    .word surface_half_reverse_v, surface_reverse_v, surface_min_uv, surface_half_min_uv
    .word surface_half_min_reverse_u_v, surface_min_reverse_u_v, surface_diagonal_profile_00
    .word surface_diagonal_profile_01, surface_clear_counter_flat, surface_phase_gated_drop
    .word surface_clear_player_flag_flat, surface_start_aerial_phase, surface_repeat_flat
    .word surface_clear_counter_half_u, surface_return_unchanged, surface_diagonal_profile_02
    .word surface_diagonal_profile_03, surface_diagonal_profile_04, surface_forward_u, surface_half_u
    .word surface_flat, surface_half_reverse_u, surface_reverse_u, surface_diagonal_profile_05
    .word surface_v_with_u_profile, surface_diagonal_grid_page_zero, surface_diagonal_grid_page_one, surface_diagonal_grid_page_two
    .word surface_diagonal_grid_page_three, surface_diagonal_profile_06, surface_half_max_v_reverse_u
    .word surface_half_max_u_reverse_v, surface_flat, surface_drop_grid_c_page_zero, surface_drop_grid_c_page_one
    .word surface_drop_grid_c_page_two, surface_diagonal_profile_07, surface_diagonal_profile_08
    .word surface_diagonal_profile_09, surface_diagonal_profile_10, surface_drop_grid_a_page_zero
    .word surface_drop_grid_c_page_three, surface_flat, surface_flat, surface_flat
    .word surface_flat, surface_flat, surface_flat, surface_drop_grid_a_page_one
    .word surface_diagonal_profile_11, surface_drop_grid_a_page_two, surface_checkpoint_or_dynamic_height
    .word surface_flat, surface_flat, surface_flat, surface_diagonal_profile_12
    .word surface_diagonal_profile_13, surface_clear_counter_reverse_u, surface_diagonal_profile_14
    .word surface_forward_step, surface_reversed_step, surface_drop_grid_a_page_one, surface_double_profile_height
    .word surface_diagonal_profile_15, surface_extended_diagonal_profile_00
    .word surface_extended_diagonal_profile_01

; Surface handler: extended diagonal profile 1 (drop = diagonal_extension_a[$10 | (8 + u - v)], secondary = $09).
surface_extended_diagonal_profile_01:
    lda #$11
    jmp surface_decode_diagonal_nibble

; Surface handler: extended diagonal profile 0 (drop = diagonal_extension_a[8 + u - v], secondary = $09).
surface_extended_diagonal_profile_00:
    lda #$01
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 15 (drop = diagonal_page_a[$F0 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_15:
    lda #$F0
    jmp surface_decode_diagonal_nibble

; Surface handler: doubled bevel grid (drop = drop_grid_b[(u << 3) | (7 - v)] << 1).
surface_double_profile_height:
    lda #$00
    jsr index_surface_grid
    lda drop_grid_b,x
    asl a
    jmp compute_surface_contact_z

; Surface handler: reversed X step (drop = 0 for u < 4, 8 for u >= 4 via surface_step_drop[7 - u]).
surface_reversed_step:
    lda #$07
    sec
    sbc zp_cursor_x
    tay
    jmp surface_apply_step_drop

; Surface handler: forward X step (drop = 8 for u < 4, 0 for u >= 4 via surface_step_drop[u]).
surface_forward_step:
    ldy zp_cursor_x

; Applies drop = surface_step_drop[Y], decrements zp_surface_step[actor] for players, and computes contact Z.
surface_apply_step_drop:
    lda surface_step_drop,y
    ldx zp_actor_index
    cpx #FIRST_SPAWN_SLOT
    bcs @apply_contact_z
    dec zp_surface_step,x
@apply_contact_z:
    jmp compute_surface_contact_z

surface_step_drop:  .byte 8, 8, 8, 8, 0, 0, 0, 0

; Surface handler: diagonal profile 14 (drop = diagonal_page_a[$E0 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_14:
    lda #$E0
    jmp surface_decode_diagonal_nibble

; Surface handler: clears player zp_surface_step and delegates to surface_reverse_u (drop = u + 1).
surface_clear_counter_reverse_u:
    ldx zp_actor_index
    cpx #FIRST_SPAWN_SLOT
    bcs @enter_reverse_u
    lda #$00
    sta zp_surface_step,x
@enter_reverse_u:
    jmp surface_reverse_u

; Surface handler: diagonal profile 13 (drop = diagonal_page_a[$D0 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_13:
    lda #$D0
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 12 (drop = diagonal_page_a[$C0 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_12:
    lda #$C0
    jmp surface_decode_diagonal_nibble

; Surface handler ($3B): grounded players record checkpoint (param >= 0) or use dynamic_heights[aerial_phase] (param < 0).
surface_checkpoint_or_dynamic_height:
    iny
    ldx zp_actor_index
    cpx #FIRST_SPAWN_SLOT
    bcs @probe_flat
    lda zp_player_grounded,x
    beq @probe_flat
    lda zp_probe_mode
    beq @probe_flat
    lda (zp_src_lo),y
    bpl @record_checkpoint
    and #$3F
    sta zp_surface_control,x
    tay
    ldx ram_aerial_cell_phase,y
    lda dynamic_heights,x
    jmp compute_surface_contact_z
@record_checkpoint:
    sta zp_input_state
@probe_flat:
    jmp surface_flat

; 16-phase moving-platform height curve: 4-unit rise (0..24), 5-phase plateau (24), 4-unit fall (20..4).
dynamic_heights:
    .repeat 6, i
        .byte i * 4
    .endrepeat
    .repeat 5
        .byte 24
    .endrepeat
    .repeat 5, i
        .byte 20 - i * 4
    .endrepeat
    .assert * - dynamic_heights = 16, error, "dynamic_heights phase count"

; Surface handler: 8x8 drop-grid page 2 (drop = drop_grid_a[$80 | (u << 3) | (7 - v)], i.e. drop_grid_b page 1).
surface_drop_grid_a_page_two:
    lda #$80
    jmp read_drop_grid_a_b

; Surface handler: diagonal profile 11 (drop = diagonal_page_a[$B0 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_11:
    lda #$B0
    jmp surface_decode_diagonal_nibble

; Surface handler: 8x8 drop-grid page 1 (drop = drop_grid_a[$40 | (u << 3) | (7 - v)], i.e. drop_grid_b page 0).
surface_drop_grid_a_page_one:
    lda #$40
    jmp read_drop_grid_a_b

; Surface handler: 8x8 drop_grid_c page 3 (drop = drop_grid_c[$C0 | (u << 3) | (7 - v)]).
surface_drop_grid_c_page_three:
    lda #$C0
    jmp read_drop_grid_c

; Surface handler: 8x8 drop-grid page 0 (drop = drop_grid_a[(u << 3) | (7 - v)]).
surface_drop_grid_a_page_zero:
    lda #$00

; Indexes drop_grid_a (+drop_grid_b) by A | (u << 3) | (7 - v) and computes contact Z.
read_drop_grid_a_b:
    jsr index_surface_grid
    lda drop_grid_a,x
    jmp compute_surface_contact_z

; 8x8 height-drop matrix (sub-cell u=0..7, v=0..7) for curved ramp geometry.
drop_grid_a:
    .byte  8,  8,  8,  8,  8,  8,  8,  8,  7,  7,  7,  7,  7,  7,  7,  7
    .byte  6,  6,  6,  6,  6,  7,  7,  7,  5,  5,  5,  5,  5,  6,  6,  6
    .byte  3,  4,  4,  5,  5,  5,  6,  6,  2,  3,  3,  4,  4,  5,  5,  5
    .byte  1,  2,  2,  3,  3,  4,  4,  5,  0,  1,  1,  2,  2,  3,  3,  4
    .assert * - drop_grid_a = 64, error, "drop_grid_a size"
.assert drop_grid_a + 64 = drop_grid_b, error, "drop-grid pages must remain contiguous"

; Two 8x8 height-drop matrices (128 bytes total) for gentle corner bevels.
drop_grid_b:
    .byte  0,  0,  0,  0,  0,  0,  0,  0,  1,  0,  0,  0,  0,  0,  0,  0
    .byte  1,  1,  0,  0,  0,  0,  0,  0,  2,  1,  1,  0,  0,  0,  0,  0
    .byte  2,  2,  1,  1,  0,  0,  0,  0,  3,  2,  2,  1,  1,  0,  0,  0
    .byte  3,  3,  2,  2,  1,  1,  0,  0,  4,  3,  3,  2,  2,  1,  1,  0
    .byte  0,  1,  1,  2,  2,  3,  3,  4,  0,  1,  1,  2,  2,  3,  3,  3
    .byte  0,  1,  1,  2,  2,  2,  3,  3,  0,  0,  1,  1,  2,  2,  2,  2
    .byte  0,  0,  1,  1,  1,  2,  2,  2,  0,  0,  1,  1,  1,  2,  2,  1
    .byte  0,  0,  0,  0,  1,  1,  1,  1,  0,  0,  0,  0,  0,  0,  0,  0
    .assert * - drop_grid_b = 128, error, "drop_grid_b size"

; Surface handler: diagonal profile 10 (drop = diagonal_page_a[$A0 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_10:
    lda #$A0
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 9 (drop = diagonal_page_a[$90 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_09:
    lda #$90
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 8 (drop = diagonal_page_a[$80 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_08:
    lda #$80
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 7 (drop = diagonal_page_a[$70 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_07:
    lda #$70
    jmp surface_decode_diagonal_nibble

; Surface handler: 8x8 drop_grid_c page 2 (drop = drop_grid_c[$80 | (u << 3) | (7 - v)]).
surface_drop_grid_c_page_two:
    lda #$80
    jmp read_drop_grid_c

; Surface handler: 8x8 drop_grid_c page 1 (drop = drop_grid_c[$40 | (u << 3) | (7 - v)]).
surface_drop_grid_c_page_one:
    lda #$40
    jmp read_drop_grid_c

; Surface handler: 8x8 drop_grid_c page 0 (drop = drop_grid_c[(u << 3) | (7 - v)]).
surface_drop_grid_c_page_zero:
    lda #$00

; Indexes drop_grid_c by A | (u << 3) | (7 - v) and computes contact Z.
read_drop_grid_c:
    jsr index_surface_grid
    lda drop_grid_c,x
    jmp compute_surface_contact_z

; Four 8x8 height-drop matrices (256 bytes, pages 0..3) indexed by read_drop_grid_c.
drop_grid_c:
    .byte 12, 11, 10,  9,  7,  6,  5,  4, 11, 10,  9,  8,  6,  5,  4,  3
    .byte  9,  8,  7,  6,  5,  4,  3,  3,  7,  6,  5,  4,  4,  3,  2,  2
    .byte  5,  5,  4,  4,  3,  3,  2,  2,  3,  3,  3,  2,  2,  1,  1,  1
    .byte  1,  1,  1,  1,  1,  1,  1,  1,  0,  0,  0,  0,  0,  0,  0,  0
    .byte 20, 18, 16, 15, 14, 12, 10,  8, 18, 17, 16, 14, 13, 11,  9,  7
    .byte 15, 14, 12, 11, 10,  9,  7,  6, 13, 12, 11, 10,  9,  8,  7,  5
    .byte 11, 10,  9,  7,  6,  5,  4,  3,  9,  8,  7,  6,  5,  4,  3,  2
    .byte  6,  5,  4,  4,  3,  2,  2,  1,  4,  3,  3,  2,  2,  1,  1,  0
    .byte  4,  4,  4,  4,  4,  4,  4,  4,  3,  3,  4,  4,  4,  5,  5,  5
    .byte  3,  3,  4,  4,  4,  5,  5,  5,  2,  2,  3,  4,  4,  5,  5,  6
    .byte  2,  2,  3,  4,  5,  5,  6,  6,  1,  1,  2,  3,  4,  5,  6,  7
    .byte  1,  1,  2,  3,  4,  5,  6,  7,  0,  1,  2,  3,  5,  6,  7,  8
    .byte 22, 21, 20, 19, 19, 18, 17, 16, 20, 19, 19, 18, 17, 16, 15, 14
    .byte 18, 17, 16, 16, 15, 14, 13, 12, 16, 15, 14, 13, 12, 12, 11, 10
    .byte 14, 13, 12, 11, 10,  9,  8,  7, 12, 11, 10,  9,  8,  7,  6,  5
    .byte 10,  9,  8,  7,  6,  5,  4,  3,  8,  7,  6,  5,  3,  2,  1,  0
    .assert * - drop_grid_c = 256, error, "drop_grid_c size"

; Surface handler: half-slope corner (drop = 4 - (max(u, 7 - v) >> 1)).
surface_half_max_u_reverse_v:
    lda #$07
    sec
    sbc zp_cursor_y
    cmp zp_cursor_x
    bcs surface_half_from_four
    lda zp_cursor_x
    bpl surface_half_from_four

; Surface handler: half-slope corner (drop = 4 - (max(7 - u, v) >> 1)).
surface_half_max_v_reverse_u:
    lda #$07
    sec
    sbc zp_cursor_x
    cmp zp_cursor_y
    bcs surface_half_from_four
    lda zp_cursor_y

; Computes half-slope drop = 4 - (A >> 1) via surface_subtract_height_offset.
surface_half_from_four:
    lsr a
    ldy #$04
    jmp surface_subtract_height_offset

; Surface handler: diagonal profile 6 (drop = diagonal_page_a[$60 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_06:
    lda #$60
    jmp surface_decode_diagonal_nibble

; Surface handler: 8x8 diagonal_profile page 3 (drop = diagonal_profile[$C0 | (u << 3) | (7 - v)]).
surface_diagonal_grid_page_three:
    lda #$C0
    bne read_diagonal_grid

; Surface handler: 8x8 diagonal_profile page 2 (drop = diagonal_profile[$80 | (u << 3) | (7 - v)]).
surface_diagonal_grid_page_two:
    lda #$80
    bne read_diagonal_grid

; Surface handler: 8x8 diagonal_profile page 1 (drop = diagonal_profile[$40 | (u << 3) | (7 - v)]).
surface_diagonal_grid_page_one:
    lda #$40
    bne read_diagonal_grid

; Surface handler: 8x8 diagonal_profile page 0 (drop = diagonal_profile[(u << 3) | (7 - v)]).
surface_diagonal_grid_page_zero:
    lda #$00

; Indexes diagonal_profile by A | (u << 3) | (7 - v) and computes contact Z.
read_diagonal_grid:
    jsr index_surface_grid
    lda diagonal_profile,x
    jmp compute_surface_contact_z

; Computes 8x8 surface-grid index X = A | (u << 3) | (7 - v) for page bits in A.
; In: A, zp_cursor_x, zp_cursor_y
; Out: A, X, C, Z, N, V, zp_arg0
; Clobbers: none
index_surface_grid:
    sta zp_arg0
    lda #$07
    sec
    sbc zp_cursor_y
    ora zp_arg0
    sta zp_arg0
    lda zp_cursor_x
    asl a
    asl a
    asl a
    ora zp_arg0
    tax
    rts

; Four 8x8 diagonal slope height-drop matrices (256 bytes, pages 0..3) indexed by read_diagonal_grid.
diagonal_profile:
    .byte  0,  1,  2,  3,  3,  4,  5,  6,  1,  1,  3,  4,  4,  5,  6,  7
    .byte  1,  2,  3,  5,  5,  6,  7,  8,  2,  3,  4,  6,  6,  7,  8,  9
    .byte  2,  3,  4,  6,  7,  7,  8,  9,  3,  4,  5,  7,  7,  8,  9, 10
    .byte  3,  4,  6,  7,  8,  9, 10, 11,  4,  5,  7,  8,  9, 10, 11, 12
    .byte  0,  2,  4,  5,  6,  8,  9, 10,  1,  3,  5,  6,  7,  9, 10, 11
    .byte  2,  4,  6,  7,  8, 10, 11, 12,  3,  5,  7,  8,  9, 11, 12, 13
    .byte  5,  6,  7,  8,  9, 11, 12, 13,  6,  7,  8,  9, 10, 12, 13, 14
    .byte  7,  8,  9, 10, 11, 13, 14, 15,  8,  9, 10, 11, 12, 14, 15, 16
    .byte  0,  1,  1,  2,  2,  3,  3,  4,  0,  1,  2,  3,  3,  4,  5,  5
    .byte  0,  1,  2,  3,  3,  4,  5,  6,  0,  1,  2,  3,  4,  5,  6,  7
    .byte  0,  1,  2,  3,  4,  5,  6,  7,  0,  1,  2,  4,  5,  6,  7,  8
    .byte  0,  1,  2,  4,  6,  7,  8,  9,  0,  2,  4,  5,  6,  7,  9, 10
    .byte  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  1,  1
    .byte  0,  0,  0,  1,  1,  1,  2,  2,  0,  0,  1,  1,  1,  1,  2,  2
    .byte  0,  1,  1,  2,  2,  2,  3,  3,  0,  1,  2,  2,  2,  3,  3,  4
    .byte  0,  1,  2,  3,  3,  4,  4,  5,  0,  1,  2,  3,  3,  4,  5,  6
    .assert * - diagonal_profile = 256, error, "diagonal_profile size"

; Surface handler: skewed ramp (drop = (8 - v) + surface_u_addends[u]).
surface_v_with_u_profile:
    lda #$08
    sec
    sbc zp_cursor_y
    ldx zp_cursor_x
    clc
    adc surface_u_addends,x
    jmp compute_surface_contact_z

surface_u_addends:  .byte 0, 1, 2, 2, 3, 4, 4, 5

; Surface handler: diagonal profile 5 (drop = diagonal_page_a[$50 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_05:
    lda #$50
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 4 (drop = diagonal_page_a[$40 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_04:
    lda #$40
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 3 (drop = diagonal_page_a[$30 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_03:
    lda #$30
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 2 (drop = diagonal_page_a[$20 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_02:
    lda #$20
    jmp surface_decode_diagonal_nibble

; Surface handler: no-op void/passthrough cell returning immediately with probe state unchanged.
surface_return_unchanged:
    rts

; Surface handler: clears player zp_surface_step and delegates to surface_half_u (drop = 4 - (u >> 1)).
surface_clear_counter_half_u:
    ldx zp_actor_index
    cpx #FIRST_SPAWN_SLOT
    bcs @enter_half_u
    lda #$00
    sta zp_surface_step,x
@enter_half_u:
    jmp surface_half_u

; Surface handler: delegates cell $14 directly to surface_flat (drop = 0).
surface_repeat_flat:
    jmp surface_flat

; Surface handler: triggers zp_aerial_phase=1 (flat, drop=0) when phase=0 and ram_z_lo=$70, else drop=8.
surface_start_aerial_phase:
    lda zp_aerial_phase
    bne surface_flat_offset_eight
    ldx zp_actor_index
    ldy ram_z_lo,x
    cpy #$70
    bne surface_flat_offset_eight
    sta zp_player_offset,x
    inc zp_aerial_phase
    jmp surface_flat

; Surface handler: clears player zp_marble_phase and delegates to surface_flat (drop = 0).
surface_clear_player_flag_flat:
    ldx zp_actor_index
    cpx #FIRST_SPAWN_SLOT
    bcs @enter_flat
    lda #$00
    sta zp_marble_phase,x
@enter_flat:
    jmp surface_flat

; Surface handler: drops flat by 8 when (zp_aerial_phase & $40) and zp_marble_position are nonzero, else flat (drop = 0).
surface_phase_gated_drop:
    lda zp_aerial_phase
    and #$40
    beq surface_clear_player_flag_flat
    lda zp_marble_position
    beq surface_clear_player_flag_flat

; Surface handler: lowered flat surface (drop = 8, contact Z = H - 16).
surface_flat_offset_eight:
    lda #$00
    ldy #$08
    jmp surface_subtract_height_offset

; Surface handler: clears player zp_surface_step and delegates to surface_flat (drop = 0).
surface_clear_counter_flat:
    ldx zp_actor_index
    cpx #FIRST_SPAWN_SLOT
    bcs @enter_flat
    lda #$00
    sta zp_surface_step,x
@enter_flat:
    jmp surface_flat

; Surface handler: diagonal profile 1 (drop = diagonal_page_a[$10 | (8 + u - v)], secondary = diagonal_page_b).
surface_diagonal_profile_01:
    lda #$10
    jmp surface_decode_diagonal_nibble

; Surface handler: diagonal profile 0 (drop = diagonal_page_a[8 + u - v], secondary = diagonal_page_b).
surface_diagonal_profile_00:
    lda #$00

; Decodes diagonal profile index (A & $F0) | (8 + u - v) from base (bit0=0) or extension (bit0=1) pages.
surface_decode_diagonal_nibble:
    pha
    and #$F0
    sta zp_arg0
    lda #$08
    sec
    sbc zp_cursor_y
    clc
    adc zp_cursor_x
    ora zp_arg0
    tax
    pla
    lsr a
    bcc @lookup_base_page
    lda diagonal_extension_b,x
    sta zp_surface_secondary
    lda diagonal_extension_a,x
    jmp compute_surface_contact_z
@lookup_base_page:
    lda diagonal_page_b,x
    sta zp_surface_secondary
    lda diagonal_page_a,x
    jmp compute_surface_contact_z

; Surface handler: full-slope valley (drop = 8 - min(7 - u, v)).
surface_min_reverse_u_v:
    lda #$07
    sec
    sbc zp_cursor_x
    jmp surface_min_uv_from_eight

; Surface handler: half-slope valley (drop = 4 - (min(7 - u, v) >> 1)).
surface_half_min_reverse_u_v:
    lda #$07
    sec
    sbc zp_cursor_x
    jmp surface_min_uv_half

; Surface handler: half-slope valley (drop = 4 - (min(u, v) >> 1)).
surface_half_min_uv:
    lda zp_cursor_x

; Computes half-slope drop = 4 - (min(A, v) >> 1) via surface_subtract_height_offset.
surface_min_uv_half:
    cmp zp_cursor_y
    bcc @halve_min
    lda zp_cursor_y
@halve_min:
    lsr a
    ldy #$04
    jmp surface_subtract_height_offset

; Surface handler: full-slope valley (drop = 8 - min(u, v)).
surface_min_uv:
    lda zp_cursor_x

; Computes full-slope drop = 8 - min(A, v) via surface_subtract_height_offset.
surface_min_uv_from_eight:
    ldy #$08
    cmp zp_cursor_y
    bcc surface_subtract_height_offset
    lda zp_cursor_y
    jmp surface_subtract_height_offset

; Surface handler: full reverse-V ramp (drop = 8 - (7 - v) = v + 1).
surface_reverse_v:
    lda #$07
    sec
    sbc zp_cursor_y
    ldy #$08
    jmp surface_subtract_height_offset

; Surface handler: half reverse-V ramp (drop = 4 - ((7 - v) >> 1)).
surface_half_reverse_v:
    lda #$07
    sec
    sbc zp_cursor_y
    lsr a
    ldy #$04
    jmp surface_subtract_height_offset

; Surface handler: full forward-V ramp (drop = 8 - v).
surface_forward_v:
    lda zp_cursor_y
    ldy #$08
    jmp surface_subtract_height_offset

; Surface handler: full reverse-U ramp (drop = 8 - (7 - u) = u + 1).
surface_reverse_u:
    lda #$07
    sec
    sbc zp_cursor_x
    ldy #$08
    jmp surface_subtract_height_offset

; Surface handler: half reverse-U ramp (drop = 4 - ((7 - u) >> 1)).
surface_half_reverse_u:
    lda #$07
    sec
    sbc zp_cursor_x
    lsr a
    ldy #$04
    jmp surface_subtract_height_offset

; Surface handler: full forward-U ramp (drop = 8 - u).
surface_forward_u:
    lda zp_cursor_x
    ldy #$08
    jmp surface_subtract_height_offset

; Surface handler: level flat surface (drop = 0, contact Z = H - 8).
surface_flat:
    lda #$00
    tay
    jmp surface_subtract_height_offset

; Surface handler: half forward-V ramp (drop = 4 - (v >> 1)).
surface_half_v:
    lda zp_cursor_y
    lsr a
    ldy #$04
    jmp surface_subtract_height_offset

; Surface handler: half forward-U ramp (drop = 4 - (u >> 1)).
surface_half_u:
    lda zp_cursor_x
    lsr a
    ldy #$04
    jmp surface_subtract_height_offset

; Returns from height-only probe (zp_probe_mode == 0) with surface Z in zp_arg0/+1.
surface_probe_done:
    rts

; Branch relay to surface_mark_no_contact when probed surface Z >= actor Z (airborne above floor).
surface_branch_out_of_bounds:
    jmp surface_mark_no_contact

; Surface handler: diagonal half-sum slope (drop = 8 - ((u + v) >> 1)).
surface_half_sum_uv:
    lda zp_cursor_x
    clc
    adc zp_cursor_y
    lsr a
    ldy #$08

; Computes height drop = Y - A and falls through to compute_surface_contact_z.
surface_subtract_height_offset:
    sta zp_arg0
    tya
    sec
    sbc zp_arg0

; Computes contact Z = H - A - 8, tests floor-gap window against ram_z[X], and commits or finalizes contact.
compute_surface_contact_z:
    sta zp_arg0
    lda zp_surface_height_lo
    sec
    sbc zp_arg0
    php
    sec
    sbc #$08
    sta zp_arg0
    lda zp_surface_height_hi
    sbc #$00
    plp
    sbc #$00
    sta zp_arg0 + 1
    ldx zp_actor_index
    lda zp_probe_mode
    beq surface_probe_done
    lda zp_arg0
    sec
    sbc ram_z_lo,x
    tay
    lda zp_arg0 + 1
    sbc ram_z_hi,x
    bpl surface_branch_out_of_bounds
    cpx #FIRST_SPAWN_SLOT
    bcs @test_floor_gap
    pha
    lda zp_pending_player_phase
    sta zp_player_phase,x
    pla
@test_floor_gap:
    cmp #$FF
    bne surface_finalize_contact
    cpy zp_floor_gap_min
    bcc surface_finalize_contact
    lda zp_name_key         ; phase role: latched raw surface code from surface_dispatch_cell_handler
    sta ram_contact_handler,x
    bmi surface_contact_done
    ldy zp_probe_slot
    bmi surface_commit_height
    jsr test_phase_interval
    bcs surface_commit_height

; Fallback floor for open phase-gated cells: returns no contact if ram_z[X] <= $8054, else clamps Z to $8054.
surface_clamp_water_floor:
    lda #$03
    sta ram_contact_handler,x
    lda #$54
    sec
    sbc ram_z_lo,x
    lda #$80
    sbc ram_z_hi,x
    bcs surface_mark_no_contact
    lda #$54
    sta ram_z_lo,x
    lda #$80
    bne surface_commit_height_hi

; Commits probed surface Z from zp_arg0/+1 to ram_z_lo/hi[X] via surface_commit_height_hi.
surface_commit_height:
    lda zp_arg0
    sta ram_z_lo,x
    lda zp_arg0 + 1

; Stores ram_z_hi[X]=A, clears ram_z_frac/zp_surface_result (contact), and latches checkpoint if grounded.
surface_commit_height_hi:
    sta ram_z_hi,x
    lda #$00
    sta ram_z_frac,x
    sta zp_surface_result
    cpx #FIRST_SPAWN_SLOT
    bcs @commit_done
    lda zp_player_grounded,x
    beq @commit_done
    lda zp_input_state
    bmi @commit_done
    sta zp_checkpoint,x
@commit_done:
    rts

; Returns without committing Z or clearing zp_wall_response_gate when cell bit 7 suppresses contact.
surface_contact_done:
    rts

; Records no surface contact (zp_surface_result = $FF) and returns.
surface_mark_no_contact:
    lda #$FF
    sta zp_surface_result
    rts

; Handles deep penetration below floor-gap tolerance: signals wall collision (zp_wall_response_gate=0) or clamps phase floor.
surface_finalize_contact:
    ldy zp_probe_slot
    bpl @test_moving_surface
    lda zp_name_key
    bmi surface_contact_done
    lda #$00
    sta zp_wall_response_gate
    rts
@test_moving_surface:
    jsr test_phase_interval
    bcc surface_clamp_water_floor
    lda #$00
    sta zp_wall_response_gate
    sta ram_probe_continue_fall
    beq surface_clamp_water_floor

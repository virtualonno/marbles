; Bank 1: Control transform, RAM kernels, visibility search, compositing, operand patcher.

; The pair and triple loops run from ram_pattern_kernel, not from ROM.
; $FFFF is an operand placeholder. The compositor rewrites opcodes, mask
; addresses, shift pages and both exit JMPs before entering page seven.
MASK_PATCH_ADDRESS = $FFFF
MASK_PATCH_RIGHT = $FF00
MASK_PATCH_LEFT = $EE00
OP_ORA_ABS_Y = $19
OP_LDA_ABS_Y = $B9
OP_LDY_ABS_X = $BC
OP_LDA_ABS_X = $BD

; Maps D-pad bits in zp_input_state to 4-bit isometric acceleration mask in zp_arg0 for 90/45-deg control.
; In: X, zp_input_state, zp_actor_index, zp_control_type
; Out: A, X, Y, C, Z, N, zp_arg0
; Clobbers: none
map_control_axes:
    ldy #$00
    cpx #FIRST_SPAWN_SLOT
    bcs @use_default_layout
    ldy zp_control_type,x
@use_default_layout:
    ldx #$00
    lda zp_input_state
    and #BTN_DOWN
    beq @check_up
    .assert AXIS_POS_Y = 1, error, "INX must set AXIS_POS_Y"
    inx
    tya
    bne @check_up
    ldx #(AXIS_POS_Y | AXIS_POS_X)
@check_up:
    lda zp_input_state
    and #BTN_UP
    beq @check_left
    txa
    ora #AXIS_NEG_Y
    tax
    tya
    bne @check_left
    txa
    ora #AXIS_NEG_X
    tax
@check_left:
    lda zp_input_state
    and #BTN_LEFT
    beq @check_right
    txa
    ora #AXIS_NEG_X
    tax
    tya
    bne @check_right
    txa
    ora #AXIS_POS_Y
    tax
@check_right:
    lda zp_input_state
    and #BTN_RIGHT
    beq @store_axes
    txa
    ora #AXIS_POS_X
    tax
    tya
    bne @store_axes
    txa
    ora #AXIS_NEG_Y
    tax
@store_axes:
    stx zp_arg0
    ldx zp_actor_index
    rts

; ROM template for 2-column RAM visibility kernel ($0700); also col-0 left-mask load patch point.
mask_pair_template:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_pair_template: col-0 left-shift lookup (or dummy load at phase 0).
mask_pair_0_shift_a:
    lda MASK_PATCH_RIGHT,y

; Patchable operand offset in mask_pair_template: col-0 right-adjacent mask-row load.
mask_pair_0_load_b:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_pair_template: col-0 right-shift OR lookup (or dummy load at phase 0).
mask_pair_0_shift_b:
    ora MASK_PATCH_LEFT,y
    pha

; Patchable opcode/operand offset in mask_pair_template: col-1 left-mask row load.
mask_pair_1_load_a:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_pair_template: col-1 left-shift lookup (or dummy load at phase 0).
mask_pair_1_shift_a:
    lda MASK_PATCH_RIGHT,y

; Patchable operand offset in mask_pair_template: col-1 right-adjacent mask-row load.
mask_pair_1_load_b:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_pair_template: col-1 right-shift OR lookup (or dummy load at phase 0).
mask_pair_1_shift_b:
    ora MASK_PATCH_LEFT,y
    pha
    dec zp_kernel_count
    beq mask_pair_exit
    inx
    cpx #$08
    bne mask_pair_template
    lda #$01

; Patchable JMP target offset in mask_pair_template: exits band/pass to resume_two_planes.
mask_pair_exit:
    jmp MASK_PATCH_ADDRESS

; ROM template for 3-column RAM visibility kernel ($0728); also col-0 left-mask load patch point.
mask_triple_template:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_triple_template: col-0 left-shift lookup (or dummy load at phase 0).
mask_triple_0_shift_a:
    lda MASK_PATCH_RIGHT,y

; Patchable operand offset in mask_triple_template: col-0 right-adjacent mask-row load.
mask_triple_0_load_b:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_triple_template: col-0 right-shift OR lookup (or dummy load at phase 0).
mask_triple_0_shift_b:
    ora MASK_PATCH_LEFT,y
    pha

; Patchable opcode/operand offset in mask_triple_template: col-1 left-mask row load.
mask_triple_1_load_a:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_triple_template: col-1 left-shift lookup (or dummy load at phase 0).
mask_triple_1_shift_a:
    lda MASK_PATCH_RIGHT,y

; Patchable operand offset in mask_triple_template: col-1 right-adjacent mask-row load.
mask_triple_1_load_b:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_triple_template: col-1 right-shift OR lookup (or dummy load at phase 0).
mask_triple_1_shift_b:
    ora MASK_PATCH_LEFT,y
    pha

; Patchable opcode/operand offset in mask_triple_template: col-2 left-mask row load.
mask_triple_2_load_a:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_triple_template: col-2 left-shift lookup (or dummy load at phase 0).
mask_triple_2_shift_a:
    lda MASK_PATCH_RIGHT,y

; Patchable operand offset in mask_triple_template: col-2 right-adjacent mask-row load.
mask_triple_2_load_b:
    ldy MASK_PATCH_ADDRESS,x

; Patchable opcode/page offset in mask_triple_template: col-2 right-shift OR lookup (or dummy load at phase 0).
mask_triple_2_shift_b:
    ora MASK_PATCH_LEFT,y
    pha
    dec zp_kernel_count
    beq mask_triple_exit
    inx
    cpx #$08
    bne mask_triple_template
    lda #$01

; Patchable JMP target offset in mask_triple_template: exits band/pass to resume_three_planes.
mask_triple_exit:
    jmp MASK_PATCH_ADDRESS
    .assert (mask_triple_template - mask_pair_template) = $28, error, "mask_triple_template must land at $0728"
    .assert (* - mask_pair_template) = $5D, error, "RAM visibility kernel copy size must remain $5D"
    .assert (ram_pattern_kernel + (* - mask_pair_template)) <= ram_aerial_tiles, error, "RAM kernel must not collide with ram_aerial_tiles"

kernel_phase_order:  .byte $00, $03, $02, $01

; Early-return exit for mask_marble_by_course when actor state does not need occlusion masking.
mask_marble_done:
    rts

; Computes marble occlusion cell/depth/column coordinates and clears ram_pattern_select before column scan.
mask_marble_by_course:
    ldx zp_actor_index
    lda ram_actor_state,x
    cmp #STATE_PLAYER
    beq @active_marble
    cmp #STATE_SHATTER_FALL
    beq @active_marble
    cmp #STATE_SHATTER_DEBRIS
    beq @active_marble
    cmp #STATE_CAPTURED
    bne mask_marble_done
@active_marble:
    ldy #$08
    lda ram_draw_id,x
    cmp #$03
    bcc @store_half_width
    cmp #$0A
    bcs @store_half_width
    ldy #$0C
@store_half_width:
    sty zp_local0 + 3
    lda #$00
    sta zp_local0 + 4
    ldy #$0B
@clear_pattern_select:
    sta ram_pattern_select,y
    dey
    bpl @clear_pattern_select
    lda #$04
    sta zp_name_key
    lda ram_x_lo,x
    sta zp_mask_cell_x
    lda ram_x_hi,x
    lsr a
    ror zp_mask_cell_x
    lsr a
    ror zp_mask_cell_x
    lsr a
    ror zp_mask_cell_x
    lda ram_y_lo,x
    sta zp_mask_cell_y
    lda ram_y_hi,x
    lsr a
    ror zp_mask_cell_y
    lsr a
    ror zp_mask_cell_y
    lsr a
    ror zp_mask_cell_y
    lda ram_depth_lo,x
    clc
    adc ram_z_lo,x
    php
    sec
    sbc #$3F
    sta zp_local0
    and #$07
    sta zp_cursor_y
    lda ram_depth_hi,x
    sbc #$00
    plp
    adc ram_z_hi,x
    sec
    sbc #$7F
    lsr a
    ror zp_local0
    lsr a
    ror zp_local0
    lsr a
    ror zp_local0
    lda ram_screen_x,x
    sec
    sbc zp_local0 + 3
    pha
    and #$F8
    lsr a
    lsr a
    lsr a
    sta zp_local0 + 5
    pla
    and #$06
    lsr a
    sta zp_cursor_x
    lda zp_player_grounded,x
    sta zp_input_state
    lda zp_surface_step,x
    sta zp_kernel_count
    lda ram_z_lo,x
    sta zp_aux_byte

; Loads visibility_columns pointer for (zp_course * 32 + column) and starts scanning at record offset 0.
mask_scan_column:
    lda zp_course
    asl a
    asl a
    asl a
    asl a
    asl a
    ora zp_local0 + 5
    tay
    lda visibility_columns_lo,y
    sta zp_src_lo
    lda visibility_columns_hi,y
    sta zp_src_hi
    ldy #$00
    beq mask_inspect_record

; Handles 3-byte direct-compare visibility records (bit 7 set; $FF ends column; requires airborne).
mask_direct_compare_record:
    cmp #$FF
    beq mask_finish_column
    and #$7F
    tax
    lda zp_input_state
    bne mask_skip_record
    dey
    lda (zp_src_lo),y
    sec
    sbc shape_spans,x
    cmp zp_local0
    bcs mask_finish_column
    sta zp_local0 + 2
    iny
    jmp mask_compare_xy_bound

; Branch relay to mask_next_column after reaching end of column or a deeper visibility span.
mask_finish_column:
    jmp mask_next_column

; Branch relay to skip_visibility_record when the current visibility record does not match.
mask_skip_record:
    jmp skip_visibility_record

; Tests a visibility record's depth span, ground/step gate, and Aerial/Ultimate phase rules.
mask_inspect_record:
    sty zp_mask_record
    lda zp_local0
    cmp (zp_src_lo),y
    bcs mask_skip_record
    iny
    lda (zp_src_lo),y
    bmi mask_direct_compare_record
    tax
    dey
    lda (zp_src_lo),y
    sec
    sbc shape_spans,x
    cmp zp_local0
    bcs mask_finish_column
    sta zp_local0 + 2
    iny
    iny
    lda (zp_src_lo),y
    cmp #$80
    bcs @check_phase_rule
    cmp #$40
    bcs @require_zero_step
    ldx zp_input_state
    bne mask_skip_record
    beq @check_phase_rule
@require_zero_step:
    lda zp_kernel_count
    bne mask_skip_record
@check_phase_rule:
    lda (zp_src_lo),y
    and #$1F
    beq @check_xy_flag
    cmp #$01
    beq @require_aerial_phase
    cmp #$06
    bcc @match_ultimate_phase
    sec
    sbc #$06
    cmp ram_ultimate_mask_phase
    beq mask_skip_record
    bne @check_ultimate_z
@match_ultimate_phase:
    sec
    sbc #$02
    cmp ram_ultimate_mask_phase
    bne mask_skip_record
@check_ultimate_z:
    lda zp_input_state
    beq @check_xy_flag
    lda zp_aux_byte
    cmp #$54
    beq @check_xy_flag
    bne mask_skip_record
@require_aerial_phase:
    lda zp_aerial_phase
    and #$40
    beq mask_skip_record
@check_xy_flag:
    lda (zp_src_lo),y
    and #$20
    beq mask_select_shape_rows

; Tests appended visibility X/Y cell bound (requires mask_cell_x or mask_cell_y < bound).
mask_compare_xy_bound:
    iny
    lda (zp_src_lo),y
    bmi @compare_y
    cmp zp_mask_cell_x
    beq @reject_bound
    bcs mask_select_shape_rows
@reject_bound:
    jmp skip_visibility_record
@compare_y:
    and #$7F
    cmp zp_mask_cell_y
    beq @reject_bound
    bcc @reject_bound

; Copies three vertical-band occlusion mask selectors from shape_rows[shape] into ram_pattern_select.
mask_select_shape_rows:
    ldy zp_mask_record
    iny
    lda (zp_src_lo),y
    and #$7F
    tax
    lda zp_local0
    sec
    sbc zp_local0 + 2
    tay
    lda shape_rows_lo,x
    sta zp_src_lo
    lda shape_rows_hi,x
    sta zp_src_hi
    ldx zp_local0 + 4
    lda (zp_src_lo),y
    sta ram_pattern_select,x
    iny
    lda (zp_src_lo),y
    sta ram_pattern_select + 4,x
    iny
    lda (zp_src_lo),y
    sta ram_pattern_select + 8,x

; Advances across the 4 visibility columns, then patches the 2-column (or jumps to 3-column) RAM kernel.
mask_next_column:
    inc zp_local0 + 4
    lda zp_local0 + 5
    clc
    adc #$01
    and #$1F
    sta zp_local0 + 5
    dec zp_name_key
    beq @begin_kernel_patch
    jmp mask_scan_column
@begin_kernel_patch:
    lda #$00
    sta zp_mask_cursor
    lda #$10
    sta zp_kernel_count
    tsx
    stx zp_saved_stack
    lda zp_local0 + 3
    cmp #$08
    beq @patch_pair
    jmp mask_setup_triple_kernel
@patch_pair:
    ldy zp_cursor_x
    lda kernel_phase_order,y
    bne @patch_shift_pages
    lda #OP_LDY_ABS_X
    sta ram_pattern_kernel + (mask_pair_0_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_pair_1_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_pair_0_shift_a - mask_pair_template)
    sta ram_pattern_kernel + (mask_pair_1_shift_a - mask_pair_template)
    lda #OP_LDA_ABS_X
    jmp @install_pair_load
@patch_shift_pages:
    clc
    adc #>(shift_right_two - 256)
    sta ram_pattern_kernel + (mask_pair_0_shift_b - mask_pair_template) + 2
    sta ram_pattern_kernel + (mask_pair_1_shift_b - mask_pair_template) + 2
    clc
    adc #$03
    sta ram_pattern_kernel + (mask_pair_0_shift_a - mask_pair_template) + 2
    sta ram_pattern_kernel + (mask_pair_1_shift_a - mask_pair_template) + 2
    lda #OP_ORA_ABS_Y
    sta ram_pattern_kernel + (mask_pair_0_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_pair_1_shift_b - mask_pair_template)
    lda #OP_LDA_ABS_Y
    sta ram_pattern_kernel + (mask_pair_0_shift_a - mask_pair_template)
    sta ram_pattern_kernel + (mask_pair_1_shift_a - mask_pair_template)
    lda #OP_LDY_ABS_X
@install_pair_load:
    sta ram_pattern_kernel
    sta ram_pattern_kernel + (mask_pair_1_load_a - mask_pair_template)
    lda #<resume_two_planes
    sta ram_pattern_kernel + (mask_pair_exit - mask_pair_template) + 1
    lda #>resume_two_planes
    sta ram_pattern_kernel + (mask_pair_exit - mask_pair_template) + 2
    lda #$1F
    sta zp_name_key

; Patches 2-column mask operand addresses for the current vertical band and executes ram_pattern_kernel.
mask_run_pair_pass:
    ldy zp_mask_cursor
    ldx #$01                    ; operand of the first LDY, at template + 1
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    iny
    ldx #<(mask_pair_0_load_b + 1 - mask_pair_template)
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx #<(mask_pair_1_load_a + 1 - mask_pair_template)
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx #<(mask_pair_1_load_b + 1 - mask_pair_template)
    iny
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx zp_name_key
    txs
    ldx zp_cursor_y
    jmp ram_pattern_kernel
; Continuation installed in the RAM kernel exit JMP.
resume_two_planes:
    beq @composite_two_columns
    tsx
    stx zp_name_key
    lda #$00
    sta zp_cursor_y
    lda zp_mask_cursor
    clc
    adc #$04
    sta zp_mask_cursor
    jmp mask_run_pair_pass
@composite_two_columns:
    ldx zp_saved_stack
    txs
    ldy #$00
    ldx #$1F
@mask_top_left:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    iny
    cpy #$08
    bne @mask_top_left
    ldy #$10
    ldx #$1E
@mask_top_right:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    iny
    cpy #$18
    bne @mask_top_right
    ldy #$20
    ldx #$0F
@mask_bottom_left:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    iny
    cpy #$28
    bne @mask_bottom_left
    ldy #$30
    ldx #$0E
@mask_bottom_right:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    iny
    cpy #$38
    bne @mask_bottom_right
    rts

; Patches 3-column RAM kernel opcodes, shift pages, and resume_three_planes exit JMP.
mask_setup_triple_kernel:
    ldy zp_cursor_x
    lda kernel_phase_order,y
    bne @patch_triple_shifts
    lda #OP_LDY_ABS_X
    sta ram_pattern_kernel + (mask_triple_0_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_1_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_2_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_0_shift_a - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_1_shift_a - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_2_shift_a - mask_pair_template)
    lda #OP_LDA_ABS_X
    jmp @install_triple_load
@patch_triple_shifts:
    clc
    adc #>(shift_right_two - 256)
    sta ram_pattern_kernel + (mask_triple_0_shift_b - mask_pair_template) + 2
    sta ram_pattern_kernel + (mask_triple_1_shift_b - mask_pair_template) + 2
    sta ram_pattern_kernel + (mask_triple_2_shift_b - mask_pair_template) + 2
    clc
    adc #$03
    sta ram_pattern_kernel + (mask_triple_0_shift_a - mask_pair_template) + 2
    sta ram_pattern_kernel + (mask_triple_1_shift_a - mask_pair_template) + 2
    sta ram_pattern_kernel + (mask_triple_2_shift_a - mask_pair_template) + 2
    lda #OP_ORA_ABS_Y
    sta ram_pattern_kernel + (mask_triple_0_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_1_shift_b - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_2_shift_b - mask_pair_template)
    lda #OP_LDA_ABS_Y
    sta ram_pattern_kernel + (mask_triple_0_shift_a - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_1_shift_a - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_2_shift_a - mask_pair_template)
    lda #OP_LDY_ABS_X
@install_triple_load:
    sta ram_pattern_kernel + (mask_triple_template - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_1_load_a - mask_pair_template)
    sta ram_pattern_kernel + (mask_triple_2_load_a - mask_pair_template)
    lda #<resume_three_planes
    sta ram_pattern_kernel + (mask_triple_exit - mask_pair_template) + 1
    lda #>resume_three_planes
    sta ram_pattern_kernel + (mask_triple_exit - mask_pair_template) + 2
    lda #$2F
    sta zp_name_key

; Patches 3-column mask operand addresses for the current vertical band and executes the triple RAM kernel.
mask_run_triple_pass:
    ldy zp_mask_cursor
    ldx #<(mask_triple_template + 1 - mask_pair_template)
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    iny
    ldx #<(mask_triple_0_load_b + 1 - mask_pair_template)
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx #<(mask_triple_1_load_a + 1 - mask_pair_template)
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx #<(mask_triple_1_load_b + 1 - mask_pair_template)
    iny
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx #<(mask_triple_2_load_a + 1 - mask_pair_template)
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx #<(mask_triple_2_load_b + 1 - mask_pair_template)
    iny
    lda ram_pattern_select,y
    jsr patch_pattern_operand
    ldx zp_name_key
    txs
    ldx zp_cursor_y
    jmp ram_pattern_kernel + (mask_triple_template - mask_pair_template)
; Continuation installed in the RAM kernel exit JMP.
resume_three_planes:
    beq @composite_three_columns
    tsx
    stx zp_name_key
    lda #$00
    sta zp_cursor_y
    lda zp_mask_cursor
    clc
    adc #$04
    sta zp_mask_cursor
    jmp mask_run_triple_pass
@composite_three_columns:
    ldx zp_saved_stack
    txs
    ldy #$00
    ldx #$2F
@mask_top_left:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    dex
    iny
    cpy #$08
    bne @mask_top_left
    ldy #$10
    ldx #$2E
@mask_top_mid:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    dex
    iny
    cpy #$18
    bne @mask_top_mid
    ldy #$20
    ldx #$2D
@mask_top_right:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    dex
    iny
    cpy #$28
    bne @mask_top_right
    ldy #$30
    ldx #$17
@mask_bottom_left:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    dex
    iny
    cpy #$38
    bne @mask_bottom_left
    ldy #$40
    ldx #$16
@mask_bottom_mid:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    dex
    iny
    cpy #$48
    bne @mask_bottom_mid
    ldy #$50
    ldx #$15
@mask_bottom_right:
    lda (zp_pattern_ptr_a),y
    and ram_page_one,x
    sta ram_marble_chr,y
    lda (zp_pattern_ptr_b),y
    and ram_page_one,x
    sta ram_marble_chr + 8,y
    dex
    dex
    dex
    iny
    cpy #$58
    bne @mask_bottom_right
    rts

; Patches pattern_masks + (A << 3) into ram_pattern_kernel[X..X+1], or triggers respawn and clears CHR if A < 0.
; In: A, X, N, zp_actor_index, zp_saved_stack
; Out: A, Z, N
; Clobbers: X, Y, C, V
patch_pattern_operand:
    bmi @abort_mask_and_respawn
    asl a
    asl a
    asl a
    sta ram_pattern_kernel,x
    lda #>pattern_masks
    adc #$00
    sta ram_pattern_kernel + 1,x
    rts
@abort_mask_and_respawn:
    ldx zp_actor_index
    lda #STATE_RESPAWN
    sta ram_actor_state,x
    sta zp_player_grounded,x
    ldx zp_saved_stack
    txs

; Zeroes 96 bytes of staged marble CHR (ram_marble_chr and ram_marble_aux_chr, $066F..$06CE).
clear_marble_patterns:
    lda #$00
    ldy #$5F
@zero_chr_quad:
    sta ram_marble_chr,y
    dey
    sta ram_marble_chr,y
    dey
    sta ram_marble_chr,y
    dey
    sta ram_marble_chr,y
    dey
    bpl @zero_chr_quad
    rts

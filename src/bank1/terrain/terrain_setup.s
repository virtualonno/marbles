; Bank 1: Kernel copy, course roots, start coordinates and phase intervals.

; Copies Bank 1 visibility RAM kernel into $0700, sets course pointers, and places P1/P2 at start cells.
; Precondition: zp_course selects 0..5. Effect: populates $0700 kernel, zp_course_surface_ptr, zp_checkpoint_remap, and P1/P2 start Z.
; In: zp_arg0+1, zp_course, zp_player_grounded, zp_racing, zp_marble_phase
; Out: A, Z, N
; Clobbers: X, Y, C, V, zp_arg0, zp_arg0+1, zp_name_key, zp_input_state, zp_src_lo, zp_src_hi
; Clobbers: zp_dispatch_lo, zp_dispatch_hi, zp_cursor_x, zp_cursor_y, zp_actor_index
; Clobbers: zp_course_surface_ptr, zp_course_surface_ptr+1, zp_surface_result, zp_surface_distance
; Clobbers: zp_surface_height_lo, zp_surface_height_hi, zp_wall_response_gate, zp_probe_slot
; Clobbers: zp_probe_mode, zp_checkpoint_remap, zp_checkpoint_remap+1, zp_pending_player_phase, zp_marble_position
init_surface_lookup:
    ldx #$00
@copy_visibility_kernel:
    lda mask_pair_template,x
    sta ram_pattern_kernel,x
    inx
    cpx #<(kernel_phase_order - mask_pair_template)
    bne @copy_visibility_kernel
    lda zp_course
    asl a
    tay
    lda terrain_directories,y
    sta zp_course_surface_ptr
    lda terrain_directories + 1,y
    sta zp_course_surface_ptr + 1
    lda checkpoint_directories,y
    sta zp_checkpoint_remap
    lda checkpoint_directories + 1,y
    sta zp_checkpoint_remap + 1
    ldx #$00
    tya
    pha
    jsr set_player_start_cell
    pla
    tay
    iny
    ldx #$01

; Places player X at start_cell_x/y[Y], initializes zp_checkpoint[X]=X, and probes initial surface Z.
; Precondition: X = player slot (0..1), Y = 2*course + X, zp_course_surface_ptr initialized.
; In: X, Y, zp_arg0+1, zp_course, zp_player_grounded, zp_racing
; In: zp_course_surface_ptr, zp_course_surface_ptr+1, zp_marble_phase
; Out: A, Z, N
; Clobbers: X, Y, C, V, zp_arg0, zp_arg0+1, zp_name_key, zp_input_state, zp_src_lo, zp_src_hi
; Clobbers: zp_dispatch_lo, zp_dispatch_hi, zp_cursor_x, zp_cursor_y, zp_actor_index
; Clobbers: zp_surface_result, zp_surface_distance, zp_surface_height_lo, zp_surface_height_hi
; Clobbers: zp_wall_response_gate, zp_probe_slot, zp_probe_mode, zp_pending_player_phase, zp_marble_position
set_player_start_cell:
    lda start_cell_x,y
    jsr set_x_cell_center
    lda start_cell_y,y
    jsr set_y_cell_center
    txa
    sta zp_checkpoint,x
    stx zp_actor_index
    jmp probe_checkpoint_height

start_cell_x:  .byte $0B, $0C, $09, $09, $04, $11, $12, $05, $70, $72, $0A, $10

start_cell_y:  .byte $0B, $0A, $10, $0C, $11, $04, $07, $12, $72, $70, $06, $06

; Tests whether zp_surface_phase falls within wrap-aware interval [phase_start[Y], phase_end[Y]).
; In: Y, zp_surface_phase
; Out: A, C, Z, N
; Clobbers: none
test_phase_interval:
    lda phase_end,y
    cmp phase_start,y
    bcs @linear_interval
    lda zp_surface_phase
    cmp phase_start,y
    bcs @inside_interval
    cmp phase_end,y
    bcc @inside_interval
    rts
@linear_interval:
    lda zp_surface_phase
    cmp phase_start,y
    bcc @outside_interval
    cmp phase_end,y
    bcs @outside_interval
@inside_interval:
    clc
    rts
@outside_interval:
    sec
    rts

phase_start:  .byte $00, $06, $0C, $11, $01, $07, $0D, $12, $02, $08, $0E, $14, $03, $09, $0F, $15
    .byte $04, $0A, $10, $16, $05

phase_end:  .byte $06, $0C, $11, $00, $07, $0D, $12, $01, $08, $0E, $13, $03, $09, $0F, $14, $04
    .byte $0A, $10, $16, $05, $0B

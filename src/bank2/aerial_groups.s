; Bank 2: Group scan, cell programs, bounds, composition and tile placement tables.

group_cell_bases:  .byte $00, $0C, $18

; Updates aerial group bounds, steps cell phases and bytecode on odd frames, and composes ram_aerial_tiles.
; In: zp_frame_counter, zp_group_cursor, zp_group_delay, zp_group_repeat, zp_group_loop_cursor
; Out: A, X, C, Z, N
; Clobbers: Y, V, zp_arg0+1, zp_local0+2, zp_local0+4, zp_name_key, zp_kernel_count, zp_input_state, zp_aux_byte, zp_src_lo, zp_src_hi
update_aerial_groups:
    ldx #OBJECT_SLOT_COUNT - 1
@scan_group_actors:
    lda ram_actor_state,x
    cmp #STATE_GROUP_DRAW
    beq @check_group_bounds
@next_group_actor:
    dex
    bpl @scan_group_actors
    jmp @advance_aerial_tick
@check_group_bounds:
    stx zp_name_key
    ldy ram_actor_aux,x
    ldx #$01
@check_player_bounds:
    lda ram_actor_state,x
    cmp #STATE_PLAYER
    bne @next_player
    lda ram_x_lo,x
    sec
    sbc group_min_x_lo,y
    lda ram_x_hi,x
    sbc group_min_x_hi,y
    bmi @next_player
    lda ram_x_lo,x
    sec
    sbc group_max_x_lo,y
    lda ram_x_hi,x
    sbc group_max_x_hi,y
    bpl @next_player
    lda ram_y_lo,x
    sec
    sbc group_min_y_lo,y
    lda ram_y_hi,x
    sbc group_min_y_hi,y
    bmi @next_player
    lda ram_y_lo,x
    sec
    sbc group_max_y_lo,y
    lda ram_y_hi,x
    sbc group_max_y_hi,y
    bpl @next_player
    lda ram_z_lo,x
    cmp group_max_z,y
    bcs @next_player
    lda #$00
    jmp @store_blocked_flag
@next_player:
    dex
    bpl @check_player_bounds
    lda #$01
@store_blocked_flag:
    sta ram_group_blocked,y
    ldx zp_name_key
    jmp @next_group_actor
@even_frame_done:
    rts
@advance_aerial_tick:
    lda zp_frame_counter
    lsr a
    bcc @even_frame_done
    ldx #AERIAL_CELL_COUNT - 1
@step_cell_phases:
    lda ram_aerial_cell_phase,x
    beq @next_cell_phase
    inc ram_aerial_cell_phase,x
    lda ram_aerial_cell_phase,x
    and #$0F
    sta ram_aerial_cell_phase,x
@next_cell_phase:
    dex
    bpl @step_cell_phases
    lda zp_frame_counter
    and #$02
    beq @scan_groups_ascending
    ldx #$02
    lda ram_group_blocked,x
    beq @run_group_program
    lda #$00
    sta zp_group_delay,x
    dex
    bpl @check_group_unblocked
    bmi @compose_tile_grid_entry
@scan_groups_ascending:
    ldx #$00
@check_group_unblocked:
    lda ram_group_blocked,x
    beq @run_group_program
    lda #$00
    sta zp_group_delay,x
    inx
    cpx #$03
    bne @check_group_unblocked
@compose_tile_grid_entry:
    jmp @compose_tile_grid
@run_group_program:
    stx zp_name_key
    lda zp_group_delay,x
    bne @dec_group_delay
    lda group_programs_lo,x
    sta zp_src_lo
    lda group_programs_hi,x
    sta zp_src_hi
    ldy zp_group_cursor,x
@fetch_program_opcode:
    lda (zp_src_lo),y
    bmi @set_program_delay
    cmp #AERIAL_CELL_COUNT
    bcc @trigger_aerial_cell
    cmp #AERIAL_OP_ANCHOR
    beq @set_group_anchor
    cmp #AERIAL_OP_RESTART
    beq @restart_program
    cmp #AERIAL_OP_END_REPEAT
    beq @loop_program_repeat
    and #$3F
    sta zp_group_repeat,x
    iny
    sty zp_group_loop_cursor,x
    jmp @fetch_program_opcode
@set_group_anchor:
    iny
    lda (zp_src_lo),y
    sta ram_group_x_lo,x
    iny
    lda (zp_src_lo),y
    sta ram_group_x_hi,x
    iny
    lda (zp_src_lo),y
    sta ram_group_y_lo,x
    iny
    lda (zp_src_lo),y
    sta ram_group_y_hi,x
    iny
    jmp @fetch_program_opcode
@restart_program:
    ldy #$00
    beq @fetch_program_opcode
@loop_program_repeat:
    dec zp_group_repeat,x
    beq @advance_program_cursor
    ldy zp_group_loop_cursor,x
    jmp @fetch_program_opcode
@trigger_aerial_cell:
    tax
    lda #$01
    sta ram_aerial_cell_phase,x
    ldx zp_name_key
@advance_program_cursor:
    iny
    jmp @fetch_program_opcode
@set_program_delay:
    and #$7F
    sta zp_group_delay,x
    iny
    sty zp_group_cursor,x
@dec_group_delay:
    dec zp_group_delay,x
@compose_tile_grid:
    ldx #$0B
    lda #$60
@clear_aerial_grid:
    sta ram_aerial_tiles,x
    sta ram_aerial_tiles + 12,x
    sta ram_aerial_tiles + 24,x
    sta ram_aerial_tiles + 36,x
    sta ram_aerial_tiles + 48,x
    sta ram_aerial_tiles + 60,x
    sta ram_aerial_tiles + 72,x
    sta ram_aerial_tiles + 84,x
    sta ram_aerial_tiles + 96,x
    dex
    bpl @clear_aerial_grid
    ldx #$02
@compose_group_loop:
    stx zp_local0 + 4
    lda #$00
    sta zp_local0 + 2
    lda group_cell_bases,x
    sta zp_input_state
    ldy group_draw_bases,x
    sty zp_aux_byte
    lda #$0C
    sta zp_kernel_count
@compose_cell_loop:
    ldy zp_input_state
    lda ram_aerial_cell_phase,y
    beq @next_compose_cell
    inc zp_local0 + 2
    tax
    stx zp_arg0 + 1
    lda group_positions,y
    clc
    adc zp_aux_byte
    tay
    lda group_tile_c,x
    sta ram_aerial_tiles,y
    lda group_tile_b,x
    bmi @next_compose_cell
    ora ram_aerial_tiles - 6,y
    tax
    lda group_compositions,x
    sta ram_aerial_tiles - 6,y
    ldx zp_arg0 + 1
    lda group_tile_a,x
    bmi @next_compose_cell
    ora ram_aerial_tiles - 12,y
    tax
    lda group_compositions,x
    sta ram_aerial_tiles - 12,y
@next_compose_cell:
    inc zp_input_state
    dec zp_kernel_count
    bne @compose_cell_loop
    ldx zp_local0 + 4
    lda zp_local0 + 2
    beq @store_group_draw_id
    lda #DRAW_AERIAL_GRID
@store_group_draw_id:
    sta ram_group_draw_id,x
    dex
    bmi @remap_aerial_grid
    jmp @compose_group_loop
@remap_aerial_grid:
    ldx #$0B
@remap_seed_col:
    ldy ram_aerial_tiles,x
    lda group_tile_remap,y
    sta ram_aerial_tiles,x
    ldy ram_aerial_tiles + 12,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 12,x
    ldy ram_aerial_tiles + 24,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 24,x
    ldy ram_aerial_tiles + 36,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 36,x
    ldy ram_aerial_tiles + 48,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 48,x
    ldy ram_aerial_tiles + 60,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 60,x
    ldy ram_aerial_tiles + 72,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 72,x
    ldy ram_aerial_tiles + 84,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 84,x
    ldy ram_aerial_tiles + 96,x
    lda group_tile_remap,y
    sta ram_aerial_tiles + 96,x
    dex
    bpl @remap_seed_col
    rts

; Emits OAM sprites for an aerial group's 36-tile grid in ram_aerial_tiles, then jumps to next actor.
draw_aerial_group_tiles:
    ldy zp_actor_index
    lda ram_screen_y,y
    sta zp_cursor_y
    ldx ram_actor_aux,y
    ldy group_draw_bases,x
    lda #AERIAL_CELL_COUNT
    sta zp_arg0
    ldx zp_oam_cursor
    beq @commit_oam_cursor
@emit_tile_sprite:
    lda ram_aerial_tiles,y
    bmi @next_tile_sprite
    sta ram_oam + 1,x
    lda zp_cursor_y
    sec
    sbc group_sprite_y,y
    sta ram_oam,x
    lda group_sprite_x,y
    sta ram_oam + 3,x
    lda #OAM_PAL_1
    sta ram_oam + 2,x
    inx
    inx
    inx
    inx
    beq @commit_oam_cursor
@next_tile_sprite:
    iny
    dec zp_arg0
    bne @emit_tile_sprite
@commit_oam_cursor:
    stx zp_oam_cursor
    jmp emit_next_visible_actor

group_draw_bases:  .byte 0, AERIAL_CELL_COUNT, 2 * AERIAL_CELL_COUNT

group_min_x_lo:  .byte $50, $98, $F0

group_min_x_hi:  .byte $01, $01, $01

group_max_x_lo:  .byte $98, $D8, $30

group_max_x_hi:  .byte $01, $01, $02

group_min_y_lo:  .byte $D0, $E8, $18

group_min_y_hi:  .byte $01, $01, $02

group_max_y_lo:  .byte $08, $08, $40

group_max_y_hi:  .byte $02, $02, $02

group_max_z:  .byte $5D, $75, $75

group_compositions:
    .byte $00, $38, $FF, $18, $FF, $28, $30, $FF
    .byte $FF, $08, $FF, $18, $FF, $28, $30, $FF
    .byte $FF, $40, $10, $50, $FF, $28, $30, $FF
    .byte $18, $38, $FF, $18, $FF, $28, $30, $FF
    .byte $FF, $48, $FF, $50, $20, $28, $30, $FF
    .byte $FF, $40, $FF, $50, $FF, $28, $30, $FF
    .byte $FF, $48, $FF, $50, $FF, $28, $30, $FF
    .byte $FF, $38, $FF, $18, $FF, $28, $30, $FF
    .byte $FF, $40, $FF, $50, $FF, $28, $30, $FF
    .byte $FF, $48, $FF, $50, $FF, $28, $30, $FF
    .byte $FF, $58, $FF, $50, $FF, $28, $30, $FF
    .byte $FF, $58, $FF, $50, $FF, $28, $30, $FF
    .byte $00, $08, $10, $18, $20, $28, $30, $38

; Three 6x6 isometric grids (g=0..2, r=0..5, c=0..5): X=max(0,48g+8c-4), Y=(30-8r+4(c&1))&$FF.
group_sprite_x:
    .repeat 3, g
        .repeat 6
            .repeat 6, c
                .if g = 0 && c = 0
                    .byte $00
                .else
                    .byte 48 * g + 8 * c - 4
                .endif
            .endrepeat
        .endrepeat
    .endrepeat

group_sprite_y:
    .repeat 3
        .repeat 6, r
            .repeat 6, c
                .byte (30 - 8 * r + 4 * (c & 1)) & $FF
            .endrepeat
        .endrepeat
    .endrepeat

; Intentional 1-byte tail overlaps: group_positions[35]=group_tile_a[0] ($12),
; group_tile_a[15]=group_tile_b[0] ($FF), and group_tile_b[15]=group_tile_c[0] ($FF).
group_positions:  .byte $0F, $15, $1B, $0E, $14, $1A, $13, $19, $1F, $12, $18, $00, $1D, $16, $1C, $15
    .byte $1B, $21, $0E, $14, $1A, $13, $19, $12, $1D, $16, $1C, $15, $1B, $21, $0E, $14
    .byte $1A, $13, $19

group_tile_a:  .byte $12, $FF, $FF, $FF, $01, $03, $03, $03, $03, $03, $03, $03, $01, $FF, $FF

group_tile_b:  .byte $FF, $FF, $01, $03, $05, $06, $06, $06, $06, $06, $06, $06, $05, $03, $01

group_tile_c:  .byte $FF, $00, $10, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $10, $00
    .assert group_tile_a = group_positions + 35, error, "group_positions[35] overlaps group_tile_a[0]"
    .assert group_tile_b = group_tile_a + 15, error, "group_tile_a[15] overlaps group_tile_b[0]"
    .assert group_tile_c = group_tile_b + 15, error, "group_tile_b[15] overlaps group_tile_c[0]"

; Aerial platform program bytecode macros:
;   aerial_repeat count     -> $40 | count (saves loop start and repeat counter)
;   aerial_anchor x, y      -> $50, .word x, .word y (sets group world anchor)
;   aerial_delay  ticks     -> $80 | ticks (ticks 1..$7F; decremented immediately)
;   aerial_end_repeat       -> $7E
;   aerial_restart          -> $7F
.macro aerial_repeat count
    .assert (count) >= 1 && (count) <= $3F, error, "aerial_repeat count out of range"
    .byte AERIAL_OP_REPEAT | (count)
.endmacro

.macro aerial_anchor x_pos, y_pos
    .byte AERIAL_OP_ANCHOR
    .word x_pos, y_pos
.endmacro

.macro aerial_delay ticks
    .assert (ticks) >= 1 && (ticks) <= $7F, error, "aerial_delay ticks out of range"
    .byte AERIAL_OP_DELAY | (ticks)
.endmacro

.macro aerial_end_repeat
    .byte AERIAL_OP_END_REPEAT
.endmacro

.macro aerial_restart
    .byte AERIAL_OP_RESTART
.endmacro

group_programs_lo:  .byte <aerial_group_west_program, <aerial_group_center_program, <aerial_group_east_program

group_programs_hi:  .byte >aerial_group_west_program, >aerial_group_center_program, >aerial_group_east_program

aerial_group_west_program:
    aerial_repeat 2
        aerial_anchor $0178, $01E8
        .byte $00, $03
        aerial_delay $0C
        aerial_anchor $0180, $01F8
        .byte $04, $07
        aerial_delay $0C
        aerial_anchor $0188, $01F8
        .byte $02, $05
        aerial_delay $18
    aerial_end_repeat
    aerial_delay $10
    aerial_repeat 2
        aerial_anchor $0178, $01F0
        .byte $00, $03, $06
        aerial_delay $10
        aerial_anchor $0180, $01F8
        .byte $01, $04, $07
        aerial_delay $10
        aerial_anchor $0188, $0200
        .byte $02, $05, $08
        aerial_delay $20
        .byte $05, $08
        aerial_delay $10
        aerial_anchor $0180, $01F0
        .byte $04, $01
        aerial_delay $10
        aerial_anchor $0178, $01F0
        .byte $06, $03
        aerial_delay $10
        aerial_anchor $0180, $01F8
        .byte $01, $04, $07
        aerial_delay $10
        aerial_anchor $0188, $0200
        .byte $00, $01, $02, $03, $04, $05, $06, $07, $08
        aerial_delay $18
    aerial_end_repeat
    aerial_restart

aerial_group_center_program:
    aerial_anchor $01C8, $0200
    .byte $0C, $0E, $11
    aerial_delay $10
    aerial_anchor $01C0, $0200
    .byte $0D, $10, $14
    aerial_delay $10
    aerial_anchor $01B0, $0200
    .byte $12, $15, $17
    aerial_delay $10
    aerial_anchor $01B8, $0200
    .byte $0F, $13, $16
    aerial_delay $10
    aerial_anchor $01C0, $01F8
    .byte $13, $10
    aerial_delay $10
    aerial_restart

aerial_group_east_program:
    aerial_repeat 2
        aerial_anchor $0218, $0238
        .byte $1E, $21, $23
        aerial_delay $18
        aerial_anchor $0220, $0238
        .byte $1B, $1F, $22
        aerial_delay $14
        aerial_anchor $0228, $0238
        .byte $19, $1C, $20
        aerial_delay $10
        aerial_anchor $0230, $0238
        .byte $18, $1A, $1D
        aerial_delay $18
    aerial_end_repeat
    aerial_repeat 2
        aerial_anchor $0228, $0238
        .byte $1B, $1F, $22, $19, $1C, $20
        aerial_delay $20
    aerial_end_repeat
    aerial_anchor $0230, $0238
    .byte $18, $19, $1A, $1B, $1C, $1D, $1E, $1F, $20, $21, $22, $23
    aerial_delay $28
    aerial_restart

group_tile_remap:
    .repeat 96, i
        .byte $20 + (i / 8)
    .endrepeat
    .byte $FF

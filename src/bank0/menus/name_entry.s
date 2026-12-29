; Bank 0: Name screen, cursor, selection grid and cell impulses.

; Enters audio-only mode, clears nametables, uploads name-screen palette ($B0), and returns X = $19.
; In: none
; Out: A, X, Y, Z, N, zp_bank_shadow, zp_ppuctrl_shadow, zp_nmi_mode, zp_scroll_x, zp_scroll_y
; Clobbers: C
prepare_name_screen:
    jsr enter_audio_only
    jsr clear_nametables
    ldy #PAL_OFFSET_NAME_ENTRY
    ldx #PAL_STRIDE_COURSE
    lda #$00
    jsr upload_palette
    ldx #SCREEN_PLAYER_PREFIX
    rts

; Uploads screen resource SCREEN_NAME_ATTRS_P1 + zp_actor_index to draw the active player's name-entry prompt.
upload_player_name_prompt:
    lda #SCREEN_NAME_ATTRS_P1
    clc
    adc zp_actor_index
    tax
    jmp call_screen_resource

; Loads name-entry screen/CHR/prompt, resets cursor for zp_actor_index, and enters NMI_MODE_NAME_ENTRY.
setup_name_entry:
    jsr prepare_name_screen
    lda #$07
    jsr upload_screen_sequence
.ifdef VERSION_EU
    jsr upload_menu_font_chr
.else
    ldx #CHR_DESC_MENU_FONT_P0
    jsr call_chr_mode_zero
.endif
    ldx #CHR_DESC_NAME_RUB_END
    jsr call_chr_mode_zero
    jsr upload_player_name_prompt
    ldx zp_actor_index
    lda player_name_start,x
    sta zp_input_state
    lda #$00
    sta zp_cursor_x
    sta zp_cursor_y
    sta ram_x_subtract
    sta ram_y_subtract
    jsr build_name_cursor_patterns
    lda #NMI_MODE_NAME_ENTRY
    jmp enable_rendering_and_wait

; Uploads A consecutive screen resources from X, injecting player digit tile $1C+zp_actor_index at X=$1A.
upload_screen_sequence:
    pha
    jsr call_screen_resource
    cpx #SCREEN_ENTER_NAME
    bne @next_screen_resource
    lda zp_actor_index
    clc
    adc #UI_TILE_DIGIT_ZERO + 1
    sta PPUDATA
@next_screen_resource:
    pla
    sec
    sbc #$01
    bne upload_screen_sequence
    rts

; Uploads cursor CHR and 6 name tiles, blinks active slot, polls grid D-pad/A input, and steps cursor.
name_entry_frame:
    lda #$1F
    sta PPUADDR
    lda #$80
    sta PPUADDR
    ldy #$00
@upload_cursor_chr:
    lda ram_marble_chr,y
    sta PPUDATA
    iny
    cpy #$40
    bne @upload_cursor_chr
    lda #$22
    sta PPUADDR
    lda #$ED
    sta PPUADDR
    ldy zp_actor_index
    ldx player_name_start,y
    ldy #PLAYER_NAME_LEN
@upload_name_tiles:
    lda ram_player_names,x
    sta PPUDATA
    inx
    dey
    bne @upload_name_tiles
    jsr restore_scroll_and_mask
    jsr poll_joypads
.ifdef VERSION_EU
    jsr call_audio_tick
.endif
    lda zp_input_state
    ldy zp_actor_index
    cmp player_name_end,y
    beq @scan_letter_grid
    tax
    lda ram_player_names,x
    beq @blink_cursor_slot
    cmp #UI_TILE_UNDERSCORE
    bne @scan_letter_grid
@blink_cursor_slot:
    lda zp_frame_counter
    and #$10
    beq @write_cursor_glyph
    lda #UI_TILE_UNDERSCORE
@write_cursor_glyph:
    sta ram_player_names,x
@scan_letter_grid:
    ldx #NAME_KEY_END
@check_grid_cell:
    lda zp_cursor_x
    cmp name_grid_x,x
    bne @next_grid_cell
    lda zp_cursor_y
    cmp name_grid_y,x
    beq @grid_cell_matched
@next_grid_cell:
    dex
    bpl @check_grid_cell
    bpl @grid_cell_matched
    jmp move_name_entry_cursor
@grid_cell_matched:
    stx zp_name_key
    lda zp_actor_index
    asl a
    tay
    ldx #$00
    lda a:zp_p1_held,y
    and #BTN_LEFT
    beq @check_right_input
    lda zp_cursor_x
    bne @step_cursor_left
    lda #NAME_GRID_MAX_X
    sta zp_cursor_x
    bne @check_right_input
@step_cursor_left:
    ldx #$FE
@check_right_input:
    lda a:zp_p1_held,y
    and #BTN_RIGHT
    beq @commit_cursor_dx
    lda zp_cursor_x
    cmp #NAME_GRID_MAX_X
    bne @step_cursor_right
    lda #$00
    sta zp_cursor_x
    beq @commit_cursor_dx
@step_cursor_right:
    ldx #$02
@commit_cursor_dx:
    stx ram_x_subtract
    ldx #$00
    lda a:zp_p1_held,y
    and #BTN_UP
    beq @check_down_input
    lda zp_cursor_y
    bne @step_cursor_up
    lda #NAME_GRID_MAX_Y
    sta zp_cursor_y
    bne @check_down_input
@step_cursor_up:
    ldx #$FE
@check_down_input:
    lda a:zp_p1_held,y
    and #BTN_DOWN
    beq @commit_cursor_dy
    lda zp_cursor_y
    cmp #NAME_GRID_MAX_Y
    bne @step_cursor_down
    lda #$00
    sta zp_cursor_y
    beq @commit_cursor_dy
@step_cursor_down:
    ldx #$02
@commit_cursor_dy:
    stx ram_y_subtract
    ldx zp_actor_index
    lda a:zp_p1_pressed,y
    bpl move_name_entry_cursor
    lda zp_name_key
    cmp #NAME_KEY_RUB
    bcc append_name_entry_char
    beq delete_name_entry_char
    jmp setup_name_screen_resources

; Advances to P2 name entry if 2P active, or strips $24 placeholders from ram_player_names and starts race.
advance_name_entry_player:
    inc zp_actor_index
    lda zp_actor_index
    cmp #PLAYER_COUNT
    beq @strip_cursor_glyphs
    lda zp_two_player
    beq @strip_cursor_glyphs
    jmp setup_name_entry
@strip_cursor_glyphs:
    ldx #(PLAYER_COUNT * PLAYER_NAME_LEN) - 1
@scan_name_char:
    lda ram_player_names,x
    cmp #UI_TILE_UNDERSCORE
    bne @next_name_char
    lda #$00
    sta ram_player_names,x
@next_name_char:
    dex
    bpl @scan_name_char
    jmp start_race

; Erases previous character in ram_player_names with UI_TILE_UNDERSCORE if cursor > start, then updates cursor OAM.
delete_name_entry_char:
    lda zp_input_state
    cmp player_name_start,x
    beq move_name_entry_cursor
    tay
    cmp player_name_end,x
    beq @erase_prev_char
    lda #UI_TILE_UNDERSCORE
    sta ram_player_names,y
@erase_prev_char:
    dey
    sty zp_input_state
    lda #UI_TILE_UNDERSCORE
    sta ram_player_names,y
    jmp move_name_entry_cursor

; Stores letter tile A+1 at ram_player_names[zp_input_state] if room remains and updates cursor.
append_name_entry_char:
    clc
    adc #$01
    sta zp_arg0
    lda zp_input_state
    cmp player_name_end,x
    beq move_name_entry_cursor
    tay
    lda zp_arg0
    sta ram_player_names,y
    inc zp_input_state

; Advances cursor X/Y, writes its 4 OAM sprites (tiles $F8..$FB), rebuilds cursor CHR, and waits for NMI.
move_name_entry_cursor:
    lda zp_cursor_x
    clc
    adc ram_x_subtract
    sta zp_cursor_x
    lda zp_cursor_y
    clc
    adc ram_y_subtract
    sta zp_cursor_y
    ldx #$03
@write_cursor_oam:
    txa
    asl a
    asl a
    tay
    lda zp_cursor_y
    clc
    adc cursor_y_offsets,x
    sta ram_oam,y
    lda zp_cursor_x
    clc
    adc cursor_x_offsets,x
    sta ram_oam + 3,y
    txa
    ora #$F8
    sta ram_oam + 1,y
    lda zp_actor_index
    ora #OAM_PRIORITY_BEHIND
    sta ram_oam + 2,y
    dex
    bpl @write_cursor_oam
    jsr build_name_cursor_patterns
    jmp wait_for_nmi

; Calls Bank 1 export_build_name_marble for cursor (X,Y) under NMI_MODE_AUDIO_ONLY and restores mode.
build_name_cursor_patterns:
    lda zp_nmi_mode
    pha
    lda #NMI_MODE_AUDIO_ONLY
    sta zp_nmi_mode
    lda zp_cursor_x
    sta ram_x_lo
    lda zp_cursor_y
    sta ram_y_lo
    lda #<export_build_name_marble
    ldy #BANK_COLLISION
    jsr bank_call
    pla
    sta zp_nmi_mode
    rts

; 7x4 name-entry keyboard cell coordinates (24 px pitch per column/row).
name_grid_x:
.repeat 28, i
    .byte (i .mod 7) * 24
.endrepeat

name_grid_y:
.repeat 28, i
    .byte (i / 7) * 24
.endrepeat

cursor_y_offsets:  .byte $54, $54, $5C, $5C

cursor_x_offsets:  .byte $2C, $34, $2C, $34

player_name_start:  .byte $00, $06

player_name_end:  .byte $06, $0C

impulse_speeds:  .byte $30, $28, $20, $18, $1C, $24, $2C, $34

impulse_directions:  .byte $01, $01, $01, $01, $00, $00, $00, $00

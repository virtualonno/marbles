; Bank 3: Ranking, score, overlay and timer conversion, digit lookup and tile art.

; Formats 3-byte base-100 high score at ram_high_scores[X..X+2] directly to PPUDATA.
; In: X, zp_input_state
; Out: A, X, Y, C, Z, N, zp_local0, zp_local0+1
; Clobbers: V
convert_high_score:
    lda #$00
    sta zp_local0
    sta zp_local0 + 1
    jsr write_high_score_digit_pair
    jsr write_high_score_digit_pair

; Unpacks base-100 byte ram_high_scores[X] via packed_decimal, emits high digit, and falls through for low.
; In: X, zp_local0, zp_local0+1, zp_input_state
; Out: A, X, Y, C, Z, N, zp_local0+1
; Clobbers: V, zp_local0
write_high_score_digit_pair:
    ldy ram_high_scores,x
    lda packed_decimal,y
    pha
    lsr a
    lsr a
    lsr a
    lsr a
    jsr write_high_score_digit
    pla
    inx

; Writes one high-score BCD digit to PPUDATA with leading-zero skip (dummy read) and thousands comma.
; In: A, zp_local0, zp_local0+1, zp_input_state
; Out: A, Y, C, Z, N, zp_local0+1
; Clobbers: V, zp_local0
write_high_score_digit:
    ldy zp_local0 + 1
    cpy #$03
    bne @format_nibble
    ldy zp_local0
    beq @format_nibble
    pha
    lda #UI_TILE_COMMA
    clc
    adc zp_input_state
    sta PPUDATA
    pla
@format_nibble:
    and #$0F
    beq @zero_digit
    inc zp_local0
    clc
    adc #UI_TILE_DIGIT_ZERO
    clc
    adc zp_input_state
    sta PPUDATA
    inc zp_local0 + 1
    rts
@zero_digit:
    lda zp_local0
    beq @leading_zero
@emit_zero_glyph:
    lda #UI_TILE_DIGIT_ZERO
    clc
    adc zp_input_state
    sta PPUDATA
    inc zp_local0 + 1
    rts
@leading_zero:
    lda zp_local0 + 1
    cmp #$05
    beq @emit_zero_glyph
    lda PPUDATA
    inc zp_local0 + 1
    rts

digit_offsets:  .byte 0, zp_p2_score - zp_p1_score

digit_starts:  .byte 0, SCORE_GLYPH_WIDTH

; Formats P1 or P2 base-100 score into ram_score_glyphs (with $C1 comma and P2 right-alignment).
select_hud_digit_column:
    and #$01
    and zp_two_player
    tay
    lda digit_offsets,y
    sta zp_arg0
    ldx digit_starts,y
    lda #$00
    sta ram_score_glyphs,x
    sta ram_score_glyphs + 1,x
    sta ram_score_glyphs + 2,x
    sta ram_score_glyphs + 3,x
    sta ram_score_glyphs + 4,x
    sta ram_score_glyphs + 5,x
    sta ram_score_glyphs + 6,x
    sta zp_local0
    lda #$01
    sta zp_local0 + 2
    ldy zp_arg0
    lda a:zp_p1_score,y
    tay
    lda packed_decimal,y
    jsr append_score_digit_pair
    inc zp_arg0
    ldy zp_arg0
    lda a:zp_p1_score,y
    tay
    lda packed_decimal,y
    pha
    lsr a
    lsr a
    lsr a
    lsr a
    jsr append_score_digit
    lda zp_local0
    beq @append_hundreds_nibble
    lda #HUD_TILE_COMMA
    sta ram_score_glyphs,x
    inx
@append_hundreds_nibble:
    pla
    jsr append_score_digit
    inc zp_arg0
    ldy zp_arg0
    lda a:zp_p1_score,y
    tay
    lda packed_decimal,y
    dec zp_local0 + 2
    jsr append_score_digit_pair
    lda zp_frame_counter
    lsr a
    and #$01
    and zp_two_player
    beq @score_strip_done
@right_align_p2:
    lda ram_p2_score_glyphs + 6
    bne @score_strip_done
    ldx #$05
@shift_p2_glyph:
    lda ram_p2_score_glyphs,x
    sta ram_p2_score_glyphs + 1,x
    dex
    bpl @shift_p2_glyph
    lda #$00
    sta ram_p2_score_glyphs
    jmp @right_align_p2
@score_strip_done:
    rts

; Appends high BCD nibble of A to ram_score_glyphs[X] (suppressing leading zero) and falls through for low.
; In: A, X, zp_local0, zp_local0+2
; Out: A, C, Z, N
; Clobbers: X, V, zp_local0
append_score_digit_pair:
    pha
    lsr a
    lsr a
    lsr a
    lsr a
    bne @emit_high_digit
    lda zp_local0
    beq @emit_low_nibble
    lda #$00
@emit_high_digit:
    clc
    adc #HUD_TILE_DIGIT_ZERO
    sta ram_score_glyphs,x
    inx
    inc zp_local0
@emit_low_nibble:
    pla

; Appends low BCD nibble of A as tile HUD_TILE_DIGIT_ZERO+digit to ram_score_glyphs[X] unless suppressed as leading zero.
; In: A, X, zp_local0, zp_local0+2
; Out: A, Z, N
; Clobbers: X, C, V, zp_local0
append_score_digit:
    and #$0F
    bne @emit_low_digit
    lda zp_local0 + 2
    beq @emit_low_digit
    lda zp_local0
    beq @skip_leading_zero
    lda #$00
@emit_low_digit:
    clc
    adc #HUD_TILE_DIGIT_ZERO
    sta ram_score_glyphs,x
    inx
    inc zp_local0
@skip_leading_zero:
    rts

overlay_digit_x_offsets:  .byte 120, 16

; Stages 2-digit zp_time_award tiles in ram_overlay_seed and emits them into free ram_oam[$34..$FC] slots.
; In: zp_overlay, zp_time_award
; Out: A, X, Y, C, Z, N, V, zp_input_state, zp_aux_byte, zp_chr_mode
; Clobbers: zp_arg0
build_overlay_graphics:
    lda #OAM_PAL_2
    sta zp_oam_attr
    lda #$00
    sta zp_aux_byte
    tay
    ldx zp_overlay
    cpx #OVERLAY_EXTRA_TIME_L
    bcc @build_award_digits
    ldy overlay_digit_x_offsets - 16,x
    lda #$08
    sta zp_aux_byte
    asl a
    cpx #OVERLAY_EXTRA_TIME_L
    beq @build_award_digits
    inc zp_oam_attr
@build_award_digits:
    pha
    sty zp_input_state
    ldx zp_time_award
    lda packed_decimal,x
    pha
    lsr a
    lsr a
    lsr a
    lsr a
    ldx #$00
    jsr lay_out_overlay_digit_tiles
    ldx #$10
    pla
    and #$0F
    jsr lay_out_overlay_digit_tiles
    pla
    tay
    ldx #OAM_DYNAMIC_START
@find_free_oam_slot:
    lda ram_oam,x
    cmp #OAM_HIDE_Y
    bne @skip_used_oam_slot
    lda #$02
    sta zp_arg0
@copy_y_and_tile:
    lda zp_arg0
    cmp #$02
    bne @load_seed_tile
    lda ram_overlay_seed,y
    clc
    adc zp_aux_byte
    bne @write_oam_byte
@load_seed_tile:
    lda ram_overlay_seed,y
@write_oam_byte:
    sta ram_oam,x
    inx
    iny
    dec zp_arg0
    bne @copy_y_and_tile
    lda zp_oam_attr
    sta ram_oam,x
    inx
    iny
    lda ram_overlay_seed,y
    clc
    adc zp_input_state
    sta ram_oam,x
    inx
    iny
    bne @check_overlay_oam_end
@skip_used_oam_slot:
    inx
    inx
    inx
    inx
@check_overlay_oam_end:
    cpx #$00
    beq @overlay_oam_done
    cpy #$20
    bne @find_free_oam_slot
@overlay_oam_done:
    rts

; Writes the 4 sequential 2x2 digit tile IDs for decimal A into ram_overlay_seed tile slots at X.
; In: A, X
; Out: A, Y, C, Z, N, V
; Clobbers: none
lay_out_overlay_digit_tiles:
    tay
    lda overlay_tile_bases,y
    sta ram_overlay_seed + 1,x
    clc
    adc #$01
    sta ram_overlay_seed + 9,x
    clc
    adc #$01
    sta ram_overlay_seed + 5,x
    clc
    adc #$01
    sta ram_overlay_seed + 13,x
    rts

; Time-slices HUD updates: composes P1/P2 timer OAM and blended CHR tile in ram_hud_tile, or updates scores.
; In: zp_frame_counter, zp_two_player
; Out: A, X, Y, C, Z, N, zp_arg0
; Clobbers: V, zp_local0, zp_local0+2, zp_pad_shift_p1, zp_pad_shift_p2, zp_src_lo, zp_src_hi, zp_hud_tile_dest
build_hud_digits:
    lda zp_frame_counter
    lsr a
    and #$07
    cmp #$04
    bcc @build_timer_digits
    jmp select_hud_digit_column
@build_timer_digits:
    tay
    lda digit_phases,y
    sta zp_hud_tile_dest
    lda zp_frame_counter
    lsr a
    lsr a
    ldx #$1C
    and #$01
    bne @load_player_time
    ldx #$04
@load_player_time:
    tay
    lda a:zp_p1_time,y
    cmp #MAX_RACE_TIME + 1
    bcc @unpack_timer_bcd
    lda #MAX_RACE_TIME
@unpack_timer_bcd:
    tay
    lda packed_decimal,y
    pha
    lsr a
    lsr a
    lsr a
    lsr a
    tay
    sta zp_arg0
    lda overlay_tile_bases,y
    sta ram_oam + 1,x
    clc
    adc #$02
    sta ram_oam + 5,x
    pla
    and #$0F
    tay
    lda overlay_tile_bases,y
    clc
    adc #$01
    sta ram_oam + 17,x
    adc #$02
    sta ram_oam + 21,x
    lda zp_arg0
    asl a
    tax
    lda zp_frame_counter
    lsr a
    and #$01
    beq @set_digit_half_offset
    lda #$20
@set_digit_half_offset:
    sta zp_arg0
    clc
    adc digit_pattern_sources,x
    sta zp_src_lo
    lda digit_pattern_sources + 1,x
    adc #$00
    sta zp_src_hi
    tya
    asl a
    tax
    lda zp_arg0
    clc
    adc digit_pattern_sources,x
    php
    sec
    sbc #$10
    sta zp_pad_shift_p1
    lda digit_pattern_sources + 1,x
    sbc #$00
    plp
    adc #$00
    sta zp_pad_shift_p2
    ldy #$10
@pack_timer_row:
    lda (zp_pad_shift_p1),y
    lsr a
    lsr a
    lsr a
    lsr a
    sta zp_arg0
    lda (zp_src_lo),y
    asl a
    asl a
    asl a
    asl a
    ora zp_arg0
    sta ram_hud_tile - 16,y
    iny
    cpy #$20
    bne @pack_timer_row
    rts

digit_phases:  .byte <PPU_HUD_P1_TOP, <PPU_HUD_P1_BOT, <PPU_HUD_P2_TOP, <PPU_HUD_P2_BOT

digit_pattern_sources:  .word digit_tiles_00, ppu_block_02, digit_tiles_02, digit_tiles_03
    .word digit_tiles_04, digit_tiles_05, digit_tiles_06, digit_tiles_07
    .word digit_tiles_08, digit_tiles_09

overlay_tile_bases:  .byte $F4, $D0, $D4, $D8, $DC, $E0, $E4, $E8, $EC, $F0, $F4

packed_decimal:
    .repeat 100, i
        .byte ((i / 10) << 4) | (i .mod 10)
    .endrepeat

ppu_block_02:
    chr_plane %11111111, %11111111, %11111001, %11110001, %11111001, %11111001, %11111001, %11111001
    chr_plane %00000000, %00000111, %00001111, %00011111, %00001111, %00001111, %00001111, %00001111
    chr_plane %11111111, %11111111, %10011111, %00011111, %10011111, %10011111, %10011111, %10011111
    chr_plane %00000000, %01110000, %11110000, %11110000, %11110000, %11110000, %11110000, %11110000
    chr_plane %11111001, %11111001, %11111001, %11111001, %11110000, %11110000, %11111111, %11111111
    chr_plane %00001111, %00001111, %00001111, %00001111, %00011111, %00011111, %00011111, %00000000
    chr_plane %10011111, %10011111, %10011111, %10011111, %00001111, %00001111, %11111111, %11111111
    chr_plane %11110000, %11110000, %11110000, %11110000, %11111000, %11111000, %11111000, %00000000

digit_tiles_02:
    chr_plane %11111111, %11111111, %11100000, %11000000, %11001110, %11111111, %11111110, %11111100
    chr_plane %00000000, %00011111, %00111111, %01111111, %01111111, %00110001, %00000011, %00000111
    chr_plane %11111111, %11111111, %00000111, %00000011, %11100011, %11110011, %11100011, %11000111
    chr_plane %00000000, %11111000, %11111100, %11111110, %11111110, %00011110, %00111110, %01111100
    chr_plane %11111000, %11110001, %11100011, %11000111, %11000000, %11000000, %11111111, %11111111
    chr_plane %00001111, %00011111, %00111110, %01111111, %01111111, %01111111, %01111111, %00000000
    chr_plane %10001111, %00011111, %00111111, %00000011, %00000011, %00000011, %11111111, %11111111
    chr_plane %11111000, %11110000, %11100110, %11111110, %11111110, %11111110, %11111110, %00000000

digit_tiles_03:
    chr_plane %11111111, %11111111, %11000000, %11000000, %11111111, %11111111, %11111110, %11111000
    chr_plane %00000000, %00111111, %01111111, %01111111, %00111111, %00000001, %00000111, %00001111
    chr_plane %11111111, %11111111, %00000111, %00000011, %11110011, %11110011, %11100011, %10000111
    chr_plane %00000000, %11111000, %11111100, %11111110, %11111110, %00011110, %01111110, %11111100
    chr_plane %11111000, %11111111, %11111111, %11001111, %11000000, %11100000, %11111111, %11111111
    chr_plane %00001111, %00000111, %00110001, %01111111, %01111111, %00111111, %00011111, %00000000
    chr_plane %10000011, %11110011, %11110011, %11110011, %00000011, %00000111, %11111111, %11111111
    chr_plane %11111110, %01111110, %00011110, %11111110, %11111110, %11111100, %11111000, %00000000

digit_tiles_04:
    chr_plane %11111111, %11111111, %11111110, %11111100, %11111000, %11110000, %11100010, %11000110
    chr_plane %00000000, %00000001, %00000011, %00000111, %00001111, %00011111, %00111111, %01111111
    chr_plane %11111111, %11111111, %11100111, %11000111, %10000111, %00000111, %00100111, %01100111
    chr_plane %00000000, %00011000, %00111100, %01111100, %11111100, %11111100, %11111100, %11111100
    chr_plane %11000000, %11000000, %11111110, %11111110, %11111110, %11111110, %11111111, %11111111
    chr_plane %01111111, %01111111, %00111111, %00000011, %00000011, %00000011, %00000011, %00000000
    chr_plane %00000011, %00000011, %11100111, %11100111, %11100111, %11100111, %11111111, %11111111
    chr_plane %11111110, %11111110, %11111100, %00111100, %00111100, %00111100, %00111100, %00000000

digit_tiles_05:
    chr_plane %11111111, %11111111, %11000000, %11000000, %11001111, %11001111, %11000000, %11000000
    chr_plane %00000000, %00111111, %01111111, %01111111, %01111111, %01111111, %01111111, %01111111
    chr_plane %11111111, %11111111, %00000011, %00000011, %11111111, %11111111, %00000111, %00000011
    chr_plane %00000000, %11111100, %11111110, %11111110, %11111100, %11111000, %11111100, %11111110
    chr_plane %11111110, %11111111, %11111111, %11001110, %11000000, %11100000, %11111111, %11111111
    chr_plane %01111111, %00000001, %00110001, %01111111, %01111111, %00111111, %00011111, %00000000
    chr_plane %11100011, %11110011, %11110011, %11100011, %00000011, %00000111, %11111111, %11111111
    chr_plane %11111110, %00011110, %00011110, %11111110, %11111110, %11111100, %11111000, %00000000

digit_tiles_06:
    chr_plane %11111111, %11111111, %11100000, %11000000, %11000111, %11001111, %11001111, %11000000
    chr_plane %00000000, %00011111, %00111111, %01111111, %01111111, %01111000, %01111111, %01111111
    chr_plane %11111111, %11111111, %00000111, %00000011, %01110011, %11111111, %11111111, %00000111
    chr_plane %00000000, %11111000, %11111100, %11111110, %11111110, %10001100, %11111000, %11111100
    chr_plane %11000000, %11001110, %11001111, %11000111, %11000000, %11100000, %11111111, %11111111
    chr_plane %01111111, %01111111, %01111001, %01111111, %01111111, %00111111, %00011111, %00000000
    chr_plane %00000011, %11100011, %11110011, %01110011, %00000011, %00000111, %11111111, %11111111
    chr_plane %11111110, %11111110, %10011110, %11111110, %11111110, %11111100, %11111000, %00000000

digit_tiles_07:
    chr_plane %11111111, %11111111, %11000000, %11000000, %11011100, %11111000, %11110001, %11110011
    chr_plane %00000000, %00111111, %01111111, %01111111, %01111111, %00101111, %00011111, %00011110
    chr_plane %11111111, %11111111, %00000011, %00000011, %11000111, %10001111, %00011111, %00111111
    chr_plane %00000000, %11111100, %11111110, %11111110, %11111100, %11111000, %11110000, %11100000
    chr_plane %11100011, %11100111, %11100111, %11100111, %11100111, %11100111, %11111111, %11111111
    chr_plane %00111110, %00111100, %00111100, %00111100, %00111100, %00111100, %00111100, %00000000
    chr_plane %00111111, %01111111, %01111111, %01111111, %01111111, %01111111, %11111111, %11111111
    chr_plane %11100000, %11000000, %11000000, %11000000, %11000000, %11000000, %11000000, %00000000

digit_tiles_08:
    chr_plane %11111111, %11111111, %11100000, %11000000, %11000111, %11000111, %11000010, %11100000
    chr_plane %00000000, %00011111, %00111111, %01111111, %01111111, %01111101, %01111111, %00111111
    chr_plane %11111111, %11111111, %00000111, %00000011, %01110011, %01110011, %00100011, %00000111
    chr_plane %00000000, %11111000, %11111100, %11111110, %11111110, %11011110, %11111110, %11111100
    chr_plane %11000000, %11000110, %11001111, %11001111, %11000000, %11100000, %11111111, %11111111
    chr_plane %01111111, %01111111, %01111001, %01111111, %01111111, %00111111, %00011111, %00000000
    chr_plane %00000011, %01100011, %11110011, %11110011, %00000011, %00000111, %11111111, %11111111
    chr_plane %11111110, %11111110, %10011110, %11111110, %11111110, %11111100, %11111000, %00000000

digit_tiles_09:
    chr_plane %11111111, %11111111, %11100000, %11000000, %11001111, %11001111, %11001111, %11000000
    chr_plane %00000000, %00011111, %00111111, %01111111, %01111111, %01111001, %01111111, %01111111
    chr_plane %11111111, %11111111, %00000111, %00000011, %11110011, %11110011, %11110011, %00000011
    chr_plane %00000000, %11111000, %11111100, %11111110, %11111110, %10011110, %11111110, %11111110
    chr_plane %11100000, %11111111, %11111111, %11001111, %11000000, %11100000, %11111111, %11111111
    chr_plane %00111111, %00011111, %00110001, %01111111, %01111111, %00111111, %00011111, %00000000
    chr_plane %00000011, %11110011, %11110011, %11110011, %00000011, %00000111, %11111111, %11111111
    chr_plane %11111110, %11111110, %00011110, %11111110, %11111110, %11111100, %11111000, %00000000

digit_tiles_00:
    chr_plane %11111111, %11111111, %11100000, %11000000, %11000110, %11001111, %11001111, %11001111
    chr_plane %00000000, %00011111, %00111111, %01111111, %01111111, %01111001, %01111001, %01111001
    chr_plane %11111111, %11111111, %00000111, %00000011, %01100011, %11110011, %11110011, %11110011
    chr_plane %00000000, %11111000, %11111100, %11111110, %11111110, %10011110, %10011110, %10011110
    chr_plane %11001111, %11001111, %11001111, %11000110, %11000000, %11100000, %11111111, %11111111
    chr_plane %01111001, %01111001, %01111001, %01111111, %01111111, %00111111, %00011111, %00000000
    chr_plane %11110011, %11110011, %11110011, %01100011, %00000011, %00000111, %11111111, %11111111
    chr_plane %10011110, %10011110, %10011110, %11111110, %11111110, %11111100, %11111000, %00000000

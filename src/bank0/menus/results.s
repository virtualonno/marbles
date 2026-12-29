; Bank 0: Results fields, tally, bouncing sprites, score rows and ranking insertion.

; Builds player zp_actor_index results screen (fields, bonus, particles) and enters NMI_MODE_TALLY.
setup_player_results:
    jsr enter_audio_only
    jsr clear_nametables
    ldx zp_actor_index
    lda zp_in_game,x
    bne @player_active
    jmp advance_results_player
@player_active:
    jsr load_ranking_palette
    jsr initialize_results_sprites
    ldx #SCREEN_RESULTS_CONGRATS
    jsr call_screen_resource
    lda zp_actor_index
    beq @draw_player_banner
    inx
@draw_player_banner:
    jsr call_screen_resource
    ldx #SCREEN_RESULTS_COMPLETED
    lda #$07
    jsr upload_screen_sequence
    .assert APU_ENABLE_ALL_MELODY = CHR_DESC_MENU_FONT_P0, error, "results APU/CHR dual-use constant"
    ldx #APU_ENABLE_ALL_MELODY ; $0F: enables SQ1/SQ2/TRI/NOISE on EU and selects CHR_DESC_MENU_FONT_P0
.ifdef VERSION_EU
    stx APU_STATUS
.endif
    jsr call_chr_mode_zero
.ifdef VERSION_EU
    jsr upload_dash_glyph_chr
.else
    ldx #CHR_DESC_DASH_GLYPH
    jsr call_chr_mode_zero
.endif
    ldx #CHR_DESC_EXCLAMATION_GLYPH
    jsr call_chr_mode_zero
    ldx #CHR_DESC_COLON_GLYPH
    jsr call_chr_mode_zero
    ldy #$00
    lda #RESULTS_BONUS_BASE ; 20,000-pt finish bonus (matches ram_respawn_count cap in player_motion.s)
    jsr write_result_and_advance_field
    lda zp_p1_time,x
    pha
    jsr write_result_and_advance_field
    lda ram_respawn_count,x
    pha
    jsr write_result_and_advance_field
    lda #RESULTS_BONUS_BASE
    sec
    sbc ram_respawn_count,x ; 20 - respawns + remaining seconds (non-negative due to cap)
    clc
    adc zp_p1_time,x
    sta zp_name_key         ; phase role: raw bonus total (thousands) passed to convert_u8_digits
    jsr write_result_and_advance_field
    pla
    jsr write_result_and_advance_field
    pla
    jsr write_result_and_advance_field
    ldx zp_name_key
    lda #<export_convert_u8_digits ; returns zp_kernel_count = 10*H + T, zp_name_key = 10*U
    ldy #BANK_AUDIO
    jsr bank_call
    jsr format_score_and_bonus_rows
    lda #BONUS_BANNER_DURATION
    sta zp_overlay_phase
    lda #NMI_MODE_TALLY
    ldx #(PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_8X16 | PPUCTRL_SPR_1000)
    jmp enable_rendering_with_ppuctrl

; Formats numeric field Y with value A via write_result_number, restores X = zp_actor_index, and ++Y.
; In: A, Y, zp_actor_index
; Out: A, X, Y, C, Z, N, zp_local0
; Clobbers: V, zp_arg0
write_result_and_advance_field:
    jsr write_result_number
    ldx zp_actor_index
    iny
    rts

; Writes unsigned byte A to PPU result field Y as decimal digits, appending ",000" for fields Y < 4.
; In: A, Y
; Out: A, X, C, Z, N, zp_local0
; Clobbers: V, zp_arg0
write_result_number:
    tax
    lda #$00
    sta zp_local0
    lda PPUSTATUS
    lda result_field_hi,y
    sta PPUADDR
    lda result_field_lo,y
    sta PPUADDR
    txa
    beq format_results_digit_row
    lda #SCORE_BASE
    jsr write_result_digit_by_subtraction
    lda #$0A
    jsr write_result_digit_by_subtraction
    lda #$01
    jsr write_result_digit_by_subtraction
    cpy #$04
    bcs @no_suffix
    ldx #$03
@write_thousands_suffix:
    lda result_suffixes,x
    sta PPUDATA
    dex
    bpl @write_thousands_suffix
@no_suffix:
    rts

; Emits one decimal digit (X / A) to PPUDATA with leading prefix/blank suppression; returns X = X % A.
; In: A, X, Y, zp_local0
; Out: A, X, C, Z, N, zp_arg0
; Clobbers: V, zp_local0
write_result_digit_by_subtraction:
    sta zp_arg0
    txa
    ldx #UI_TILE_DIGIT_ZERO
@count_digit:
    cmp zp_arg0
    bcc @emit_digit
    sbc zp_arg0
    inx
    bne @count_digit
@emit_digit:
    cpx #UI_TILE_DIGIT_ZERO
    beq @zero_digit
    pha
    lda zp_local0
    bne @write_nonzero_digit
    lda result_prefixes,y
    bmi @mark_nonzero
    sta PPUDATA
@mark_nonzero:
    inc zp_local0
@write_nonzero_digit:
    stx PPUDATA
    pla
    tax
    rts
@zero_digit:
    ldx zp_local0
    beq @write_zero_or_space
    ldx #UI_TILE_DIGIT_ZERO
@write_zero_or_space:
    stx PPUDATA
    tax
    rts

; Writes a right-aligned zero tile (UI_TILE_DIGIT_ZERO) padded with 7 blanks (Y < 4) or 2 blanks (Y >= 4) to PPUDATA.
format_results_digit_row:
    ldx #$07
    cpy #$04
    bcc @pad_zero_field
    ldx #$02
@pad_zero_field:
    sta PPUDATA
    dex
    bne @pad_zero_field
    lda #UI_TILE_DIGIT_ZERO
    sta PPUDATA
    rts

result_field_hi:  .byte $21, $21, $22, $22, $22, $21

result_field_lo:  .byte $96, $D6, $16, $56, $04, $C2

result_prefixes:  .byte $00, $00, UI_TILE_DASH, $00, $FF, $FF

result_suffixes:  .byte UI_TILE_DIGIT_ZERO, UI_TILE_DIGIT_ZERO, UI_TILE_DIGIT_ZERO, UI_TILE_COMMA

; Tallies bonus into score (+200/frame), uploads rows, animates particles, and logs high score on end.
results_tally_frame:
    ldy #$0D
    lda zp_actor_index
    asl a
    asl a
    asl a
    jsr write_cycling_palette_color
    lda #$22
    sta PPUADDR
    lda #$B7
    sta PPUADDR
    ldx #$00
@upload_score_row:
    lda ram_page_one,x
    sta PPUDATA
    inx
    cpx #SCORE_GLYPH_WIDTH
    bne @upload_score_row
    lda #$22
    sta PPUADDR
    lda #$57
    sta PPUADDR
    ldx #$00
@upload_bonus_row:
    lda ram_page_one + SCORE_GLYPH_WIDTH,x
    sta PPUDATA
    inx
    cpx #SCORE_GLYPH_WIDTH
    bne @upload_bonus_row
    jsr restore_scroll_and_mask
    jsr update_results_sprites
    jsr call_audio_tick
    jsr format_score_and_bonus_rows
    lda zp_name_key         ; phase role: scaled bonus units (0..98 by -2 = -200 pts/frame)
    ora zp_kernel_count     ; phase role: upper base-100 bonus limb (10*H + T)
    beq @tick_tally_hold
    ldx zp_actor_index
    lda #$01
    ldy #$02
    jsr add_player_score
    dec zp_name_key
    dec zp_name_key
    bpl @tick_tally_hold
    lda #SCORE_BASE - 2
    sta zp_name_key
    dec zp_kernel_count
@tick_tally_hold:
    lda zp_frame_counter
    and #$0F
    bne branch_results_wait_nmi
    dec zp_overlay_phase
    bne branch_results_wait_nmi
    jsr insert_player_high_score

; Advances zp_actor_index to P2 results or jumps to enter_high_scores_screen after both players.
advance_results_player:
    inc zp_actor_index
    lda zp_actor_index
    cmp #PLAYER_COUNT
    bcc @show_next_player
    jmp enter_high_scores_screen
@show_next_player:
    jmp setup_player_results

; Trampoline jumping to wait_for_nmi from results_tally_frame.
branch_results_wait_nmi:
    jmp wait_for_nmi

.assert ram_result_y_frac - ram_result_x_frac = RESULT_AXIS_STRIDE, error, "results Y axis stride"
; Steps all 32 bouncing results particles across both axes (X at +$00, Y at +RESULT_AXIS_STRIDE).
; In: none
; Out: A, X, Y, C, Z, N, V
; Clobbers: none
update_results_sprites:
    ldy #$00
    ldx #RESULT_PARTICLE_COUNT - 1
@step_particle:
    jsr step_bouncing_coordinate
    txa
    pha
    clc
    adc #RESULT_AXIS_STRIDE
    tax
    jsr step_bouncing_coordinate
    pla
    tax
    lda ram_result_x_vfrac,x
    beq @next_particle
    lda ram_result_x,x
    sta ram_oam_x,y
    clc
    adc #$08
    sta ram_oam_x + .sizeof(OamEntry),y
    lda ram_result_y,x
    sta ram_oam,y
    sta ram_oam + .sizeof(OamEntry),y
    lda ram_result_tile,x
    sta ram_oam_tile,y
    ora #$02
    sta ram_oam_tile + .sizeof(OamEntry),y
    lda ram_result_attr,x
    sta ram_oam_attr,y
    sta ram_oam_attr + .sizeof(OamEntry),y
    tya
    clc
    adc #.sizeof(OamEntry) * 2
    tay
@next_particle:
    dex
    bpl @step_particle
    rts

; Advances one results-particle axis coordinate X with 0..$F0 reflection.
; In: X
; Out: A, C, Z, N, V
; Clobbers: none
step_bouncing_coordinate:
    lda ram_result_x_dir,x
    beq @step_negative
    lda ram_result_x_frac,x
    clc
    adc ram_result_x_vfrac,x
    sta ram_result_x_frac,x
    lda ram_result_x,x
    adc ram_result_x_vint,x
    cmp #$F0
    bcc @commit_positive
    dec ram_result_x_dir,x
    lda #$00
    sta ram_result_x_frac,x
    lda #$F0
@commit_positive:
    sta ram_result_x,x
    rts
@step_negative:
    lda ram_result_x_frac,x
    sec
    sbc ram_result_x_vfrac,x
    sta ram_result_x_frac,x
    lda ram_result_x,x
    sbc ram_result_x_vint,x
    bcs @commit_negative
    inc ram_result_x_dir,x
    lda #$00
    sta ram_result_x_frac,x
@commit_negative:
    sta ram_result_x,x
    rts

; Loads results CHR block and seeds random bouncing particles via next_random.
; Cross-bank: calls call_ppu_block (Bank 3 upload_ppu_block) and next_random (EU bank_call also stores Y in zp_bank_target_lo).
initialize_results_sprites:
    ldx #PPU_BLOCK_RESULTS_SPRITES
    jsr call_ppu_block
    ldx #RESULT_PARTICLE_COUNT - 1
    lda #$00
@clear_particle_active:
    sta ram_result_x_vfrac,x
    dex
    bpl @clear_particle_active
    jsr next_random
    and #$1F
    ora #$08
    tax
@seed_particle:
    jsr next_random
    sta ram_result_x,x
    jsr next_random
    sta ram_result_y,x
    jsr next_random
    ora #$08
    sta ram_result_x_vfrac,x
    jsr next_random
    and #$03
    clc
    adc #$02
    sta ram_result_x_vint,x
    lda #$00
    sec
    sbc ram_result_x_vfrac,x
    ora #$08
    sta ram_result_y_vfrac,x
    lda #$06
    sbc ram_result_x_vint,x
    sta ram_result_y_vint,x
    jsr next_random
    and #$01
    sta ram_result_x_dir,x
    jsr next_random
    and #$01
    sta ram_result_y_dir,x
    jsr next_random
    and #$03
    tay
    lda result_tile_choices,y
    sta ram_result_tile,x
    jsr next_random
    and #OAM_PRIORITY_BEHIND
    sta zp_arg0
    txa
    and #$03
    ora zp_arg0
    sta ram_result_attr,x
    dex
    bpl @seed_particle
    rts

result_tile_choices:  .byte $F1, $F5, $F9, $F1

; Formats player score into ram_page_one[0..6] and remaining bonus into [7..13], preserving score/frame.
format_score_and_bonus_rows:
    lda zp_frame_counter
    pha
    lda zp_actor_index
    asl a
    ora #$08
    sta zp_frame_counter
    lda #$00
    jsr convert_hud_digits_to_result_row
    ldy zp_actor_index
    ldx score_place_values,y
    ldy #$03
@save_player_score:
    lda zp_p1_score,x
    pha
    inx
    dey
    bne @save_player_score
    lda #$00
    sta zp_overlay_step,x
    lda zp_name_key
    sta zp_overlay,x
    lda zp_kernel_count
    sta zp_hud_tile_dest,x
    lda #$01
    jsr convert_hud_digits_to_result_row
    ldy zp_actor_index
    ldx score_place_values,y
    inx
    inx
    ldy #$03
@restore_player_score:
    pla
    sta zp_p1_score,x
    dex
    dey
    bne @restore_player_score
    pla
    sta zp_frame_counter
    rts

; Converts player HUD score glyphs to right-aligned BG tiles in ram_page_one row A (0=score, 1=bonus).
convert_hud_digits_to_result_row:
    pha
    jsr call_hud_digits
    pla
    sta zp_local0 + 2
    ldy zp_actor_index
    ldx score_row_indices,y
    ldy #SCORE_GLYPH_WIDTH - 1
    sty zp_arg0
@convert_glyph:
    lda ram_score_glyphs,x
    beq @advance_glyph
    cmp #HUD_TILE_DIGIT_ZERO
    bcc @comma_glyph
    sbc #(HUD_TILE_DIGIT_ZERO - UI_TILE_DIGIT_ZERO)
    bne @emit_glyph
@comma_glyph:
    lda #UI_TILE_COMMA
@emit_glyph:
    jsr store_result_row_tile
    dey
@advance_glyph:
    dex
    dec zp_arg0
    bpl @convert_glyph
    cpy #$FF
    beq @row_formatted
    lda #$00
@pad_leading_blank:
    jsr store_result_row_tile
    dey
    bpl @pad_leading_blank
@row_formatted:
    rts

; Stores tile A at ram_page_one[Y] (zp_local0+2 == 0) or ram_page_one+7[Y] (nonzero).
; In: A, Y, zp_local0+2
; Out: Z, N
; Clobbers: none
; Preserves: A
store_result_row_tile:
    pha
    lda zp_local0 + 2
    beq @store_score_row
    pla
    sta ram_page_one + SCORE_GLYPH_WIDTH,y
    rts
@store_score_row:
    pla
    sta ram_page_one,y
    rts

score_row_indices:  .byte SCORE_GLYPH_WIDTH - 1, 2 * SCORE_GLYPH_WIDTH - 1

cycling_colors:  .byte NES_NAVY, NES_COBALT, NES_LT_COBALT, NES_PALE_COBALT, NES_PALE_BLUE, NES_SKY_BLUE, NES_MED_BLUE, NES_DK_BLUE

ranking_colors:  .byte NES_DK_RED, NES_RED, NES_SALMON, NES_PALE_RED, NES_PALE_PINK, NES_PINK, NES_CRIMSON, NES_DK_CRIMSON

; Writes palette color cycling_colors[A | ((zp_frame_counter>>2)&7)] to PPU $3F00+Y.
; In: A, Y, zp_frame_counter
; Out: A, X, C, Z, N, zp_arg0
; Clobbers: none
write_cycling_palette_color:
    sta zp_arg0
    jsr select_palette_cycle_phase
    ora zp_arg0
    tax
    lda cycling_colors,x
    sta PPUDATA
    rts

; Stages player zp_actor_index score in ram_score_candidate and bubble-sorts it into ram_high_scores.
; In: zp_actor_index
; Out: A, X, Y, C, Z, N
; Clobbers: V, zp_arg0
insert_player_high_score:
    ldx zp_actor_index
    stx ram_score_candidate
    ldy score_place_values,x
    ldx #$00
@copy_candidate_score:
    lda a:zp_p1_score,y
    sta ram_score_candidate + ScoreRow::score,x
    iny
    inx
    cpx #$03
    bne @copy_candidate_score
    ldx #(HIGH_SCORE_COUNT - 1) * SCORE_ROW_BYTES
    ldy #HIGH_SCORE_COUNT * SCORE_ROW_BYTES
@compare_rank_row:
    lda ram_high_scores + ScoreRow::score,y
    cmp ram_high_scores + ScoreRow::score,x
    bcc @ranking_settled
    bne @swap_rank_row
    lda ram_high_scores + ScoreRow::score + 1,y
    cmp ram_high_scores + ScoreRow::score + 1,x
    bcc @ranking_settled
    bne @swap_rank_row
    lda ram_high_scores + ScoreRow::score + 2,y
    cmp ram_high_scores + ScoreRow::score + 2,x
    bcc @ranking_settled
    beq @ranking_settled
@swap_rank_row:
    lda #SCORE_ROW_BYTES
    sta zp_arg0
@swap_row_byte:
    lda ram_high_scores,y
    pha
    lda ram_high_scores,x
    sta ram_high_scores,y
    pla
    sta ram_high_scores,x
    iny
    inx
    dec zp_arg0
    bne @swap_row_byte
    txa
    sec
    sbc #SCORE_ROW_BYTES
    tay
    sec
    sbc #SCORE_ROW_BYTES
    tax
    bpl @compare_rank_row
@ranking_settled:
    rts

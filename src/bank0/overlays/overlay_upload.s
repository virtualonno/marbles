; Bank 0: Attribute prefix, line writer and advance_overlay_step.

; Sets zp_overlay_cursor = 1 (no attribute prefix) and falls through to delay_after_overlay.
start_overlay_cursor:
    lda #$01
    sta zp_overlay_cursor

; Pads overlay transition frame timing with a 250-iteration delay_one_pass.
delay_after_overlay:
    ldx #$FA
    jmp delay_one_pass

; Writes length-prefixed overlay attributes to NT1 $2300+zp_overlay_attr and pads with $B4 delay.
upload_overlay_attributes:
    lda #AXROM_PAGE_BIT
    AXROM_WRITE_CONST AXROM_PAGE_BIT
    lda #>PPU_ATTR0
    sta PPUADDR
    lda zp_overlay_attr
    sta PPUADDR
    ldy #$00
    lda (zp_overlay_ptr),y
    beq start_overlay_cursor
    tax
    iny
@write_attr_byte:
    lda (zp_overlay_ptr),y
    sta PPUDATA
    iny
    dex
    bne @write_attr_byte
    sty zp_overlay_cursor
    ldx #$B4
    jmp delay_one_pass

; Trampoline jumping to upload_overlay_banner_row from advance_overlay_step.
branch_overlay_row_upload:
    jmp upload_overlay_banner_row

; Trampoline jumping to restore_overlay_background_row from advance_overlay_step.
branch_overlay_restore_row:
    jmp restore_overlay_background_row

; Increments zp_overlay_step and dispatches transition step A (0..16) or finishes overlay (17+).
advance_overlay_step:
    inc zp_overlay_step
    tax
    beq branch_overlay_restore_row
    dex
    beq delay_after_overlay
    dex
    beq upload_overlay_attributes
    dex
    beq @bonus_19
    dex
    beq @bonus_27
    dex
    beq @bonus_28
    dex
    beq @bonus_29
    dex
    beq upload_overlay_lines
    dex
    beq @glyph_15
    dex
    beq @glyph_16
    dex
    beq branch_overlay_row_upload
    dex
    beq @glyph_20
    dex
    beq @glyph_21
    dex
    beq @glyph_22
    dex
    beq @glyph_23
    dex
    beq @glyph_24
    dex
    beq @glyph_25
    lda #AXROM_PAGE_BIT
    AXROM_WRITE_CONST AXROM_PAGE_BIT
    ldx #>PPU_NT0
    stx PPUADDR
    lda #$00
    sta PPUADDR
@clear_top_row:
    sta PPUDATA
    dex
    bne @clear_top_row
    lda #OVERLAY_NONE
    sta zp_overlay
    rts
.macro LOAD_OVERLAY_GLYPH idx
    ldx #((idx) * CHR_REC_SIZE)
.ifdef VERSION_EU
    bne @upload
.else
    jmp upload_glyphs_and_delay
.endif
.endmacro

@glyph_20:
    LOAD_OVERLAY_GLYPH 20
@glyph_21:
    LOAD_OVERLAY_GLYPH 21
@glyph_22:
    LOAD_OVERLAY_GLYPH 22
@glyph_23:
    LOAD_OVERLAY_GLYPH 23
@glyph_24:
    LOAD_OVERLAY_GLYPH 24
@glyph_25:
    ldx #(25 * CHR_REC_SIZE)
.ifdef VERSION_EU
@upload:
.endif
    jmp upload_glyphs_and_delay
@bonus_29:
    ldx #(29 * CHR_REC_SIZE)
    bne @check_bonus_overlay
@bonus_28:
    ldx #(28 * CHR_REC_SIZE)
    bne @check_bonus_overlay
@bonus_27:
    ldx #(27 * CHR_REC_SIZE)
    bne @check_bonus_overlay
@bonus_19:
    ldx #(19 * CHR_REC_SIZE)
@check_bonus_overlay:
    lda zp_overlay
    cmp #OVERLAY_BONUS_LEFT
    bcc @no_bonus_tiles
    cmp #OVERLAY_PAUSE
    bcs @no_bonus_tiles
.ifdef VERSION_EU
    bcc @upload
.else
    jmp upload_glyphs_and_delay
.endif
@no_bonus_tiles:
    ldx #$B4
    jmp delay_one_pass
@glyph_15:
    LOAD_OVERLAY_GLYPH 15
@glyph_16:
    LOAD_OVERLAY_GLYPH 16

; Writes one RLE-escaped overlay row to NT1, advancing zp_overlay_line; ends transition on negative code.
upload_overlay_lines:
    ldx #$64
    jsr delay_one_pass
    ldy zp_overlay
    lda #AXROM_PAGE_BIT
    AXROM_WRITE_CONST AXROM_PAGE_BIT
    ldx zp_overlay_line
    lda row_ppu_hi,x
    sta PPUADDR
    sta zp_arg0 + 1
    lda row_ppu_lo,x
    ora overlay_start_col,y
    sta PPUADDR
    sta zp_arg0
    ldy zp_overlay_cursor
@emit_line_tile:
    lda (zp_overlay_ptr),y
    beq @decode_escape
    sta PPUDATA
    iny
    jmp @emit_line_tile
@decode_escape:
    iny
    lda (zp_overlay_ptr),y
    bmi @end_of_overlay
    beq @advance_overlay_row
    iny
    cmp #$10
    bcs @begin_blank_run
    cmp #$0A
    bcc @begin_blank_run
    pha
    tya
    pha
    ldx #$1E
    jsr delay_one_pass
    pla
    tay
    pla
@begin_blank_run:
    tax
    lda #$00
@emit_blank_run:
    sta PPUDATA
    dex
    bne @emit_blank_run
    beq @emit_line_tile
@end_of_overlay:
    lda zp_overlay
    cmp #OVERLAY_SILLY
    bne @finish_overlay_text
    jsr restore_scroll_and_mask
.ifdef VERSION_EU
    ldx #$C8
    jsr delay_six_passes
.endif
    lda #COURSE_SILLY
    jsr set_overlay
    inc zp_overlay_step
    jmp poll_race_input
@finish_overlay_text:
    lda #$00
    sta zp_overlay_step
    lda zp_overlay
    cmp #OVERLAY_OUT_LEFT
    bcs @advance_overlay_row
    lda #>PPU_PALETTE
    sta PPUADDR
    lda #$0E
    sta PPUADDR
    lda #$21
    sta PPUDATA
    lda #$27
    sta PPUDATA
@advance_overlay_row:
    ldx zp_overlay_line
    inx
    cpx #NT_ROW_COUNT
    bcc @save_overlay_line
    ldx #$00
@save_overlay_line:
    stx zp_overlay_line
    iny
    sty zp_overlay_cursor
    dec zp_overlay_step
    rts

; Copies 32 tiles of row zp_overlay_delay from NT0 to NT1 via overlay_readback_row, looping 31..0.
restore_overlay_background_row:
    ldx zp_overlay_delay
    lda row_ppu_hi,x
    sta PPUADDR
    lda row_ppu_lo,x
    sta PPUADDR
    lda PPUDATA
    ldy #$1F
@readback_row:
    lda PPUDATA
    sta overlay_readback_row,y
    dey
    bpl @readback_row
    lda #AXROM_PAGE_BIT
    AXROM_WRITE_CONST AXROM_PAGE_BIT
    lda row_ppu_hi,x
    sta PPUADDR
    lda row_ppu_lo,x
    sta PPUADDR
    ldy #$1F
@replay_row:
    lda overlay_readback_row,y
    sta PPUDATA
    dey
    bpl @replay_row
    dec zp_overlay_delay
    bmi @restore_done
    dec zp_overlay_step
@restore_done:
    rts

; Restores course palette $3F0D..$3F0F for intro overlays (< OVERLAY_OUT_LEFT) and pads frame timing.
upload_overlay_banner_row:
    ldx #$82
    lda zp_overlay
    cmp #OVERLAY_OUT_LEFT
    bcs @finish_banner_delay
    lda #>PPU_PALETTE
    sta PPUADDR
    lda #$0D
    sta PPUADDR
    ldy zp_course
    lda course_colors_a,y
    sta PPUDATA
    lda course_colors_b,y
    sta PPUDATA
    lda course_colors_c,y
    sta PPUDATA
    ldx #$69
@finish_banner_delay:
    jmp delay_one_pass

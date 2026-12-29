; Bank 0: reset_main, ranking setup and row writer; US default scores.

; Cold reset: waits 2 VBlanks, clears RAM/CHR/APU, seeds default rankings, and enters boot title.
reset_main:
    sei
.ifdef VERSION_EU
    ldx #$00
    stx PPUCTRL
    stx PPUMASK
.else
    lda #$00
    sta PPUCTRL
    sta PPUMASK
.endif
    cld
.ifdef VERSION_EU
    dex
.else
    ldx #$FF
.endif
    txs
@first_vblank:
    lda PPUSTATUS
    bpl @first_vblank
@second_vblank:
    lda PPUSTATUS
    bpl @second_vblank
    lda #$00
    sta zp_bank_shadow
    sta bank_bus_table
    lda #>export_probe_course_surface
    sta zp_bank_target_hi
    lda APU_STATUS
    jsr clear_game_ram
    jsr clear_chr_ram
.ifdef VERSION_US
    lda #NMI_MODE_AUDIO_ONLY
    sta zp_nmi_mode
.endif
    lda #$00
    ldx #$17
@silence_apu:
    sta SQ1_VOL,x
    dex
    bpl @silence_apu
.ifdef VERSION_EU
    stx zp_nmi_mode
    sta zp_two_player
    sta zp_control_type
    sta zp_control_type + 1
.endif
    lda #(DMC_IRQ_ENABLE | DMC_LOOP)
    sta DMC_FREQ
.ifdef VERSION_EU
    asl a ; shifts $C0 -> $80 (APU_FRAME_5STEP)
.else
    lda #APU_FRAME_5STEP
.endif
    sta APU_FRAME
    lda #APU_ENABLE_ALL_MELODY
    sta APU_STATUS
.ifdef VERSION_EU
    lda #<export_seed_high_scores
    ldy #BANK_COLLISION
    jsr bank_call
.else
    ldx #(HIGH_SCORE_COUNT * SCORE_ROW_BYTES) - 1
@seed_rankings:
    lda initial_high_scores,x
    sta ram_high_scores,x
    dex
    bpl @seed_rankings
    lda #$00
    sta zp_two_player
    sta zp_control_type
    sta zp_control_type + 1
.endif
    jmp show_boot_title_screen

; Selects NMI_MODE_ATTRACT for attract-mode high scores and falls through to enter_menu_mode_and_wait.
show_high_scores:
    lda #NMI_MODE_ATTRACT

; Loads rankings UI, resolves new player entries/highlights, draws 10 rows, and enables NMI mode A.
enter_menu_mode_and_wait:
    pha
    jsr enter_audio_only
    jsr load_menu_graphics
    ldy #PAL_OFFSET_UI_RANKINGS
    ldx #$10
    lda #$00
    jsr upload_palette
    ldx #SCREEN_HIGH_ROLLERS
    jsr call_screen_resource
    ldx #SCREEN_RANKINGS_ATTRS
    jsr call_screen_resource
    ldx #(HIGH_SCORE_COUNT - 1) * SCORE_ROW_BYTES
    ldy #HIGH_SCORE_COUNT - 1
@resolve_score_row:
    stx zp_local0
    sty zp_local0 + 1
    lda ram_high_scores,x
    cmp #PLAYER_COUNT
    bcs @default_row_palette
    tay
    lda score_highlight_offsets,y
    pha
    lda player_name_start,y
    tay
    lda #PLAYER_NAME_LEN
    sta zp_arg0
@copy_player_char:
    lda ram_player_names,y
    beq @blank_name_char
    clc
    adc #$40
    bne @write_name_char
@blank_name_char:
    lda #$20
@write_name_char:
    sta ram_high_scores,x
    iny
    inx
    dec zp_arg0
    bne @copy_player_char
    pla
    bne @record_row_highlight
@default_row_palette:
    lda #$00
@record_row_highlight:
    ldx zp_local0
    ldy zp_local0 + 1
    sta ram_page_one + 16,y
    txa
    sec
    sbc #SCORE_ROW_BYTES
    tax
    dey
    bpl @resolve_score_row
    jsr render_high_score_rows
    lda #$0A
    sta zp_menu_delay
    pla
    jmp enable_rendering_and_wait

score_highlight_offsets:  .byte $9F, $67

; Writes all 10 high-score rows (#1..#10, names, Bank 3 scores) from $2206 with highlight offsets.
; In: none
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_local0, zp_local0+1, zp_input_state, zp_dispatch_lo, zp_dispatch_hi
; Clobbers: zp_bank_shadow, zp_bank_target_lo
render_high_score_rows:
    lda #$06
    sta zp_dispatch_lo
    lda #$22
    sta zp_dispatch_hi
    lda #$01
    sta zp_arg0
    ldx #$00
@render_rank_row:
    ldy zp_arg0
    lda ram_page_one + 15,y
    sta zp_input_state
    lda zp_dispatch_hi
    sta PPUADDR
    lda zp_dispatch_lo
    sta PPUADDR
    lda zp_arg0
    cmp #HIGH_SCORE_COUNT
    bne @single_digit_rank
    lda #UI_TILE_HASH
    clc
    adc zp_input_state
    sta PPUDATA
    lda #UI_TILE_DIGIT_ZERO + 1
    clc
    adc zp_input_state
    sta PPUDATA
    lda #UI_TILE_DIGIT_ZERO
    bne @emit_rank_ones
@single_digit_rank:
    ldy #$00
    sty PPUDATA
    pha
    lda #UI_TILE_HASH
    clc
    adc zp_input_state
    sta PPUDATA
    pla
    clc
    adc #UI_TILE_DIGIT_ZERO
@emit_rank_ones:
    clc
    adc zp_input_state
    sta PPUDATA
    lda #$00
    sta PPUDATA
    ldy #PLAYER_NAME_LEN
@emit_name_char:
    lda ram_high_scores,x
    cmp #$20
    beq @blank_tile
    sec
    sbc #$40
    clc
    adc zp_input_state
    bne @write_name_tile
@blank_tile:
    lda #$00
@write_name_tile:
    sta PPUDATA
    inx
    dey
    bne @emit_name_char
    sty PPUDATA
    sty PPUDATA
    lda #<export_convert_high_score
    ldy #BANK_AUDIO
    jsr bank_call
    lda zp_dispatch_lo
    clc
    adc #$20
    sta zp_dispatch_lo
    bcc @advance_rank
    inc zp_dispatch_hi
@advance_rank:
    inc zp_arg0
    lda zp_arg0
    cmp #HIGH_SCORE_COUNT + 1
    beq @ranks_rendered
    jmp @render_rank_row
@ranks_rendered:
    rts
.ifdef VERSION_US
initial_high_scores:
    high_score "SWEEP ", 52500
    high_score "JULIE ", 52250
    high_score "TESS  ", 42000
    high_score "BARRY ", 41750
    high_score "KEV   ", 31500
    high_score "POPPI ", 31250
    high_score "RACHEL", 21000
    high_score "PAUL  ", 20750
    high_score "ALI   ", 10500
    high_score "SIMON ", 10250
.endif

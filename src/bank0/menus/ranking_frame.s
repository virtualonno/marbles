; Bank 0: Ranking palette, frame handler, palette and row phase helpers.

; Uploads 32 UI palette bytes from course_palettes[$90..] to PPU $3F00..$3F1F.
; In: none
; Out: A, X, Y, Z, N
; Clobbers: none
load_ranking_palette:
    ldy #PAL_OFFSET_UI_RANKINGS
    ldx #$20
    lda #$00
    jmp upload_palette

; Enters the post-game rankings screen with NMI_MODE_RANKINGS via enter_menu_mode_and_wait.
enter_high_scores_screen:
    lda #NMI_MODE_RANKINGS
    jmp enter_menu_mode_and_wait

; Cycles ranking palette $3F0A..$3F0B, ticks audio/timeout, and returns to title on input or expiry.
high_scores_frame:
    ldy #$0A
    jsr select_palette_cycle_phase
    tax
    lda ranking_colors,x
    sta PPUDATA
    lda cycling_colors,x
    sta PPUDATA
    jsr restore_scroll_and_mask
    jsr call_audio_tick
    jsr poll_joypads
    lda zp_menu_delay
    cmp #$08
    bcs @tick_ranking_timeout
    lda zp_p1_pressed
    bne @return_to_title
@tick_ranking_timeout:
    lda zp_frame_counter
    and #$3F
    bne @wait_ranking_nmi
    dec zp_menu_delay
    bne @wait_ranking_nmi
@return_to_title:
.ifdef VERSION_US
    ldy #SONG_BONUS_END
    jsr call_audio_init
.endif
    jmp show_title_screen
@wait_ranking_nmi:
    jmp wait_for_nmi

; Points PPUADDR to palette entry $3F00+Y and returns cycle phase (zp_frame_counter >> 2) & 7 in A.
; In: Y, zp_frame_counter
; Out: A, C, Z, N
; Clobbers: none
select_palette_cycle_phase:
    lda #>PPU_PALETTE
    sta PPUADDR
    sty PPUADDR
    lda zp_frame_counter
    lsr a
    lsr a
    and #$07
    rts

; Computes ((zp_camera + A - $0100) >> 3) into zp_view_top_row for visible nametable row clipping.
; In: A, zp_camera_lo, zp_camera_hi
; Out: A, C, Z, N, V, zp_rollback_y_frac
; Clobbers: none
compute_scroll_tile_row:
    clc
    adc zp_camera_lo
    sta zp_view_top_row
    lda zp_camera_hi
    adc #$00
    sec
    sbc #$01
    lsr a
    ror zp_view_top_row
    lsr a
    ror zp_view_top_row
    lsr a
    ror zp_view_top_row
    rts

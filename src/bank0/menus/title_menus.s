; Bank 0: Title, credits, player/control selection, nmi_main and mode words.

; Clears nametables, sets zp_scroll_y = 8, uploads menu/logo CHR, and draws title header resources 1..2.
load_menu_graphics:
    jsr clear_nametables
    lda #$08
    sta zp_scroll_y
.ifdef VERSION_EU
    jsr upload_menu_font_chr
.else
    ldx #CHR_DESC_MENU_FONT_P0
    jsr call_chr_mode_zero
.endif
    ldx #CHR_DESC_LOGO_TILES
    jsr call_chr_mode_zero
    ldx #CHR_DESC_COPYRIGHT_PERIOD
    jsr call_chr_mode_zero
    ldx #PPU_BLOCK_MENU_UI
    jsr call_ppu_block
    ldx #CHR_DESC_MENU_FONT_P1
    jsr call_chr_mode_ff
    ldx #CHR_DESC_MENU_FONT_P2
    jsr call_chr_mode_one
    ldx #SCREEN_TITLE_ATTRS
.ifdef VERSION_EU
    lda #$02
    jmp upload_screen_sequence
.else
    jsr call_screen_resource
    jmp call_screen_resource
.endif

; Runs boot-title splash frame: ticks audio/timeout (and Start skip on US) before entering player select.
title_frame:
.ifdef VERSION_US
    jsr blink_press_start
.endif
    jsr restore_scroll_and_mask
    jsr call_audio_tick
    jsr poll_joypads
.ifdef VERSION_US
    lda #$0F
    sta ram_race_music_gate
    lda zp_p1_pressed
    and #BTN_START
    bne advance_to_title
.endif
    lda zp_frame_counter
    and #TITLE_BLINK_MASK
    bne @wait_title_nmi
    dec zp_menu_delay
    beq advance_to_title
@wait_title_nmi:
    jmp wait_for_nmi

; Blinks Press Start prompt on licensing screen and falls through into poll_menu_advance.
credits_frame:
    jsr blink_press_start

; Restores PPU, polls P1 input and menu timeout, ticks audio, and returns to title on press or expiry.
poll_menu_advance:
    jsr restore_scroll_and_mask
    jsr poll_joypads
    lda zp_p1_pressed
    bne advance_to_title
    jsr tick_menu_timeout
    beq advance_to_title
    jsr call_audio_tick
    jmp wait_for_nmi

; Entry from attract/title timeouts jumping (US) or falling through (EU) into show_title_screen.
advance_to_title:
.ifdef VERSION_US
    jmp show_title_screen
.endif
; Loads player-select title screen (scroll $14, palette, resources 3..7) and enters NMI_MODE_SELECT.
show_title_screen:
    jsr enter_audio_only
    jsr load_menu_graphics
    lda #$14
    sta zp_scroll_y
    jsr load_ranking_palette
    ldx #SCREEN_ONE_PLAYER
.ifdef VERSION_EU
    lda #$04
    jsr upload_screen_sequence
.else
    jsr call_screen_resource
    jsr call_screen_resource
    jsr call_screen_resource
    jsr call_screen_resource
.endif
    inx
    jsr call_screen_resource
    lda #$14
    sta zp_menu_delay
    lda #NMI_MODE_SELECT
    jmp enable_rendering_and_wait

; Attract-loop licensing / credits scroll screen (sets zp_nmi_mode = NMI_MODE_LICENSING, zp_scroll_y = $E0).
; Entered from `player_select_frame` on alternating menu timeouts.
show_licensing_screen:
    jsr enter_audio_only
    jsr clear_nametables
    ldx #SCREEN_LICENSE_HEADER
    lda #$08
    jsr upload_screen_sequence
    ldx #SCREEN_LICENSE_BOTTOM_ATTRS
    jsr call_screen_resource
.ifdef VERSION_EU
    jsr upload_dash_glyph_chr
    ldx #CHR_DESC_AMPERSAND_GLYPH
.else
    ldx #CHR_DESC_DASH_GLYPH
.endif
    jsr call_chr_mode_zero
.ifdef VERSION_EU
    ldx #CHR_DESC_PAL_SLASH_GLYPH
.else
    ldx #CHR_DESC_AMPERSAND_GLYPH
.endif
    jsr call_chr_mode_zero
    lda #$E0
    sta zp_scroll_y
.ifdef VERSION_EU
    lda #NMI_MODE_LICENSING ; PAL dual-use: 12-tick delay and NMI mode
.else
    lda #$0A
.endif
    sta zp_menu_delay
.ifdef VERSION_US
    lda #NMI_MODE_LICENSING
.endif
    jmp enable_rendering_and_wait

; Boot title / Atari-Rare copyright splash screen (sets zp_nmi_mode = NMI_MODE_BOOT_TITLE, zp_scroll_y = $18).
; Entered directly from `reset_main` before transitioning to player select.
show_boot_title_screen:
    jsr enter_audio_only
    jsr load_menu_graphics
.ifdef VERSION_EU
    ldx #CHR_DESC_PAL_SLASH_GLYPH
    jsr call_chr_mode_zero
    jsr upload_dash_glyph_chr
.endif
    jsr clear_nametables
    lda #$18
    sta zp_scroll_y
    jsr load_ranking_palette
    ldx #SCREEN_COPYRIGHT_TENGEN
    jsr call_screen_resource
    ldx #SCREEN_BOOT_PUBLISHER
    lda #$04
    jsr upload_screen_sequence
    ldx #SCREEN_BOOT_BOTTOM_ATTRS
    jsr call_screen_resource
    ldx #SCREEN_BOOT_LICENSE_LINE
    jsr call_screen_resource
    ldx #SCREEN_BOOT_CREDIT_TAIL
.ifdef VERSION_EU
    lda #$04
    jsr upload_screen_sequence
    lda #$19
.else
    jsr call_screen_resource
    lda #$14
.endif
    sta zp_menu_delay
    lda #NMI_MODE_BOOT_TITLE
    jmp enable_rendering_and_wait

; Uploads screen resource $06 or $07 based on zp_frame_counter bit 4 to blink Press Start.
blink_press_start:
    lda zp_frame_counter
    lsr a
    lsr a
    lsr a
    lsr a
    and #$01
    ora #SCREEN_PRESS_START
    tax
    jmp call_screen_resource

; Blinks prompt, toggles zp_two_player on Select, enters name entry on Start, or rotates attract screens.
player_select_frame:
    jsr blink_press_start
    lda zp_two_player
    clc
    adc #SCREEN_CURSOR_1P
    tax
    jsr call_screen_resource
    jsr restore_scroll_and_mask
    jsr poll_joypads
    lda zp_p1_pressed
    and #BTN_SELECT
    beq @test_start
    lda zp_two_player
    eor #$01
    sta zp_two_player
@test_start:
    lda zp_p1_pressed
    and #BTN_START
    bne @begin_names
    jsr call_audio_tick
    jsr tick_menu_timeout
    beq @rotate_attract_screen
    jmp wait_for_nmi
@rotate_attract_screen:
    lda zp_attract_phase
    inc zp_attract_phase
    lsr a
    bcc @show_rankings
    jmp show_licensing_screen
@show_rankings:
    jmp show_high_scores
@begin_names:
    lda #$00
    sta zp_actor_index
    lda #UI_TILE_UNDERSCORE
    ldx #(PLAYER_COUNT * PLAYER_NAME_LEN) - 1
@blank_name_pair:
    sta ram_player_names,x
    dex
    bpl @blank_name_pair
    jmp setup_name_entry

; Decrements zp_menu_delay every 32 frames (zp_frame_counter & $1F == 0); returns Z=1 when expired.
; In: zp_frame_counter, zp_menu_delay
; Out: A, Z, N
; Clobbers: zp_menu_delay
tick_menu_timeout:
    lda zp_frame_counter
    and #$1F
    bne @timeout_flags_ready
    dec zp_menu_delay
@timeout_flags_ready:
    rts

; Full NMI entry: increments frame counter, runs OAM DMA ($0200), resets SP, and dispatches NMI mode.
nmi_main:
    inc zp_frame_counter
    lda #$00
    sta PPUCTRL
    sta PPUMASK
    sta OAMADDR
    lda PPUSTATUS
    lda #>ram_oam
    sta OAMDMA
    ldx #$FF
    txs
    ldy zp_nmi_mode
    lda nmi_mode_handlers,y
    sta zp_dispatch_lo
    lda nmi_mode_handlers + 1,y
    sta zp_dispatch_hi
    jmp (zp_dispatch_lo)

nmi_mode_handlers:  .word poll_menu_advance, race_frame, player_select_frame, results_tally_frame
    .word nmi_pattern_step, title_frame, credits_frame, name_entry_frame
    .word high_scores_frame, control_type_frame
    .assert * - nmi_mode_handlers = NMI_MODE_LAYOUT + 2, error, "nmi_mode_handlers table size"

; Animates 90/45-degree control choice, toggles zp_control_type on Up/Down, and confirms on button A.
control_type_frame:
    ldx zp_actor_index
    lda zp_frame_counter
    lsr a
    lsr a
    and #$02
    ora zp_control_type,x
    ora #SCREEN_CONTROL_90
    tax
    jsr call_screen_resource
    ldx zp_actor_index
    lda zp_control_type,x
    eor #SCREEN_CONTROL_45
    tax
    jsr call_screen_resource
    jsr restore_scroll_and_mask
    jsr poll_joypads
.ifdef VERSION_EU
    jsr call_audio_tick
.endif
    lda zp_actor_index
    tay
    asl a
    tax
    lda zp_p1_pressed,x
    and #(BTN_UP | BTN_DOWN)
    beq @test_layout_accept
    lda a:zp_control_type,y
    eor #$01
    sta a:zp_control_type,y
@test_layout_accept:
    lda zp_p1_pressed,x
    bmi @advance_layout_player
    jmp wait_for_nmi
@advance_layout_player:
    jmp advance_name_entry_player

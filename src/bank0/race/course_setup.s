; Bank 0: start_race, setup_course, player defaults and setup indices.

; Silences video, clears race WRAM/ZP, sets ram_wand_race_budget = WAND_RACE_BUDGET, and falls through to setup_course.
start_race:
    jsr enter_audio_only
    jsr clear_game_ram
    lda #WAND_RACE_BUDGET
    sta ram_wand_race_budget

; Resets SP, loads course palettes/CHR/tables/HUD/players, runs intro scroll, and enters NMI_MODE_SCROLL.
setup_course:
    ldx #$FF
    txs
    jsr clear_nametables
    jsr clear_chr_ram
    ldy #PAL_OFFSET_PLAYER_SPRITES
    ldx #$08
    lda #$18
    jsr upload_palette
    ldx zp_course
    ldy course_palette_offsets,x
    ldx #PAL_STRIDE_COURSE
    lda #$00
    jsr upload_palette
    ldx #PPU_BLOCK_COMMON_BG
    stx ram_pattern_1840_index
    jsr call_ppu_block
    ldy zp_course
    ldx course_block_offsets,y
    jsr call_ppu_block
.ifdef VERSION_EU
    ldy zp_course
    ldx course_chr_primary,y
    beq @common_tiles
    jsr call_ppu_block
    ldy zp_course
    ldx course_chr_secondary,y
    jsr call_ppu_block
@common_tiles:
.else
    lda zp_course
    asl a
    tax
    lda course_upload_handlers,x
    sta zp_dispatch_lo
    lda course_upload_handlers + 1,x
    jsr dispatch_via_scratch
.endif
    ldx #CHR_DESC_BONUS_POPUP_GLYPHS
    jsr call_chr_mode_zero
    ldx #PPU_BLOCK_COMMON_OBJ_1610
    jsr call_ppu_block
    lda zp_course
    cmp #COURSE_ULTIMATE
    bne @after_ultimate_tiles
    ldx #PPU_BLOCK_ULTIMATE_EXTRA
    jsr call_ppu_block
@after_ultimate_tiles:
    ldx #CHR_DESC_PLUS_GLYPH_1680
    jsr call_chr_mode_one
    ldx #PPU_BLOCK_COMMON_OBJ_1690
    jsr call_ppu_block
    ldx #CHR_DESC_DIZZY_STARS
    jsr call_chr_mode_zero
    ldx #CHR_DESC_WINNER_PLUS_GLYPH
    jsr call_chr_mode_ff
    ldy zp_course
    ldx course_glyph_offsets,y
    jsr call_chr_mode_ff
    ldx #PPU_BLOCK_COMMON_OBJ_1930
    jsr call_ppu_block
    ldx #CHR_DESC_INTRO_FONT
    jsr call_chr_mode_one
    ldx #PPU_BLOCK_HUD_1A70
    jsr call_ppu_block
    ldx #PPU_BLOCK_HUD_1AF0
    jsr call_ppu_block
    ldx #PPU_BLOCK_HUD_1B50
    jsr call_ppu_block
    ldx #PPU_BLOCK_HUD_1BC0
    jsr call_ppu_block
    ldx #CHR_DESC_INTRO_LETTER_C
    jsr call_chr_mode_one
    .assert APU_ENABLE_ALL_MELODY = PPU_BLOCK_HUD_COMMON, error, "course_setup APU/PPU block dual-use constant"
    ldx #APU_ENABLE_ALL_MELODY ; $0F: enables SQ1/SQ2/TRI/NOISE on EU and selects PPU_BLOCK_HUD_COMMON
.ifdef VERSION_EU
    stx APU_STATUS
.endif
    jsr call_ppu_block
    ldx #PPU_BLOCK_HUD_DIGITS
    jsr call_ppu_block
    lda zp_race_flag
    beq @course_art
    ldx #CHR_DESC_RACE_COMMON_GLYPHS
    jsr call_chr_mode_ff
@course_art:
    lda #<export_upload_course_patterns
    ldy #BANK_AUDIO
    jsr bank_call
    lda #$00
@seed_plane:
    ldx #$1C
    stx PPUADDR
    sta PPUADDR
    ldx #$E0
    stx PPUDATA
    eor #$08
    bne @seed_plane
    ldx #OBJECT_SLOT_COUNT - 1
    lda #$00
@clear_slots:
    sta ram_actor_state,x
    dex
    bpl @clear_slots
    lda #<export_init_course_pointers
    ldy #BANK_COURSE
    jsr bank_call
    lda #<export_init_surface_lookup
    ldy #BANK_COLLISION
    jsr bank_call
    lda #$0E
    sta zp_star_rise
    lda #$00
    sta zp_star_rise + 1
    sta zp_camera_lo
    sta zp_camera_hi
    sta zp_row_dest_lo
    sta zp_split_addr_lo
    sta zp_scroll_y
    lda #$08
    sta zp_camera_step
    lda #$3E
    sta zp_intro_scroll
    lda zp_course
    cmp #COURSE_AERIAL
    beq @camera_ready
    cmp #COURSE_SILLY
    bne @camera_ready
    lda #$03
    sta zp_camera_hi
    lda #$A7
    sta zp_camera_lo
    lda #$D7
    sta zp_scroll_y
@camera_ready:
    pha
    jsr call_scroll_row
    lda #$20
    sta zp_row_dest_hi
    ldx #$03
@seed_marker:
    lda overlay_settings,x
    sta ram_oam,x
    dex
    bpl @seed_marker
    stx zp_overlay
    stx zp_upload_gate
    stx zp_animated_upload_gate
    stx zp_bonus_banner_id
    stx zp_bonus_banner_id + 1
    ldx #$00
    lda zp_course
    beq @init_p1
    lda zp_in_game,x
    beq @check_p2
@init_p1:
    jsr initialize_player_slot
@check_p2:
    lda zp_two_player
    beq @build_hud
    inx
    lda zp_course
    beq @init_p2
    lda zp_in_game,x
    beq @build_hud
@init_p2:
    jsr initialize_player_slot
@build_hud:
    lda #$74
    ldy zp_two_player
    beq @p1_hud
    ldx #$1C
    ldy #$03
    sty zp_arg0
    sty zp_arg0 + 1
    lda #$90
    jsr build_hud_sprite_columns
    ldy zp_p2_time
    lda #$54
@p1_hud:
    ldx #$04
    ldy #$02
    sty zp_arg0 + 1
    ldy #$00
    sty zp_arg0
    jsr build_hud_sprite_columns
    lda #$00
    sta zp_frame_counter
    lda #$08
@hud_tiles:
    pha
    jsr advance_hud_phase_and_build
    jsr upload_hud_tile
    pla
    sec
    sbc #$01
    bne @hud_tiles
    pla
    sta zp_player_contact
    sta zp_player_contact + 1
    lda #$FF
    sta zp_course_phase
.ifdef VERSION_EU
    lda PPUSTATUS
.endif
    jsr patch_split_marker_tile
    lda #$FF
    ldy zp_course
    cpy #COURSE_ULTIMATE
    bne @set_surface_phase
    lda #$02
    sta ram_ultimate_mask_phase
    lda #$10
@set_surface_phase:
    sta zp_surface_phase
    lda #$00
    sta zp_tempo_fraction
    sta zp_stack_upload_count
    lda #TEMPO_WRAP
    sta zp_tempo_increment
    sta zp_animated_upload_gate
    sta zp_upload_gate
    lda #$80
    sta ram_screen_y_hi
    sta ram_screen_y_hi + 1
    sta ram_screen_y
    sta ram_screen_y + 1
    lda zp_course
    beq @ready
    inc zp_frame_counter
@intro_scroll:
    jsr scroll_forward
    jsr scroll_forward
    jsr scroll_forward
    jsr scroll_forward
    jsr compute_row_addresses
    lda #OAM_DYNAMIC_START
    sta zp_oam_cursor
    lda zp_intro_scroll
    cmp #$01
    bne @upload_intro_row
    jsr update_actor_slots
@upload_intro_row:
    lda #OAM_DYNAMIC_START
    sta zp_oam_cursor
    jsr call_scroll_row
    jsr upload_scroll_row
    dec zp_intro_scroll
    bne @intro_scroll
.ifdef VERSION_EU
    lda PPUSTATUS
.endif
    jsr patch_split_marker_tile
    jsr begin_course_intro
@ready:
    lda #$01
    sta ram_race_music_gate
    sta ram_wand_course_budget
    lda zp_course
    bne @render
    sta PPUCTRL
    ldy #SONG_PRACTICE_INTRO
    jsr call_audio_init
@render:
    lda #NMI_MODE_SCROLL
    jmp enable_rendering_and_wait

course_block_offsets:
    .byte PPU_BLOCK_PRACTICE_OBJ, PPU_BLOCK_BEGINNER_OBJ, PPU_BLOCK_INTERMEDIATE_OBJ
    .byte PPU_BLOCK_AERIAL_OBJ, PPU_BLOCK_SILLY_OBJ, PPU_BLOCK_ULTIMATE_OBJ
; Set player timer and two constants, RTS
    lda #$FF
    sta zp_player_flags,x
    lda #$10
    sta zp_star_rise
    clc
    adc #$06
    sta zp_star_rise + 1
    rts

; Marks player X active (zp_racing = zp_in_game = 1) and falls through into reset_player_actor_state.
; In: X
; Out: A, Z, N
; Clobbers: none
initialize_player_slot:
    lda #$01
    sta zp_racing,x
    sta zp_in_game,x

; Resets player slot X to STATE_PLAYER, zeroes velocities/timers/flags, and sets zp_surface_control = $FF.
reset_player_actor_state:
    lda #STATE_PLAYER
    sta ram_actor_state,x
    sta zp_orbit_phase,x
    sta zp_surface_step,x
    sta zp_player_grounded,x
    sta zp_player_phase,x
    sta zp_marble_phase,x
    sta zp_player_offset,x
    lda #$00
    sta ram_beginner_y_delta,x
    sta zp_player_animation,x
    sta zp_player_timer,x
    sta zp_player_flags,x
    sta zp_transfer_delay,x
    sta ram_x_subtract,x
    sta ram_y_subtract,x
    sta ram_z_subtract,x
    sta ram_vx_frac,x
    sta ram_vx_int,x
    sta ram_vy_frac,x
    sta ram_vy_int,x
    sta ram_vz_frac,x
    sta ram_vz_int,x
    sta ram_actor_phase,x
    sta ram_action_step_timer,x
    sta ram_aerial_z_offset,x
    sta zp_player_contact,x
    lda #$FF
    sta zp_surface_control,x
    rts

course_palette_offsets:
.repeat COURSE_COUNT, i
    .byte i * PAL_STRIDE_COURSE
.endrepeat

course_glyph_offsets:
    .byte CHR_DESC_PRACTICE_TITLE, CHR_DESC_BEGINNER_TITLE, CHR_DESC_INTERMEDIATE_TITLE
    .byte CHR_DESC_AERIAL_TITLE, CHR_DESC_SILLY_TITLE, CHR_DESC_ULTIMATE_TITLE

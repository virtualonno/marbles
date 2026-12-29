; Bank 0: Dispatch, time awards, pause, countdown, caption OAM, timer, intro uploads.

; Clips sprites inside active overlay bounds and dispatches via overlay_handlers[zp_overlay].
; In: zp_overlay, zp_caption_position
; Out: none
; Clobbers: A, X, Y, C, Z, N, V, zp_arg0, zp_local0, zp_local0+1, zp_dispatch_lo, zp_dispatch_hi
dispatch_overlay:
    jsr clip_overlay_sprites_after_hud
    tya
    asl a
    tay
    lda overlay_handlers,y
    sta zp_dispatch_lo
    lda overlay_handlers + 1,y
    jmp dispatch_via_scratch

overlay_handlers:  .word course_intro_frame, course_intro_frame, course_intro_frame, course_intro_frame
    .word course_intro_frame, course_intro_frame, timeout_overlay_frame, timeout_overlay_frame
    .word timeout_overlay_frame, 0, ready_set_go_frame, ready_set_go_frame
    .word advance_course_countdown, advance_course_countdown, advance_course_countdown, pause_frame
    .word extra_time_frame, extra_time_frame
    .assert * - overlay_handlers = (OVERLAY_EXTRA_TIME_R + 1) * 2, error, "overlay_handlers table size"

; Grants 1s every 16 frames from zp_time_award to player (zp_overlay&1), then chains to course time award.
extra_time_frame:
    inc zp_overlay_phase
    lda zp_overlay_phase
    and #$0F
    bne @render_extra_time
    dec zp_time_award
    bmi @finish_extra_time
    lda zp_overlay
    and #$01
    tax
    lda #$01
    jsr add_capped_race_time
@render_extra_time:
    jsr draw_overlay_caption
    txa
    pha
    jsr call_scroll_row
    pla
    tax
    jsr hide_sprites_in_overlay
    ldy zp_oam_cursor
    jsr hide_unused_sprites
    jmp call_build_overlay_graphics
@finish_extra_time:
    lda #$00
    sta zp_race_flag
    jsr reset_overlay_phase
    lda #OVERLAY_NONE
    sta zp_overlay
    jmp setup_course_time_award

; Blinks PAUSE caption and scores while paused; resumes music and sets overlay step $11 on Start press.
pause_frame:
    lda #OAM_DYNAMIC_START
    sta zp_oam_cursor
    jsr call_scroll_row
    jsr clip_overlay_sprites_after_hud
.ifdef VERSION_EU
    lda zp_nmi_mode
    ora zp_pal_pause_gate
    cmp #NMI_MODE_SCROLL
    bne @stay_paused
.endif
    lda zp_p1_pressed
.ifdef VERSION_EU
    ora zp_p2_pressed
.endif
    and #BTN_START
    bne @resume_play
.ifdef VERSION_EU
@stay_paused:
.endif
    lda zp_frame_counter
    and #$10
    bne @draw_scores
    jsr prepare_caption_sprite_stream
    ldx zp_oam_cursor
    jsr emit_caption_lines
@draw_scores:
    jsr emit_score_sprites
    jmp hide_unused_sprites
@resume_play:
    lda #OAM_DYNAMIC_START
    sta zp_oam_cursor
    jsr call_scroll_row
    jsr emit_score_sprites
    jsr hide_unused_sprites
.ifdef VERSION_US
    ldx #$C8
    ldy #$07
    jsr delay_xy_passes
.endif
    inc ram_race_music_gate
.ifdef VERSION_EU
    lda #APU_ENABLE_ALL_MELODY
    sta APU_STATUS
.endif
    lda #OVERLAY_STEP_FINISH
    jmp set_overlay_step_and_reset_phase

; Sets X = OAM_DYNAMIC_START (past HUD OAM) and falls through to hide_sprites_in_overlay.
; In: zp_overlay, zp_caption_position
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_local0, zp_local0+1
; Clobbers: none
clip_overlay_sprites_after_hud:
    ldx #OAM_DYNAMIC_START

; Hides OAM sprites from offset X..$FC falling inside overlay zp_overlay's clip box; returns Y=zp_overlay.
; In: X, zp_overlay, zp_caption_position
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_local0, zp_local0+1
; Clobbers: none
hide_sprites_in_overlay:
    ldy zp_overlay
    jsr get_overlay_vertical_offset
    lda overlay_top_edge,y
    sec
    sbc zp_arg0
    sta zp_local0
    lda overlay_bottom_edge,y
    sec
    sbc zp_arg0
    sta zp_local0 + 1
@check_sprite_bounds:
    lda ram_oam,x
    cmp zp_local0
    bcc @advance_oam_entry
    cmp zp_local0 + 1
    bcs @advance_oam_entry
    lda ram_oam_x,x
    cmp overlay_left_edge,y
    bcc @advance_oam_entry
    cmp overlay_right_edge,y
    bcs @advance_oam_entry
    lda #OAM_HIDE_Y
    sta ram_oam,x
@advance_oam_entry:
    inx
    inx
    inx
    inx
    bne @check_sprite_bounds
    rts

; Draws time-bonus overlay while ticking zp_overlay_phase/4; advances to next course or player results.
advance_course_countdown:
    lda zp_frame_counter
    and #$03
    bne @render_bonus_overlay
    dec zp_overlay_phase
    bne @render_bonus_overlay
    jsr reset_overlay_phase
    jsr enter_audio_only
    inc zp_course
    lda zp_course
    cmp #COURSE_COUNT
    bcc @start_next_course
    ldy #SONG_RESULTS
    jsr call_audio_init
    lda #$00
    sta zp_actor_index
    jmp setup_player_results
@start_next_course:
    jmp setup_course
@render_bonus_overlay:
    jsr draw_overlay_caption
    ldy #$00
    lda zp_overlay
    cmp #OVERLAY_BONUS_LEFT
    beq @draw_primary_bonus
    iny
@draw_primary_bonus:
    jsr draw_time_bonus_digits
    lda zp_overlay
    cmp #OVERLAY_BONUS_BOTH
    bne @finish_bonus_overlay
    ldy #$00
    lda #$30
    sta zp_arg0
    lda zp_cursor_y
    sec
    sbc #$08
    sta zp_cursor_y
    jsr draw_time_bonus_digits
@finish_bonus_overlay:
    stx zp_oam_cursor
    jmp call_scroll_row_preserve_x

; Renders player Y's zp_p1_time*100 bonus as sprite digits (tiles $20..$29, comma $2A) at zp_arg0 X.
; In: X, Y, zp_arg0, zp_chr_mode, zp_cursor_y
; Out: A, X, C, Z, N, V, zp_arg0, zp_local0+2, zp_input_state
; Clobbers: none
draw_time_bonus_digits:
    lda #BONUS_TILE_DIGIT_ZERO
    sta zp_local0 + 2
    lda a:zp_p1_time,y
    sty zp_input_state
@count_tens_digit:
    cmp #$0A
    bcc @format_bonus_digits
    sbc #$0A
    inc zp_local0 + 2
    jmp @count_tens_digit
@format_bonus_digits:
    pha
    lda zp_local0 + 2
    cmp #BONUS_TILE_DIGIT_ZERO
    bne @emit_thousands_prefix
    lda zp_arg0
    clc
    adc #$10
    sta zp_arg0
    pla
    clc
    adc #BONUS_TILE_DIGIT_ZERO
    cmp #BONUS_TILE_DIGIT_ZERO
    bne @emit_hundreds_digits
    lda zp_arg0
    clc
    adc #$10
    sta zp_arg0
    lda #BONUS_TILE_DIGIT_ZERO
    jmp emit_caption_tile_and_advance
@emit_thousands_prefix:
    jsr emit_caption_tile_and_advance
    lda #BONUS_TILE_COMMA
    jsr emit_caption_tile_and_advance
    pla
    clc
    adc #BONUS_TILE_DIGIT_ZERO
@emit_hundreds_digits:
    jsr emit_caption_tile_and_advance
    lda #BONUS_TILE_DIGIT_ZERO
    jsr emit_caption_tile_and_advance
    lda #BONUS_TILE_DIGIT_ZERO
    jmp emit_caption_tile_and_advance

; Cycles READY/SET/GO! sprite captions as zp_overlay_phase counts to COUNTDOWN_DURATION, then dismisses overlay.
ready_set_go_frame:
    lda zp_frame_counter
    and #$03
    bne @render_countdown_banner
    inc zp_overlay_phase
    lda zp_overlay_phase
    cmp #COUNTDOWN_DURATION
    bne @render_countdown_banner
    jmp reset_overlay_phase
@render_countdown_banner:
    jsr draw_overlay_caption
    lda zp_overlay_phase
    lsr a
    lsr a
    lsr a
    and #$06
    tay
    lda countdown_captions,y
    sta zp_src_lo
    lda countdown_captions + 1,y
    sta zp_src_hi
    ldy #$00
    jsr emit_caption_lines
    jmp call_scroll_row_preserve_x

countdown_captions:
    .word caption_countdown_ready, caption_countdown_set, caption_countdown_go

; Writes caption OAM tile A at (zp_arg0, zp_cursor_y) and advances zp_arg0 by 8 and X by 4.
; In: A, X, zp_arg0, zp_chr_mode, zp_cursor_y
; Out: A, X, C, Z, N, V, zp_arg0
; Clobbers: none
emit_caption_tile_and_advance:
    jsr write_caption_sprite
    lda zp_arg0
    clc
    adc #$08
    sta zp_arg0
    inx
    inx
    inx
    inx
    rts

; Computes signed vertical caption offset (-8..+7) in zp_arg0 from zp_caption_position, preserving Y.
; In: Y, zp_caption_position
; Out: A, C, Z, N, zp_arg0
; Clobbers: none
; Preserves: Y
get_overlay_vertical_offset:
    cpy #OVERLAY_OUT_LEFT
    bcc @zero_intro_offset
    lda zp_caption_position
    and #$0F
    cmp #$08
    bcs @mask_positive_offset
    sty zp_arg0
    tay
    lda caption_y_offsets,y
    ldy zp_arg0
    sta zp_arg0
    rts
@zero_intro_offset:
    lda #$00
@mask_positive_offset:
    and #$07
    sta zp_arg0
    rts

caption_y_offsets:
    .repeat 8, offset_i
        .byte <(offset_i - 8)
    .endrepeat

; Displays timeout/game-over banner until zp_overlay_phase hits 0, then resumes survivor or logs scores.
timeout_overlay_frame:
    lda zp_frame_counter
    and #$03
    bne @render_timeout_banner
    dec zp_overlay_phase
    bne @render_timeout_banner
    jsr reset_overlay_phase
    lda zp_overlay
    cmp #OVERLAY_OUT_LEFT
    bcc @intro_overlay_noop
    cmp #OVERLAY_GAME_OVER
    bcc @check_surviving_player
@enter_game_over_scores:
    lda #$01
    sta zp_actor_index
    lda zp_two_player
    beq @record_p1_high_score
    jsr insert_player_high_score
@record_p1_high_score:
    dec zp_actor_index
    jsr insert_player_high_score
    jmp enter_high_scores_screen
@intro_overlay_noop:
    rts
@render_timeout_banner:
    jsr draw_overlay_caption
    jmp call_scroll_row_preserve_x
@check_surviving_player:
    eor #$07
    tay
    lda a:zp_in_game,y
    beq @enter_game_over_scores
    lda a:zp_racing,y
    beq @resume_finished_player
    tya
    ora #OVERLAY_LEFT_READY
    jsr set_overlay
    lda #$00
    sta zp_overlay_phase
@restart_course_music:
    ldy zp_course
    jmp call_audio_init
@resume_finished_player:
    jsr reset_overlay_phase
    lda #OVERLAY_NONE
    sta zp_overlay
    bmi @restart_course_music

CAPTION_SPLIT_PAL = $80 | OAM_PAL_2
caption_attributes:
    .byte OAM_PAL_2, OAM_PAL_3, OAM_PAL_2, OAM_PAL_2, OAM_PAL_2, OAM_PAL_3, OAM_PAL_2
    .byte OAM_PAL_3, CAPTION_SPLIT_PAL, OAM_PAL_3, OAM_PAL_2, OAM_PAL_3, OAM_PAL_2, OAM_PAL_3

overlay_captions:
    .word caption_timeout_left, caption_timeout_right, caption_game_over, 0
    .word caption_left_player, caption_right_player, caption_bonus_solo, caption_bonus_solo
    .word caption_bonus_both, caption_pause, caption_won_last_race, caption_won_last_race

; Sets caption origin, zp_oam_attr, and zp_src_lo/hi for zp_overlay, returning Y = 0 and X = $34.
; In: zp_overlay, zp_caption_position
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_src_lo, zp_src_hi, zp_chr_mode, zp_cursor_x, zp_cursor_y
; Clobbers: none
prepare_caption_sprite_stream:
    ldy zp_overlay
    lda overlay_left_edge,y
    sta zp_cursor_x
    jsr get_overlay_vertical_offset
    lda overlay_top_edge,y
    sec
    sbc zp_arg0
    sta zp_cursor_y
    lda caption_attributes - 6,y
    sta zp_oam_attr
    tya
    asl a
    tay
    lda overlay_captions - 12,y
    sta zp_src_lo
    lda overlay_captions - 11,y
    sta zp_src_hi
    ldy #$00
    ldx #OAM_DYNAMIC_START
    rts

; Initializes caption stream for zp_overlay and falls through to emit_caption_lines.
; In: zp_overlay, zp_caption_position
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_src_lo, zp_src_hi, zp_oam_cursor, zp_chr_mode, zp_cursor_x, zp_cursor_y
; Clobbers: none
draw_overlay_caption:
    jsr prepare_caption_sprite_stream

; Emits multi-line $FF-delimited caption stream (zp_src_lo) to OAM from X and updates zp_oam_cursor.
; In: X, Y, zp_src_lo, zp_src_hi, zp_chr_mode, zp_cursor_x, zp_cursor_y
; Out: A, C, Z, N, zp_oam_cursor
; Clobbers: X, Y, V, zp_arg0, zp_cursor_y
emit_caption_lines:
    lda (zp_src_lo),y
    cmp #$FF
    beq @save_caption_oam
    clc
    adc zp_cursor_x
    sta zp_arg0
@emit_line_glyph:
    iny
    lda (zp_src_lo),y
    beq @advance_glyph_x
    cmp #$FF
    beq @advance_caption_row
    jsr write_caption_sprite
    inx
    inx
    inx
    inx
    beq @emit_line_glyph
@advance_glyph_x:
    lda zp_arg0
    clc
    adc #$08
    sta zp_arg0
    jmp @emit_line_glyph
@advance_caption_row:
    lda zp_cursor_y
    clc
    adc #$08
    sta zp_cursor_y
    iny
    jmp emit_caption_lines
@save_caption_oam:
    stx zp_oam_cursor
    rts

; Rebuilds scroll row while preserving X, clips overlay sprites from X, draws scores, and hides rest.
call_scroll_row_preserve_x:
    txa
    pha
    jsr call_scroll_row
    pla
    tax
    jsr hide_sprites_in_overlay
    jsr emit_score_sprites
    ldy zp_oam_cursor
    jmp hide_unused_sprites

; Writes caption OAM slot X (tile A, zp_arg0, zp_cursor_y); bit 7 of zp_oam_attr splits pal 2/3 at $80.
; In: A, X, zp_arg0, zp_chr_mode, zp_cursor_y
; Out: A, Z, N
; Clobbers: C
write_caption_sprite:
    sta ram_oam_tile,x
    lda zp_arg0
    sta ram_oam_x,x
    lda zp_cursor_y
    sta ram_oam,x
    lda zp_oam_attr
    bpl @write_sprite_attr
    lda zp_arg0
    cmp #$80
    bcc @use_left_palette
    lda #OAM_PAL_3
    bne @write_sprite_attr
@use_left_palette:
    lda #OAM_PAL_2
@write_sprite_attr:
    sta ram_oam_attr,x
    rts

; Calls Bank 3 export_build_overlay_graphics to build overlay timer/digit sprite tiles.
call_build_overlay_graphics:
    lda #<export_build_overlay_graphics
    ldy #BANK_AUDIO
    jmp bank_call

; Transfers zp_time_award in 5s ticks to both players, holds intro banner, then starts music and race.
course_intro_frame:
    lda zp_frame_counter
    and #$0F
    bne @refresh_intro_overlay
    lda zp_time_award
    beq @check_intro_hold
    ldy zp_overlay_phase
    beq @grant_time_chunk
    dec zp_overlay_phase
    jmp @refresh_intro_overlay
@grant_time_chunk:
    sec
    sbc #$05
    sta zp_time_award
    bne @apply_chunk_to_players
    ldy zp_course
    iny
    sty zp_overlay_phase
@apply_chunk_to_players:
    ldx #$00
    lda #$05
    jsr add_capped_race_time
    inx
    lda #$05
    jsr add_capped_race_time
    jmp @refresh_intro_overlay
@check_intro_hold:
    lda zp_overlay_phase
    bne @tick_intro_hold
    lda #OAM_DYNAMIC_START
    sta zp_oam_cursor
    jsr call_scroll_row
    jsr emit_score_sprites
    ldy zp_course
    beq @dismiss_intro_banner
    jsr call_audio_init
@dismiss_intro_banner:
    jmp reset_overlay_phase
@tick_intro_hold:
    dec zp_overlay_phase
@refresh_intro_overlay:
    ldy zp_oam_cursor
    jsr hide_unused_sprites
    jmp call_build_overlay_graphics

; Sets A = WAND_TIME_BONUS (10 seconds) and falls through into add_capped_race_time for player X.
; In: X, zp_p1_time, zp_in_game
; Out: A, Z, N
; Clobbers: C, V
add_ten_seconds:
    lda #WAND_TIME_BONUS

; Adds A seconds to zp_p1_time[X] (clamped at MAX_RACE_TIME) if player X has zp_in_game nonzero.
; In: A, X, zp_p1_time, zp_in_game
; Out: A, Z, N
; Clobbers: C, V
add_capped_race_time:
    pha
    lda zp_in_game,x
    bne @apply_time_grant
    pla
    rts
@apply_time_grant:
    pla
    clc
    adc zp_p1_time,x
    cmp #MAX_RACE_TIME + 1
    bcc @save_capped_time
    lda #MAX_RACE_TIME
@save_capped_time:
    sta zp_p1_time,x
    rts

; Sets A = OVERLAY_STEP_DISMISS and falls through to set_overlay_step_and_reset_phase.
; In: none
; Out: A, Z, N, zp_bank_shadow, zp_overlay_step, zp_overlay_phase
; Clobbers: none
reset_overlay_phase:
    lda #OVERLAY_STEP_DISMISS

; Stores A into zp_overlay_step and clears zp_bank_shadow and zp_overlay_phase.
set_overlay_step_and_reset_phase:
    sta zp_overlay_step
    lda #$00
    sta zp_bank_shadow
    sta zp_overlay_phase
    rts

; Ticks active players' race clocks every $46 frames (mod 8) and triggers timeout overlay/music at zero.
tick_race_timer:
    lda ram_wand_timer
    bne @timer_tick_done
    lda zp_intro_scroll
    bne @timer_tick_done
    lda zp_overlay
    bpl @timer_tick_done
    inc zp_timer_phase
    ldy zp_timer_phase
    cpy #RACE_SECOND_FRAMES
    bcc @timer_tick_done
    lda zp_frame_counter
    and #$07
    bne @timer_tick_done
    tya
    sec
    sbc #RACE_SECOND_FRAMES
    sta zp_timer_phase
    ldx #$01
@tick_player_clock:
    lda zp_racing,x
    beq @advance_timer_player
    lda zp_in_game,x
    beq @advance_timer_player
    dec zp_p1_time,x
    bpl @advance_timer_player
    inc zp_p1_time,x
@advance_timer_player:
    dex
    bpl @tick_player_clock
    ldx #$FF
    lda zp_p1_time
    bne @check_p2_timeout
    lda zp_in_game
    beq @check_p2_timeout
    lda #$00
    sta zp_in_game
    sta zp_racing
    inx
@check_p2_timeout:
    lda zp_p2_time
    bne @trigger_timeout_overlay
    lda zp_in_game + 1
    beq @trigger_timeout_overlay
    lda #$00
    sta zp_in_game + 1
    sta zp_racing + 1
    inx
    inx
@trigger_timeout_overlay:
    txa
    bmi @timer_tick_done
    ldx zp_two_player
    bne @show_timeout_banner
    lda #$02
@show_timeout_banner:
    clc
    adc #OVERLAY_OUT_LEFT
    jsr set_overlay
    ldy #SONG_TIMEOUT
    jsr call_audio_init
    lda #TIMEOUT_BANNER_DURATION
    sta zp_overlay_phase
@timer_tick_done:
    rts

; Starting race seconds granted per course (Practice through Ultimate).
course_time_grants:  .byte 60, 65, 35, 30, 20, 20

; Wraps zp_row_camera_offset into a 0..29 tile row and updates zp_row_dest_hi/lo, zp_attr_dest, zp_row_index.
; In: zp_scroll_y, zp_row_camera_offset
; Out: A, Y, C, Z, N, V, zp_attr_dest, zp_row_index, zp_row_dest_lo, zp_row_dest_hi
; Clobbers: none
compute_row_addresses:
    lda zp_row_camera_offset
    jsr wrap_nametable_row
    tay
    lda row_ppu_hi,y
    sta zp_row_dest_hi
    lda row_ppu_lo,y
    sta zp_row_dest_lo
    lda attr_row_offsets,y
    sta zp_attr_dest
    sty zp_row_index
    rts

; Adds zp_scroll_y to A modulo 240 ($F0) and returns the resulting nametable tile row (0..29) in A.
; In: A, zp_scroll_y
; Out: A, Y, C, Z, N, V
; Clobbers: none
wrap_nametable_row:
    clc
    adc zp_scroll_y
    bcc @test_row_wrap
    sbc #PPU_SCREEN_HEIGHT
@test_row_wrap:
    cmp #PPU_SCREEN_HEIGHT
    bcc @divide_row_pixels
    clc
    adc #$10
@divide_row_pixels:
    tay
    lsr a
    lsr a
    lsr a
    rts
.ifdef VERSION_EU
course_chr_primary:
    .byte PPU_BLOCK_PRACTICE_EXTRA, PPU_BLOCK_BEGINNER_EXTRA, PPU_BLOCK_COURSE_EXTRA_13F0
    .byte PPU_BLOCK_AERIAL_EXTRA, $00, PPU_BLOCK_COURSE_EXTRA_13F0 ; $00 = skip (Silly has no extra block)

course_chr_secondary:
    .byte PPU_BLOCK_PRACTICE_EXTRA, PPU_BLOCK_COURSE_EXTRA_13F0, PPU_BLOCK_INTERM_ULT_EXTRA
    .byte PPU_BLOCK_AERIAL_EXTRA, $00, PPU_BLOCK_INTERM_ULT_EXTRA
.else
course_upload_handlers:  .word upload_practice_blocks, upload_beginner_blocks, upload_intermediate_ultimate_blocks
    .word upload_aerial_blocks, skip_silly_blocks, upload_intermediate_ultimate_blocks

; Uploads Practice course CHR block PPU_BLOCK_PRACTICE_EXTRA ($50) via call_ppu_block (US only).
upload_practice_blocks:
    ldx #PPU_BLOCK_PRACTICE_EXTRA
    jmp call_ppu_block

; Uploads Beginner course CHR blocks PPU_BLOCK_BEGINNER_EXTRA ($55) and PPU_BLOCK_COURSE_EXTRA_13F0 ($28) (US only).
upload_beginner_blocks:
    ldx #PPU_BLOCK_BEGINNER_EXTRA
    jsr call_ppu_block
    ldx #PPU_BLOCK_COURSE_EXTRA_13F0
    jmp call_ppu_block

; Uploads Intermediate/Ultimate CHR blocks PPU_BLOCK_COURSE_EXTRA_13F0 ($28) and PPU_BLOCK_INTERM_ULT_EXTRA ($23) (US only).
upload_intermediate_ultimate_blocks:
    ldx #PPU_BLOCK_COURSE_EXTRA_13F0
    jsr call_ppu_block
    ldx #PPU_BLOCK_INTERM_ULT_EXTRA
    jmp call_ppu_block

; Uploads Aerial course CHR block PPU_BLOCK_AERIAL_EXTRA ($14) via call_ppu_block (US only).
upload_aerial_blocks:
    ldx #PPU_BLOCK_AERIAL_EXTRA
    jmp call_ppu_block

; No-op course CHR upload handler for Silly course (US only).
skip_silly_blocks:
    rts
.endif

; Zeroes both player timers on Practice/Beginner and falls through into setup_course_time_award.
begin_course_intro:
    lda zp_course
    cmp #COURSE_INTERMEDIATE
    bcs setup_course_time_award
    lda #$00
    sta zp_p1_time
    sta zp_p2_time

; Arms zp_time_award, opens course intro overlay (or OVERLAY_SILLY), renders initial sprites, and hides rest.
setup_course_time_award:
    lda zp_race_flag
    beq @setup_normal_grant
    ldy #$05
    sty zp_time_award
    jmp @open_intro_overlay
@setup_normal_grant:
    ldy zp_course
    bne @load_course_grant
    jsr call_audio_init
@load_course_grant:
    ldy zp_course
    lda course_time_grants,y
    sta zp_time_award
    iny
    sty zp_overlay_phase
    lda zp_course
    cmp #COURSE_SILLY
    bne @open_intro_overlay
    lda #OVERLAY_SILLY
@open_intro_overlay:
    jsr set_overlay
    jsr update_actor_slots
    lda zp_course
    beq @render_intro_sprites
    lda #OAM_DYNAMIC_START
    sta zp_oam_cursor
@render_intro_sprites:
    jsr call_scroll_row
    jsr emit_orbit_sprites
    ldy zp_oam_cursor
    sty zp_draw_cursor
    jmp hide_unused_sprites
.ifdef VERSION_US
; Unreferenced 14 2C before export wrapper (explicitly open in docs/module-map.md)
unused_overlay_frames_gap:
    .byte $14, $2C
.endif

; Calls Bank 1 export_build_marble_patterns to composite marble CHR into ram_marble_chr.
call_marble_patterns:
    lda #<export_build_marble_patterns
    ldy #BANK_COLLISION
    jmp bank_call
.ifdef VERSION_EU
; Counts players (0..1) in normal active states into X and tests X == 0 for PAL split timing (EU only).
count_split_delay_players:
    ldx #$00
    ldy #$01
@check_delay_slot:
    lda ram_actor_state,y
    beq @advance_delay_slot
    cmp #STATE_SHATTER_DEBRIS
    beq @advance_delay_slot
    cmp #STATE_REENTRY_WAIT
    beq @advance_delay_slot
    cmp #STATE_TRANSFER_START
    beq @advance_delay_slot
    cmp #STATE_TRANSFER_FINISH
    beq @advance_delay_slot
    cmp #STATE_REENTRY_SELECT
    beq @advance_delay_slot
    cmp #STATE_REENTRY_HIT
    beq @advance_delay_slot
    inx
@advance_delay_slot:
    dey
    bpl @check_delay_slot
    cpx #$00
.else
; Conditional tail call to the retired marble-pattern helper, then RTS; removed on PAL
    lda zp_race_flag
    bne @skip_marble_upload
    jmp upload_marble_patterns
@skip_marble_upload:
.endif
    rts

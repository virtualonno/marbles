; Bank 0: Row call, animated planes, stack writer, input, actor and bonus schedule, HUD OAM.

; Calls Bank 2 export_build_scroll_row to decode the next scroll row and row sprites.
call_scroll_row:
    lda #<export_build_scroll_row
    ldy #BANK_COURSE
    jmp bank_call

; Uploads gated 96B animated CHR planes ($0E18/$0F08) or indirect 4B-quad CHR from zp_upload_src_lo.
upload_animated_planes:
    lda zp_animated_upload_gate
    bne @try_indirect_upload
    lda #$0E
    sta PPUADDR
    lda #$18
    sta PPUADDR
    ldx #$0C
    ldy #$00
@write_plane_strip:
    lda ram_pattern_buffer,y
    sta PPUDATA
    lda ram_pattern_buffer + 1,y
    sta PPUDATA
    lda ram_pattern_buffer + 2,y
    sta PPUDATA
    lda ram_pattern_buffer + 3,y
    sta PPUDATA
    lda ram_pattern_buffer + 4,y
    sta PPUDATA
    lda ram_pattern_buffer + 5,y
    sta PPUDATA
    lda ram_pattern_buffer + 6,y
    sta PPUDATA
    lda ram_pattern_buffer + 7,y
    sta PPUDATA
    tya
    clc
    adc #$08
    tay
    dex
    beq @animated_done
    cpx #$06
    beq @seek_second_half
    lda PPUDATA
    lda PPUDATA
    lda PPUDATA
    lda PPUDATA
    lda PPUDATA
    lda PPUDATA
    lda PPUDATA
    lda PPUDATA
    jmp @write_plane_strip
@animated_done:
    jmp finish_race_upload
@seek_second_half:
    lda #$0F
    sta PPUADDR
    lda #$08
    sta PPUADDR
    jmp @write_plane_strip
@try_indirect_upload:
    lda zp_upload_gate
.ifdef VERSION_EU
    bne test_rectangle_queue
.else
    bne test_split_height_or_queue
.endif
    lda zp_upload_dest_hi
    sta PPUADDR
    lda zp_upload_dest_lo
    sta PPUADDR
    ldy #$00
@copy_upload_quad:
    lda (zp_upload_src_lo),y
    sta PPUDATA
    iny
    lda (zp_upload_src_lo),y
    sta PPUDATA
    iny
    lda (zp_upload_src_lo),y
    sta PPUDATA
    iny
    lda (zp_upload_src_lo),y
    sta PPUDATA
    iny
    cpy zp_upload_length
    bne @copy_upload_quad
.ifdef VERSION_EU
    beq pal_delay_after_upload
.else
    beq finish_race_upload
.endif
; On EU tests Silly zp_camera_hi (2 or 4) for PAL row delay; on US tests zp_stack_upload_count.
test_split_height_or_queue:
.ifdef VERSION_EU
    lda zp_camera_hi
    cmp #$02
    beq pal_delay_one_row
    cmp #$04
    beq pal_delay_one_row
    bne pal_time_remaining_players

; Checks zp_stack_upload_count on EU, jumping to start_rectangle_stack or falling into PAL delay.
test_rectangle_queue:
.endif
    lda zp_stack_upload_count
.ifdef VERSION_EU
    bne start_rectangle_stack

; Restores scroll/mask on EU and selects extra PAL raster delay by course and zp_camera_hi.
pal_delay_after_upload:
    jsr restore_scroll_and_mask
    lda zp_course
    beq pal_delay_one_row
    cmp #COURSE_SILLY
    beq test_split_height_or_queue
    cmp #COURSE_INTERMEDIATE
    bne pal_time_remaining_players
    lda zp_camera_hi
    bne pal_time_remaining_players

; Delays 240 iterations via delay_one_pass for PAL split alignment before player-count delay (EU).
pal_delay_one_row:
    ldx #$F0
    jsr delay_one_pass

; Adds extra PAL delay when count_split_delay_players is zero, then jumps to poll_race_input (EU).
pal_time_remaining_players:
    jsr count_split_delay_players
    bne @enter_race_input
    ldx #$96
    jsr delay_one_pass
    ldx #$FF
    jsr delay_one_pass
@enter_race_input:
    jmp poll_race_input

; Loads rectangle-row count into zp_arg0 and resets SP = $FF to pop queued rows from $0100.
start_rectangle_stack:
.else
    beq finish_race_upload
.endif
    sta zp_arg0
    ldx #$FF
    txs

; SP addresses a queue of PPU address pairs and tile bytes. Each width
; handler falls through the next, consuming one more byte from page one.
drain_rectangle_stack:
    pla
    sta PPUADDR
    pla
    sta PPUADDR
    jmp (zp_stack_upload_vector)

; Unrolled stack-to-PPU width-11 entry: pops byte 11 to PPUDATA and falls through.
ppu_pop_11_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-10 entry: pops byte 10 to PPUDATA and falls through.
ppu_pop_10_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-9 entry: pops byte 9 to PPUDATA and falls through.
ppu_pop_9_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-8 entry: pops byte 8 to PPUDATA and falls through.
ppu_pop_8_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-7 entry: pops byte 7 to PPUDATA and falls through.
ppu_pop_7_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-6 entry: pops byte 6 to PPUDATA and falls through.
ppu_pop_6_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-5 entry: pops byte 5 to PPUDATA and falls through.
ppu_pop_5_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-4 entry: pops byte 4 to PPUDATA and falls through.
ppu_pop_4_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-3 entry: pops byte 3 to PPUDATA and falls through.
ppu_pop_3_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU width-2 entry: pops byte 2 to PPUDATA and falls through.
ppu_pop_2_bytes:
    pla
    sta PPUDATA

; Unrolled stack-to-PPU final byte: pops to PPUDATA, loops zp_arg0 rows, and resets SP = $FF.
ppu_pop_1_bytes:
    pla
    sta PPUDATA
    dec zp_arg0
    bne drain_rectangle_stack
    ldx #$FF
    txs

; Restores PPU scroll/control/mask after race VBlank uploads and falls through to poll_race_input.
finish_race_upload:
    jsr restore_scroll_and_mask

; Runs one race frame: input, intro/overlay/pause, wand, actors, course gimmicks, timer, row, and HUD.
poll_race_input:
    jsr poll_joypads
    lda #OAM_DYNAMIC_START
    sta zp_oam_cursor
    lda zp_intro_scroll
    beq @check_overlay
.ifdef VERSION_EU
    ldx #$C8
    jsr delay_six_passes
.endif
    lda zp_camera_lo
    cmp #$B8
    bcc @step_three
    cmp #$E0
    bcc @step_two
    cmp #$F0
    bcc @step_one
    lda zp_frame_counter
    lsr a
    bcc @check_intro_end
    bcs @step_one
@step_three:
    jsr scroll_forward
@step_two:
    jsr scroll_forward
@step_one:
    jsr scroll_forward
@check_intro_end:
    lda zp_camera_lo
    cmp #$F8
    bcc @continue_intro
    lda #$00
    sta zp_intro_scroll
    lda #$F8
    sta zp_camera_lo
    jsr compute_row_addresses
    jsr begin_course_intro
    jmp update_race_bonus_and_audio
@continue_intro:
    jsr compute_row_addresses
    jmp @begin_race_step
@check_overlay:
    lda zp_overlay
    bmi @check_pause
    ldy zp_draw_cursor
    sty zp_oam_cursor
    ldy zp_overlay_step
    bpl @overlay_uploads
    jsr dispatch_overlay
@overlay_uploads:
    jsr update_row_addresses_on_odd_frame
    lda zp_frame_counter
    lsr a
    bcc @finish_overlay
    jsr call_marble_patterns
    jsr call_hud_digits
@finish_overlay:
    jmp update_race_bonus_and_audio
@check_pause:
.ifdef VERSION_EU
    lda zp_nmi_mode
    ora zp_pal_pause_gate
    cmp #NMI_MODE_SCROLL
    bne @begin_race_step
.endif
    lda zp_p1_pressed
.ifdef VERSION_EU
    ora zp_p2_pressed
.endif
    and #BTN_START
    beq @begin_race_step
    lda #OVERLAY_PAUSE
    jsr set_overlay
    jsr call_scroll_row
    lda zp_oam_cursor
    sta zp_draw_cursor
    jsr emit_score_sprites
    jsr hide_unused_sprites
    ldx #$C8
.ifdef VERSION_EU
    ldy #$04
.else
    ldy #$07
.endif
    jsr delay_xy_passes
    sty ram_race_music_gate
.ifdef VERSION_EU
    sty APU_STATUS
.else
    lda #SFX_MUTE
    sta zp_sound_requests
    sta zp_sound_requests + 1
    sta zp_sound_requests + 2
    sta zp_sound_requests + 3
.endif
    jsr call_scroll_row
    jsr update_row_addresses_on_odd_frame
    jmp update_race_bonus_and_audio
@begin_race_step:
.ifdef VERSION_EU
    ldx #$00
    stx zp_rect_queue_end
    stx zp_stack_upload_count
    stx ram_pattern_actor
    inx
    stx zp_upload_gate
    stx zp_animated_upload_gate
.else
    lda #$00
    sta zp_rect_queue_end
    sta zp_stack_upload_count
    sta ram_pattern_actor
    lda #$01
    sta zp_upload_gate
    sta zp_animated_upload_gate
.endif
    lda zp_frame_counter
    bne @check_magic_wand_timer
    lda ram_hazard_phase_base
    clc
    adc #$04
    and #$0C
    sta ram_hazard_phase_base
@check_magic_wand_timer:
    lda ram_wand_timer
    beq @check_magic_wand_spawn
    clc
    adc #$01
    and #WAND_TIMER_MASK
    sta ram_wand_timer
    bne @check_magic_wand_spawn
    ldx #$00
    jsr add_ten_seconds
    inx
    jsr add_ten_seconds
@check_magic_wand_spawn:
    lda zp_course
    beq @run_actor_slots
    cmp #COURSE_ULTIMATE
    beq @run_actor_slots
    lda ram_wand_course_budget
    beq @run_actor_slots
    lda ram_wand_race_budget
    beq @run_actor_slots
    jsr next_random
    cmp #RACE_BONUS_RNG_TARGET
    bne @run_actor_slots
    lda zp_frame_counter
    and #$1F
    ora #$40
    cmp #RACE_BONUS_FRAME_TARGET
    bne @run_actor_slots
    lda zp_two_player
    beq @check_p1_wand_eligible
    lda zp_in_game
    beq @check_p2_wand_eligible
    lda ram_actor_state
    cmp #STATE_PLAYER
    bne @run_actor_slots
.ifdef VERSION_EU
    lda zp_player_offset
    beq @run_actor_slots
.endif
@check_p2_wand_eligible:
    lda zp_in_game + 1
    beq @start_magic_wand
    lda ram_actor_state + 1
    cmp #STATE_PLAYER
    bne @run_actor_slots
.ifdef VERSION_EU
    lda zp_player_offset + 1
    beq @run_actor_slots
    bne @start_magic_wand
.else
    beq @start_magic_wand
.endif
@check_p1_wand_eligible:
    lda zp_in_game
    beq @run_actor_slots
    lda ram_actor_state
    cmp #STATE_PLAYER
    bne @run_actor_slots
.ifdef VERSION_EU
    lda zp_player_offset
    beq @run_actor_slots
.endif
@start_magic_wand:
    lda #$01
    sta ram_wand_timer
    dec ram_wand_race_budget
    dec ram_wand_course_budget
@run_actor_slots:
    jsr update_actor_slots
    ldx #$01
@dec_action_timers:
    lda ram_action_step_timer,x
    beq @next_action_timer
    dec ram_action_step_timer,x
@next_action_timer:
    dex
    bpl @dec_action_timers
    lda zp_frame_counter
    lsr a
    bcs @check_course_gimmicks
    jsr call_marble_patterns
@check_course_gimmicks:
    lda zp_course
    cmp #COURSE_BEGINNER
    bne @check_intermediate
    jsr cycle_beginner_rectangles
    jsr apply_beginner_surface_forces
@check_intermediate:
    lda zp_course
    cmp #COURSE_INTERMEDIATE
    bne @check_aerial
    jsr update_intermediate_waves
@check_aerial:
    lda zp_course
    cmp #COURSE_AERIAL
    bne @check_ultimate
    jsr cycle_aerial_rectangles
    lda #<export_update_aerial_groups
    ldy #BANK_COURSE
    jsr bank_call
    jsr apply_aerial_surface_tilt
@check_ultimate:
    lda zp_course
    cmp #COURSE_ULTIMATE
    bne @tick_timer_and_score
    jsr cycle_ultimate_surface
@tick_timer_and_score:
    jsr tick_race_timer
    lda zp_course
    cmp #COURSE_AERIAL
    bne @non_aerial_parity
    lda zp_frame_counter
    lsr a
    bcc @award_motion_score
    bcs @build_row_and_hud
@non_aerial_parity:
    lda zp_frame_counter
    lsr a
    bcs @build_row_and_hud
@award_motion_score:
    and #$01
    tax
    lda zp_racing,x
    beq @scan_events
    lda zp_in_game,x
    beq @scan_events
    lda ram_actor_state,x
    cmp #STATE_PLAYER
    bne @scan_events
    lda ram_vx_int,x
    cmp ram_vy_int,x
    bcs @max_speed_ready
    lda ram_vy_int,x
@max_speed_ready:
    asl a
    asl a
    asl a
    ora #$01
    asl a
    asl a
    clc
    adc zp_score_delta,x
    sta zp_score_delta,x
    bcc @scan_events
    lda #$02
    ldy #$0A
    jsr add_player_score
@scan_events:
    lda #<export_scan_scroll_events
    ldy #BANK_COURSE
    jsr bank_call
@build_row_and_hud:
    jsr call_scroll_row
    ldx zp_deferred_draw_slot
    bmi @update_hud
    lda zp_oam_cursor
    beq @update_hud
    lda #$FF
    sta zp_visible_last
    lda #<export_draw_projected_actor
    ldy #BANK_COURSE
    jsr bank_call
@update_hud:
    lda zp_frame_counter
    lsr a
    bcc @emit_hud_sprites
    ldx #$01
@update_dizzy_star:
    inc zp_star_rise,x
    lda zp_star_rise,x
    cmp #$1C
    bcc @drift_dizzy_star
    jsr next_random
    and #$07
    ora #$08
    sta zp_star_dx,x
    lda #$10
    sta zp_star_rise,x
    lda zp_rng_state + 2
    and #$03
    ora #DIZZY_STAR_TILE_BASE
    sta zp_star_tile,x
    jmp @next_dizzy_star
@drift_dizzy_star:
    lda zp_frame_counter
    and #$0F
    cmp #$01
    bne @next_dizzy_star
    lda zp_star_dx,x
    cmp #$0C
    bcs @drift_star_right
    dec zp_star_dx,x
    jmp @next_dizzy_star
@drift_star_right:
    inc zp_star_dx,x
@next_dizzy_star:
    dex
    bpl @update_dizzy_star
    jsr call_hud_digits
    lda zp_frame_counter
    lsr a
    and #$01
    tay
    lda a:zp_p1_time,y
    beq @default_timer_attr
    cmp #LOW_TIME_WARNING
    bcs @default_timer_attr
    lda a:zp_in_game,y
    beq @default_timer_attr
    lda zp_intro_scroll
    bne @default_timer_attr
    lda zp_frame_counter
    lsr a
    lsr a
    lsr a
    and #$03
    bpl @apply_timer_attr
@default_timer_attr:
    tya
    ora #$02
@apply_timer_attr:
    ldx score_sprite_limits,y
    ldy #$06
@fill_timer_oam_attr:
    sta ram_oam_attr,x
    inx
    inx
    inx
    inx
    dey
    bne @fill_timer_oam_attr
@emit_hud_sprites:
    jsr emit_orbit_sprites
    jsr emit_score_sprites
    jsr hide_unused_sprites

; Ticks audio, triggers post-finish time-bonus overlay, stages CHR patterns, and waits for sprite 0.
update_race_bonus_and_audio:
    jsr call_audio_tick
    lda zp_finish_award_delay
    bne @tick_finish_delay
    lda zp_racing
    ora zp_racing + 1
    bne @stage_course_patterns
    lda zp_overlay_phase
    bne @stage_course_patterns
    lda #$06
    sta zp_finish_award_delay
    bne @stage_course_patterns
@tick_finish_delay:
    lda zp_frame_counter
    and #$0F
    bne @stage_course_patterns
    dec zp_finish_award_delay
    bne @stage_course_patterns
    ldx #$00
    lda #OVERLAY_BONUS_LEFT
    ldy zp_in_game + 1
    beq @award_time_bonus
    inx
    lda #OVERLAY_BONUS_RIGHT
    ldy zp_in_game
    beq @award_time_bonus
    dex
    ldy zp_p1_time
    lda #$01
    jsr add_player_score
    inx
    lda #OVERLAY_BONUS_BOTH
@award_time_bonus:
    pha
    ldy zp_p1_time,x
    lda #$01
    jsr add_player_score
    pla
    jsr set_overlay
    lda #BONUS_BANNER_DURATION
    sta zp_overlay_phase
    ldy #SONG_BONUS_END
    jsr call_audio_init
@stage_course_patterns:
    lda zp_course
    cmp #COURSE_ULTIMATE
    bne @prepare_next_pattern
    jsr stage_ultimate_pattern_frame
@prepare_next_pattern:
    jsr prepare_pattern_step
    jmp wait_sprite_zero_split

; Emits rotating-order P1/P2 score glyph OAM sprites from ram_score_glyphs.
; In: zp_oam_cursor, zp_score_mode
; Out: A, Y, C, Z, N, V, zp_arg0, zp_arg0+1, zp_oam_cursor, zp_score_mode
; Clobbers: X
emit_score_sprites:
    lda zp_score_mode
    clc
    adc #$03
    cmp #(SCORE_GLYPH_WIDTH * 2)
    bcc @save_rotation_phase
    sbc #(SCORE_GLYPH_WIDTH * 2)
@save_rotation_phase:
    sta zp_score_mode
    sta zp_arg0
    lda #(SCORE_GLYPH_WIDTH * 2)
    sta zp_arg0 + 1
    ldy zp_oam_cursor
    beq @save_oam_cursor
@scan_score_glyph:
    ldx zp_arg0
    lda score_sprite_order,x
    tax
    lda ram_score_glyphs,x
    bne @emit_score_oam
    inc zp_arg0
    dec zp_arg0 + 1
    bne @scan_score_glyph
    beq @save_oam_cursor
@emit_score_oam:
    sta ram_oam_tile,y
    lda score_sprite_y,x
    sta ram_oam,y
    lda score_sprite_attributes,x
    sta ram_oam_attr,y
    lda score_sprite_x,x
    sta ram_oam_x,y
    iny
    iny
    iny
    iny
    beq @save_oam_cursor
    inc zp_arg0
    dec zp_arg0 + 1
    bne @scan_score_glyph
@save_oam_cursor:
    sty zp_oam_cursor
    rts

; Two copies of the 14-glyph interleaved P1/P2 draw order so rotating reads wrap without modulo.
score_sprite_order:
.repeat 2
    .repeat 6, i
        .byte i, i + 8
    .endrepeat
    .byte 6, 7
.endrepeat
    .assert * - score_sprite_order = SCORE_GLYPH_WIDTH * 4, error, "score_sprite_order size"

score_sprite_y:
.repeat SCORE_GLYPH_WIDTH
    .byte $24
.endrepeat
.repeat SCORE_GLYPH_WIDTH
    .byte $2C
.endrepeat

score_sprite_x:
.repeat SCORE_GLYPH_WIDTH, i
    .byte $10 + i * 8
.endrepeat
.repeat SCORE_GLYPH_WIDTH, i
    .byte $B8 + i * 8
.endrepeat

score_sprite_attributes:
.repeat SCORE_GLYPH_WIDTH
    .byte OAM_PAL_2
.endrepeat
.repeat SCORE_GLYPH_WIDTH
    .byte OAM_PAL_3
.endrepeat

score_sprite_limits:  .byte $04, $1C

; Advances zp_frame_counter by 2 (next HUD digit slot) and falls through into call_hud_digits.
advance_hud_phase_and_build:
    lda zp_frame_counter
    clc
    adc #$02
    sta zp_frame_counter

; Calls Bank 3 export_build_hud_digits to render HUD timer tiles or score glyphs.
call_hud_digits:
    lda #<export_build_hud_digits
    ldy #BANK_AUDIO
    jmp bank_call

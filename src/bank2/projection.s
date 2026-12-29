; Bank 2: Projection, depth sort, actor OAM interpreter and bonus sprites.

; Branch trampoline from project_visible_actors into sort_visible_actors once all slots are projected.
projection_entry:
    jmp sort_visible_actors

; Projects queued ram_draw_slots into isometric screen X/Y and depth, keeping visible ($80) slots.
; In: zp_frame_counter, zp_oam_cursor, zp_camera_lo, zp_camera_hi, zp_star_dx, zp_star_rise, zp_star_tile, zp_player_flags, zp_bonus_banner_id, zp_bonus_banner_ticks, zp_draw_last, zp_aerial_phase
; Out: A, Y, C, Z, N, V, zp_visible_last, zp_camera_bias, zp_camera_bias+1
; Clobbers: X, zp_arg0, zp_arg0+1, zp_local0, zp_local0+1, zp_local0+2, zp_local0+4, zp_local0+5, zp_src_lo, zp_src_hi, zp_oam_cursor, zp_chr_mode, zp_cursor_x, zp_cursor_y, zp_actor_index, zp_draw_last, zp_deferred_draw_slot, zp_saved_stack
project_visible_actors:
    lda zp_camera_lo
    sec
    sbc #$C0
    sta zp_camera_bias
    lda zp_camera_hi
    sbc #$00
    sta zp_camera_bias + 1
    lda #$FF
    sta zp_visible_last
@project_queued_slot:
    ldy zp_draw_last
    bmi projection_entry
    dec zp_draw_last
    ldx ram_draw_slots,y
    stx zp_actor_index
    lda ram_x_frac,x
    sec
    sbc ram_y_frac,x
    lda ram_x_lo,x
    sbc ram_y_lo,x
    sec
    sbc #$80
    sta ram_screen_x,x
    lda ram_x_frac,x
    clc
    adc ram_y_frac,x
    lda ram_x_lo,x
    adc ram_y_lo,x
    sta ram_depth_lo,x
    lda ram_x_hi,x
    adc ram_y_hi,x
    lsr a
    sta ram_depth_hi,x
    ror ram_depth_lo,x
    lda ram_depth_lo,x
    sec
    sbc zp_camera_bias
    php
    clc
    adc ram_z_lo,x
    sta ram_screen_y,x
    lda ram_depth_hi,x
    adc ram_z_hi,x
    plp
    sbc zp_camera_bias + 1
    sta ram_screen_y_hi,x
    cmp #$80
    bne @continue_projection
    inc zp_visible_last
    ldy zp_visible_last
    txa
    sta ram_visible_slots,y
@continue_projection:
    jmp @project_queued_slot

; Branch trampoline from sort_visible_actors to emit_next_visible_actor when fewer than two actors show.
branch_emit_visible_actors:
    jmp emit_next_visible_actor

; Bubble-sorts ram_visible_slots ascending by ram_depth (using group anchor tests for aerial groups).
sort_visible_actors:
    ldy zp_visible_last
    bmi branch_emit_visible_actors
    beq branch_emit_visible_actors
    iny
@sort_pass:
    sty zp_local0 + 5
    ldy #$00
    sty zp_local0 + 4
@compare_adjacent:
    ldx ram_visible_slots,y
    iny
    cpy zp_local0 + 5
    bcs @advance_pair
    lda ram_visible_slots,y
    tay
    lda ram_actor_state,x
    cmp #STATE_GROUP_DRAW
    bne @check_second_group
    lda ram_actor_state,y
    cmp #STATE_GROUP_DRAW
    beq @compare_depth
    jsr test_group_first_draw_swap
    jmp @advance_pair
@check_second_group:
    lda ram_actor_state,y
    cmp #STATE_GROUP_DRAW
    bne @compare_depth
    jsr test_group_second_draw_swap
    jmp @advance_pair
@compare_depth:
    lda ram_depth_lo,x
    sec
    sbc ram_depth_lo,y
    lda ram_depth_hi,x
    sbc ram_depth_hi,y
    bcc @advance_pair
    tya
    ldy zp_local0 + 4
    sta ram_visible_slots,y
    txa
    sta ram_visible_slots + 1,y
@advance_pair:
    inc zp_local0 + 4
    ldy zp_local0 + 4
    cpy zp_local0 + 5
    bcc @compare_adjacent
    ldy zp_local0 + 5
    dey
    bpl @sort_pass

; Pops next visible actor from ram_visible_slots, deferring STATE_DEFERRED_ANIM or falling through to draw.
emit_next_visible_actor:
    ldy zp_visible_last
    bmi emit_visible_actors_done
    ldx ram_visible_slots,y
    dec zp_visible_last
    lda ram_actor_state,x
    cmp #STATE_DEFERRED_ANIM
    bne draw_projected_actor
    stx zp_deferred_draw_slot
    jmp emit_next_visible_actor

; Sets sprite cursor for actor X, projecting orbit points for draw ID $30 or dispatching metasprite OAM.
; In: X, zp_frame_counter, zp_oam_cursor, zp_star_dx, zp_star_rise, zp_star_tile, zp_player_flags, zp_bonus_banner_id, zp_bonus_banner_ticks, zp_visible_last, zp_aerial_phase
; Out: A, Y, C, Z, N, zp_cursor_x, zp_cursor_y, zp_actor_index
; Clobbers: X, V, zp_arg0, zp_arg0+1, zp_local0, zp_local0+1, zp_local0+2, zp_local0+4, zp_local0+5, zp_src_lo, zp_src_hi, zp_oam_cursor, zp_chr_mode, zp_visible_last, zp_deferred_draw_slot, zp_saved_stack
draw_projected_actor:
    lda ram_screen_y,x
    sta zp_cursor_y
    lda ram_screen_x,x
    sta zp_cursor_x
    stx zp_actor_index
    lda ram_draw_id,x
    cmp #DRAW_REENTRY_ORBIT
    bne emit_actor_oam_entry
    lda zp_frame_counter
    and #$01
    cmp zp_actor_index
    bne emit_next_visible_actor
    lda ram_screen_y_hi,x
    sta zp_orbit_phase,x
    jsr project_orbit_points

; Branch trampoline returning to emit_next_visible_actor after orbit projection or full OAM.
branch_next_visible_actor:
    jmp emit_next_visible_actor

; Return epilogue reached by emit_next_visible_actor once ram_visible_slots is drained.
emit_visible_actors_done:
    rts

; Resolves metasprite anchor and player Y offsets, then dispatches tinted, aerial, mirrored, or standard OAM.
emit_actor_oam_entry:
    ldy ram_draw_param,x
    sty zp_oam_attr
    ldy zp_oam_cursor
    beq branch_next_visible_actor
    asl a
    tay
    lda drawing_sources,y
    sta zp_src_lo
    lda drawing_sources + 1,y
    sta zp_src_hi
    ldy zp_actor_index
    cpy #FIRST_SPAWN_SLOT
    bcs @apply_anchor_offsets
    lda ram_actor_state,y
    cmp #STATE_PLAYER
    bne @apply_anchor_offsets
    lda a:zp_marble_phase,y
    bne @check_player_y_offsets
    lda zp_aerial_phase
    and #$40
    beq @apply_anchor_offsets
    lda ram_x_lo,y
    sec
    sbc #$A8
    sta zp_arg0
    lda #$1F
    sec
    sbc zp_arg0
    lsr a
    lsr a
    jmp @subtract_cursor_y
@check_player_y_offsets:
    lda ram_aerial_z_offset,y
    bne @subtract_cursor_y
    lda a:zp_player_animation,y
    bne @subtract_cursor_y
    lda a:zp_player_timer,y
    bne @subtract_cursor_y
    lda zp_cursor_y
    clc
    adc ram_beginner_y_delta,y
    jmp @store_cursor_y
@subtract_cursor_y:
    sta zp_local0
    lda zp_cursor_y
    sec
    sbc zp_local0
    bcs @store_cursor_y
    jmp emit_next_visible_actor
@store_cursor_y:
    sta zp_cursor_y
@apply_anchor_offsets:
    ldy #$00
    lda zp_cursor_x
    sec
    sbc (zp_src_lo),y
    sta zp_cursor_x
    lda (zp_src_lo),y
    asl a
    sta zp_draw_anchor_x2
    iny
    lda (zp_src_lo),y
    clc
    bpl @add_anchor_y_clipped
    adc zp_cursor_y
    jmp @store_anchored_y
@clip_offscreen_actor:
    jmp emit_next_visible_actor
@add_anchor_y_clipped:
    adc zp_cursor_y
    bcs @clip_offscreen_actor
@store_anchored_y:
    sta zp_cursor_y
    lda zp_src_lo
    sec
    sbc zp_oam_cursor
    php
    clc
    adc #$02
    sta zp_src_lo
    lda zp_src_hi
    adc #$00
    plp
    sbc #$00
    sta zp_src_hi
    ldy zp_oam_cursor
    ldx zp_actor_index
    lda ram_draw_id,x
    cmp #$42
    bcs @select_standard_emitter
    cmp #$3D
    bcs @emit_phase_tinted_records
    cmp #$39
    bcs @select_standard_emitter
    cmp #$37
    bcs @emit_phase_tinted_records
    cmp #$17
    bcc @select_standard_emitter
    cmp #$2C
    bcc @emit_phase_tinted_records
@select_standard_emitter:
    jmp @check_special_emitter
@emit_phase_tinted_records:
    ldx zp_actor_index
    lda ram_actor_phase,x
    sta zp_arg0 + 1
    lda ram_draw_param,x
    sta zp_local0 + 1
    dec zp_local0 + 1
@tinted_record_loop:
    lda (zp_src_lo),y
    beq @commit_oam_and_next
    bpl @add_tile_bias
    and #$7F
    bne @write_tinted_sprite
    ldx zp_arg0 + 1
    lda drawing_escape_tile,x
    sta ram_oam + 1,y
    lda drawing_escape_attr,x
    sta ram_oam + 2,y
    lda zp_cursor_y
    sec
    sbc #$0A
    sta ram_oam,y
    lda zp_cursor_x
    clc
    adc drawing_escape_x,x
    sta ram_oam + 3,y
    iny
    iny
    iny
    jmp @advance_tinted_record
@add_tile_bias:
    clc
    adc zp_local0 + 1
@write_tinted_sprite:
    sta ram_oam + 1,y
    iny
    lda zp_cursor_y
    sec
    sbc (zp_src_lo),y
    sta ram_oam - 1,y
    iny
    lda zp_cursor_x
    clc
    adc (zp_src_lo),y
    sta ram_oam + 1,y
    iny
    lda (zp_src_lo),y
    sta ram_oam - 1,y
@advance_tinted_record:
    iny
    bne @tinted_record_loop
@commit_oam_and_next:
    sty zp_oam_cursor
    jmp emit_next_visible_actor
@draw_aerial_group:
    jmp draw_aerial_group_tiles
@check_special_emitter:
    cmp #DRAW_AERIAL_GRID
    beq @draw_aerial_group
    lda zp_oam_attr
    cmp #$04
    bcc emit_actor_oam_sprite
    lda zp_cursor_x
    clc
    adc zp_draw_anchor_x2
    sec
    sbc #$08
    sta zp_cursor_x
@mirrored_sprite_loop:
    lda (zp_src_lo),y
    beq finish_actor_oam_entry
    sta ram_oam + 1,y
    iny
    lda zp_cursor_y
    sec
    sbc (zp_src_lo),y
    sta ram_oam - 1,y
    iny
    lda zp_cursor_x
    sec
    sbc (zp_src_lo),y
    sta ram_oam + 1,y
    iny
    lda (zp_src_lo),y
    eor zp_oam_attr
    sta ram_oam - 1,y
    iny
    bne @mirrored_sprite_loop
    jmp @commit_oam_and_next

; Emits standard non-mirrored metasprite records from (zp_src_lo),y into ram_oam until $00 or OAM wrap.
emit_actor_oam_sprite:
    lda (zp_src_lo),y
    beq finish_actor_oam_entry
    sta ram_oam + 1,y
    iny
    lda zp_cursor_y
    sec
    sbc (zp_src_lo),y
    sta ram_oam - 1,y
    iny
    lda zp_cursor_x
    clc
    adc (zp_src_lo),y
    sta ram_oam + 1,y
    iny
    lda (zp_src_lo),y
    ora zp_oam_attr
    sta ram_oam - 1,y
    iny
    bne emit_actor_oam_sprite

; Commits zp_oam_cursor and emits post-actor overlays (wand, debris/fallout aux, bonus banners, dizzy stars).
finish_actor_oam_entry:
    sty zp_oam_cursor
    ldx zp_actor_index
    cpx #FIRST_SPAWN_SLOT
    bcs @check_nonplayer_aux
    lda ram_wand_timer
    beq @check_shatter_debris
    lda ram_draw_id,x
    bmi @skip_to_next_actor
    jmp draw_timed_actor_overlay
@check_shatter_debris:
    lda ram_actor_state,x
    cmp #STATE_SHATTER_DEBRIS
    bne @check_player_bonus_banner
@maybe_queue_aux_draw:
    lda ram_draw_id,x
    bmi @skip_to_next_actor
    jmp queue_aux_draw_zero_param
@check_nonplayer_aux:
    lda ram_actor_state,x
    cmp #STATE_FALLOUT_B
    beq @maybe_queue_aux_draw
@skip_to_next_actor:
    jmp @done_with_actor
@check_player_bonus_banner:
    lda ram_actor_state,x
    cmp #STATE_PLAYER
    bne @done_with_actor
    ldy zp_bonus_banner_id,x
    bmi @check_dizzy_stars
    lda zp_frame_counter
    and #$07
    bne @emit_bonus_sprites
    dec zp_bonus_banner_ticks,x
    bpl @emit_bonus_sprites
    lda #EVENT_NONE
    sta zp_bonus_banner_id,x
@done_with_actor:
    jmp emit_next_visible_actor
@check_dizzy_stars:
    lda zp_player_flags,x
    beq @done_with_actor
    jmp emit_dizzy_stars_oam
@emit_bonus_sprites:
    txa
    ora #$02
    sta zp_oam_attr
    ldx zp_oam_cursor
    beq @done_with_actor
    cpx #$FC
    bcs @done_with_actor
    lda zp_cursor_y
    sec
    sbc #$14
    sta ram_oam,x
    sta ram_oam + 4,x
    lda zp_oam_attr
    sta ram_oam + 2,x
    sta ram_oam + 6,x
    lda zp_frame_counter
    and #$1F
    lsr a
    sta zp_arg0
    lda zp_frame_counter
    and #$20
    beq @place_bonus_x
    lda #$10
    sec
    sbc zp_arg0
    sta zp_arg0
@place_bonus_x:
    lda zp_cursor_x
    clc
    adc zp_arg0
    sec
    sbc #$08
    sta ram_oam + 3,x
    sta zp_arg0
    clc
    adc #$08
    sta ram_oam + 7,x
    lda bonus_tile_a,y
    sta ram_oam + 1,x
    lda bonus_tile_b,y
    sta ram_oam + 5,x
    cpy #EVENT_PENALTY_5_SEC
    beq @emit_single_top_5d
    bcs @check_upper_bonus_row
@advance_8_oam:
    lda #$08
@commit_bonus_oam:
    clc
    adc zp_oam_cursor
    sta zp_oam_cursor
    jmp emit_next_visible_actor
@check_upper_bonus_row:
    cpy #EVENT_BONUS_3_SEC
    beq @emit_single_top_4d
    cpx #$F4
    bcs @advance_8_oam
    lda ram_oam,x
    sec
    sbc #$08
    sta ram_oam + 8,x
    sta ram_oam + 12,x
    lda #$5E
    sta ram_oam + 9,x
    lda #$56
    sta ram_oam + 13,x
    lda zp_oam_attr
    sta ram_oam + 10,x
    sta ram_oam + 14,x
    lda zp_arg0
    sta ram_oam + 11,x
    clc
    adc #$04
    sta ram_oam + 15,x
    lda #$10
    jmp @commit_bonus_oam
@emit_single_top_4d:
    lda #$4D
    bne @write_single_top_tile
@emit_single_top_5d:
    lda #$5D
@write_single_top_tile:
    cpx #$F8
    bcs @advance_8_oam
    sta ram_oam + 9,x
    lda ram_oam,x
    sec
    sbc #$08
    sta ram_oam + 8,x
    lda zp_oam_attr
    sta ram_oam + 10,x
    lda zp_arg0
    clc
    adc #$02
    sta ram_oam + 11,x
    lda #$0C
    jmp @commit_bonus_oam

bonus_tile_a:  .byte $56, $58, $59, $5A, $5B, $5C, $5F, $5F, $5F

bonus_tile_b:  .byte $57, $57, $57, $57, $57, $57, $60, $60, $60

; Emits two dizzy-star OAM sprites via zp_star_dx/rise/tile above the player, then resumes actor emission.
emit_dizzy_stars_oam:
    ldy zp_oam_cursor
    beq @commit_shadow_oam
    ldx #$01
@shadow_sprite_loop:
    lda zp_cursor_y
    sec
    sbc zp_star_rise,x
    sta ram_oam,y
    lda zp_star_tile,x
    sta ram_oam_tile,y
    lda zp_oam_attr
    sta ram_oam_attr,y
    lda zp_star_dx,x
    clc
    adc zp_cursor_x
    sta ram_oam_x,y
    iny
    iny
    iny
    iny
    beq @commit_shadow_oam
    dex
    bpl @shadow_sprite_loop
@commit_shadow_oam:
    sty zp_oam_cursor
    jmp emit_next_visible_actor

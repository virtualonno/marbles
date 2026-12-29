; Bank 0: Beginner cycle, Intermediate phase and wave contact profiles.

; Advances Beginner surface/aerial phases and every 4th frame queues wave plus blinking $04/$05 rects.
cycle_beginner_rectangles:
    inc zp_surface_phase
    lda zp_surface_phase
    cmp #$30
    bcc @select_wave_frame
    lda #$00
    sta zp_surface_phase
@select_wave_frame:
    lsr a
    lsr a
    lsr a
    tax
    ldy beginner_wave_frames,x
    lda zp_frame_counter
    and #$03
    cmp #$03
    bne waves_update_done
    jsr queue_clipped_rectangle
    inc zp_aerial_phase
    lda zp_aerial_phase
.ifdef VERSION_EU
    asl a
    asl a
    rol a
.else
    lsr a
    lsr a
    lsr a
    lsr a
    lsr a
    lsr a
.endif
    and #$01
    ora #$04
    tay
    jmp queue_clipped_rectangle

beginner_wave_frames:  .byte $00, $01, $02, $03, $02, $01

; Shared RTS exit for Beginner and Intermediate wave update routines.
waves_update_done:
    rts

; Steps 1-2 Intermediate waves (mod 46), applies player lift/forces, queues rect, and patches page 1.
update_intermediate_waves:
    ldx #$01
@strip_player_lift:
    lda ram_z_lo,x
    sta zp_name_key,x
    sec
    sbc zp_player_animation,x
    sta ram_z_lo,x
    lda ram_z_hi,x
    sta zp_input_state,x
    sbc #$00
    sta ram_z_hi,x
    lda zp_player_animation,x
    sta zp_local0 + 4,x
    lda #$00
    sta zp_player_animation,x
    dex
    bpl @strip_player_lift
    lda zp_surface_phase
    bmi waves_update_done
    lda zp_frame_counter
    and #$03
    bne @apply_primary_wave
    inc zp_surface_phase
    lda zp_surface_phase
    cmp #INTERM_WAVE_PHASES
    bcc @apply_primary_wave
    lda #$00
    sta zp_surface_phase
@apply_primary_wave:
    lda zp_surface_phase
    jsr apply_wave_phase
    lda zp_second_wave_enabled
    beq @select_draw_wave
    lda zp_surface_phase
    clc
    adc #INTERM_WAVE_GAP
    cmp #INTERM_WAVE_PHASES
    bcc @apply_second_wave
    sbc #INTERM_WAVE_PHASES
@apply_second_wave:
    jsr apply_wave_phase
@select_draw_wave:
    lda zp_frame_counter
    and #$01
    tax
    beq @compute_wave_rect
    lda zp_second_wave_enabled
    bne @compute_wave_rect
    lda zp_surface_phase
    cmp #INTERM_WAVE_GAP
    bne @use_primary_slot
    sta zp_second_wave_enabled
    lda #$00
    sta zp_surface_phase
    jmp @compute_wave_rect
@use_primary_slot:
    dex
@compute_wave_rect:
    lda zp_surface_phase
    clc
    adc wave_phase_offsets,x
    cmp #INTERM_WAVE_PHASES
    bcc @queue_wave_rect
    sbc #INTERM_WAVE_PHASES
@queue_wave_rect:
    clc
    adc #INTERM_WAVE_RECT_BASE
    tay
    pha
    jsr queue_clipped_rectangle
    pla
    asl a
    tax
    lda #<export_copy_page_one_runs
    ldy #BANK_AUDIO
    jmp bank_call

; Computes wave-front origin/profile for phase A and applies Z-lift, lip eject, and X/Y impulses to players.
; In: A, zp_frame_counter, zp_local0+4, zp_name_key, zp_input_state, zp_player_phase, zp_player_animation
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_arg0+1, zp_local0, zp_local0+2, zp_local0+3
; Clobbers: none
apply_wave_phase:
    tay
    lda #$00
    sta zp_arg0
    lda zp_frame_counter
    and #$03
    sta zp_arg0 + 1
    tya
    ldy #$03
    cmp #$03
    bcc @compute_wave_origin
    tay
    lda zp_arg0 + 1
    sta zp_arg0
    lda #$00
    sta zp_arg0 + 1
    lda #$03
@compute_wave_origin:
    pha
    tya
    asl a
    asl a
    ora zp_arg0
    adc #$24
    sta zp_local0 + 2
    lda #$02
    adc #$00
    sta zp_local0 + 3
    pla
    asl a
    asl a
    ora zp_arg0 + 1
    tay
    lda wave_front_profile,y
    sta zp_local0
    ldx #$01
@check_player_wave:
    lda ram_actor_state,x
    cmp #STATE_PLAYER
    bne @player_outside_band
    lda ram_y_hi,x
    cmp #$02
    bne @player_outside_band
    lda ram_y_lo,x
    cmp #$58
    bcc @player_outside_band
    cmp #$78
    bcc @check_wave_x_span
@player_outside_band:
    jmp @advance_player
@player_outside_x:
    jmp @advance_player
@check_wave_x_span:
    lda ram_x_hi,x
    cmp #$02
    bne @player_outside_x
    lda ram_x_lo,x
    cmp #$D8
    bcs @player_outside_x
    cmp #$28
    bcc @player_outside_x
    inc zp_player_animation,x
    lda zp_name_key,x
    sta ram_z_lo,x
    lda zp_input_state,x
    sta ram_z_hi,x
    lda ram_x_lo,x
    sec
    sbc zp_local0 + 2
    tay
    lda ram_x_hi,x
    sbc zp_local0 + 3
    bcc @player_outside_band
    bne @player_outside_band
    cpy #$20
    bcs @player_outside_band
    lda ram_y_lo,x
    cmp #$77
    bne @sample_wave_height
    lda ram_x_lo,x
    cmp #$56
    bcc @sample_wave_height
    cmp #$6A
    bcc @test_gutter_eject
    cmp #$B6
    bcc @sample_wave_height
    cmp #$CA
    bcs @sample_wave_height
@test_gutter_eject:
    lda zp_local0 + 4,x
    bne @sample_wave_height
    lda wave_heights,y
    cmp #$02
    bcs @eject_from_lip
@sample_wave_height:
    lda wave_heights,y
    bpl @apply_wave_profile
    cpy #$11
    bcc @nudge_crest_left
    lda #$00
    inc ram_x_lo,x
    bne @set_crest_dir
    inc ram_x_hi,x
    jmp @set_crest_dir
@nudge_crest_left:
    lda ram_x_lo,x
    bne @dec_crest_x_lo
    dec ram_x_hi,x
@dec_crest_x_lo:
    dec ram_x_lo,x
    lda #$01
@set_crest_dir:
    sta ram_x_subtract,x
    lda #$17
    sec
    sbc zp_local0
    jmp @apply_wave_lift
@apply_wave_profile:
    sec
    sbc zp_local0
    bcc @restore_base_z
@apply_wave_lift:
    sta zp_player_animation,x
    asl a
    asl a
    cpy #$10
    bcc @push_wave_back
    jsr accelerate_positive_x
    jmp @apply_wave_y_drag
@eject_from_lip:
    lda #$78
    sta ram_y_lo,x
    lda #$00
    sta ram_y_subtract,x
    lda #$20
    jsr accelerate_positive_y
    jmp @apply_wave_y_drag
@push_wave_back:
    jsr accelerate_negative_x
@apply_wave_y_drag:
    lda #$03
    jsr accelerate_negative_y
@restore_base_z:
    lda zp_name_key,x
    sta ram_z_lo,x
    lda zp_input_state,x
    sta ram_z_hi,x
@advance_player:
    dex
    bmi @wave_phase_done
    jmp @check_player_wave
@wave_phase_done:
    rts

wave_phase_offsets:  .byte $00, INTERM_WAVE_GAP

wave_front_profile:  .byte $0C, $0B, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $00, $00, $00, $00

wave_heights:  .byte $01, $01, $01, $02, $03, $04, $06, $07, $09, $0B, $0E, $10, $13, $14, $16, $FF
    .byte $FF, $FF, $FF, $17, $16, $13, $0F, $0A, $06, $03, $02, $01, $01, $00, $01, $01

; Bank 3: Shared CHR/driver bytes, request queue, song setup, slot tick and command handlers.

; Data/code overlap: ppu_block_01 (235 B) streams continuously across ppu_block_05 (286 B)
; into the first 29 bytes of audio_poll_request (550 B total -> PPU $130C).
ppu_block_01:
    chr_zero 5
    chr_lit $02, $0E, $3E
    chr_zero 5
    chr_lit $02, $0E, $3E
    chr_zero 13
    chr_lit $C0, $F0, $FC, $FC, $F0, $C0
    chr_zero 5
    chr_lit $FC, $F0, $C0
    chr_zero 5
    chr_lit $FE, $FE, $FE, $FE, $FE, $FC, $F0, $C0, $FE, $3E, $0E, $02, $02, $0C, $30, $C0
    chr_lit $03, $0F, $3F
    chr_ones 2
    chr_lit $3F, $0F, $03, $03, $0F, $3C
    chr_ones 2
    chr_lit $3C, $0F, $03
    chr_zero 8
    chr_lit $FE, $FE, $FE, $FE, $FE, $FE, $F0
    chr_zero 1
    chr_lit $06, $06, $0E, $1E, $1E, $3E, $7E, $7E, $06, $06, $0E, $1E, $1E, $3E, $7E, $7E
    chr_zero 9
    chr_lit $C0, $F0, $FC, $FC, $F0, $C0
    chr_zero 2
    chr_lit $02, $0E, $3E, $FE, $FE, $FE, $FE
    chr_zero 1
    chr_lit $02, $0E, $3E, $FE, $FE, $FE, $FE
    chr_zero 5
    chr_lit $03, $0F, $3F
    chr_zero 7
    chr_lit $0C
    chr_zero 1
    chr_lit $03, $0F, $3F
    chr_ones 4
    chr_zero 2
    chr_lit $03
    chr_zero 1
    chr_lit $01, $7F, $18, $30, $03, $0F, $3F
    chr_ones 2
    chr_lit $3F, $0F, $03, $03, $0C, $30, $C0, $C0, $30, $0C, $03
    chr_zero 9
    chr_lit $C0, $F0, $FC, $FE, $FE, $FE, $FE
    chr_zero 5
    chr_lit $80, $C0, $E0
    chr_zero 8
    chr_lit $03, $0F, $3F
    chr_ones 2
    chr_lit $3F, $0F, $03, $03, $0F, $3C, $FC, $FC, $3C, $0F, $03, $F7, $F7, $EF, $DF, $DC
    chr_lit $B0, $40
    chr_zero 9
    chr_lit $F0, $F8, $FC, $FE, $FE, $FD, $FB, $F7
    chr_zero 8
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FC, $F0, $C0
    chr_zero 1
    chr_lit $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE

ppu_block_05:
    chr_lit $40, $A0, $60, $61, $61, $61, $71, $7D
    chr_zero 1
    chr_lit $5C, $3E, $3F, $3F, $3F, $3F, $3F
    chr_zero 2
    chr_lit $C0, $C0, $C0, $C0, $C0, $40
    chr_zero 2
    chr_lit $C0, $F8, $FC, $FE, $FE, $FC, $7F, $7F, $7E, $7E, $66, $62, $60, $60, $3F, $3F
    chr_lit $3F, $3F, $27, $23, $21, $21, $38, $38, $3C, $3C, $3C, $0E, $06, $02, $FC, $FC
    chr_lit $FC, $FC, $FC, $0E, $06, $02, $60, $60, $60, $60, $60, $60, $60, $60, $20, $20
    chr_lit $20, $20, $20, $20, $20, $20, $40, $A0, $60, $61, $61, $61, $61, $61
    chr_zero 1
    chr_lit $40, $30, $3F, $3F, $3F, $3F, $3F
    chr_zero 3
    chr_lit $80, $C0, $E0, $E0, $E0
    chr_zero 3
    chr_lit $80, $C0, $E0, $E0, $E0, $71, $7E, $7E, $7E, $7E, $6E, $60, $60, $3F, $3F, $3F
    chr_lit $3F, $3F, $2F, $20, $20, $E0, $E0, $20
    chr_zero 2
    chr_lit $10, $10, $18, $F0, $F8, $FC, $FC, $FC, $FC, $FC, $7C, $1C, $1C, $1C, $0C, $04
    chr_zero 3
    chr_lit $3C, $3C, $1C, $0C, $04
    chr_zero 3
    chr_lit $40, $A0, $60, $60, $60, $61, $61, $61
    chr_zero 1
    chr_lit $40, $20, $30, $38, $3F, $3F, $3F, $E0, $F0, $F0, $F0, $F0, $70, $10
    chr_zero 1
    chr_lit $E0, $F0, $F8, $F8, $FC, $FC, $FC, $FC, $61, $70, $7E, $7E, $7E, $7E, $6E, $60
    chr_lit $3F, $3F, $3F, $3F, $3F, $3F, $2E, $20, $08, $08, $0C, $0E, $0E, $0E, $06, $02
    chr_lit $FE, $FE, $3E, $1E, $1E, $0E, $06, $02, $40, $A0, $60, $60, $60, $62, $63, $73
    chr_zero 1
    chr_lit $40, $38, $38, $3C, $3E, $3F, $3F
    chr_zero 3
    chr_lit $E0, $E0, $E0, $E0, $E6
    chr_zero 2
    chr_lit $0C, $FE, $FE, $FE, $FE, $FE, $7B, $7F, $7D, $7C, $6C, $64, $64, $60, $3F, $3F
    chr_lit $3F, $3F, $2F, $27, $27, $23, $7E, $1E, $1E, $1E, $02
    chr_zero 3
    chr_lit $FE, $FE, $FE, $FE, $C2
    chr_zero 3
    .assert ppu_block_05 - ppu_block_01 = 235, error, "ppu_block_01 prefix must be 235 B directly before ppu_block_05"
    .assert audio_poll_request - ppu_block_05 = 286, error, "ppu_block_05 must be 286 B directly before audio_poll_request"
    .assert (audio_poll_request + 29) - ppu_block_01 = 550, error, "ppu_block_01 consumes 550 source bytes including 29 B of audio_poll_request"

; Polls one of four ZP sound request slots (zp_frame_counter & 3) and routes nonzero SFX IDs.
; In: zp_frame_counter, zp_sound_requests
; Out: A, X, Z, N
; Clobbers: Y, C, zp_audio_param
audio_poll_request:
    lda zp_frame_counter
    and #$03
    tax
    lda zp_sound_requests,x
    beq @no_request
    sta zp_audio_param
    lda #$00
    sta zp_sound_requests,x
    dex
    bmi @route_ch0
    dex
    bmi @route_ch1
    dex
    bmi @route_ch2
    jmp audio_queue_sfx_ch3
@no_request:
    rts
@route_ch0:
    jmp audio_queue_sfx_ch0
@route_ch1:
    jmp audio_queue_sfx_ch1
@route_ch2:
    jmp audio_queue_sfx_ch2

song_dividers:  .byte 1, 2, 3, 3, 3, 3, 3, 3, 2, 2, 2

; Initializes all four music voices from song_channels[zp_track_index] and sets song tempo divider.
; In: zp_track_index
; Out: A, X, Y, C, Z, N, V, zp_track_index, zp_audio_phase, zp_audio_period, zp_audio_stream, zp_audio_stream+1, zp_audio_vector, zp_audio_vector+1
; Clobbers: none
audio_init_track:
    lda #$00
    sta zp_audio_phase
    ldy zp_track_index
    lda song_dividers,y
    sta zp_audio_period
    lda #<song_channels
    sta zp_audio_vector
    tya
    lsr a
    lsr a
    lsr a
    lsr a
    lsr a
    clc
    adc #>song_channels
    sta zp_audio_vector + 1
    tya
    asl a
    asl a
    asl a
    sta zp_track_index
    ldx #$00
@init_music_voice:
    lda #VOICE_MUSIC_INIT
    sta ram_audio_slots,x
    lda #ENV_OFF
    sta ram_audio_vibrato,x
    sta ram_bend_reload,x
    sta ram_level_mode,x
    ldy zp_track_index
    lda (zp_audio_vector),y
    sta zp_audio_stream
    iny
    lda (zp_audio_vector),y
    dey
    sta zp_audio_stream + 1
    lda #$01
    sta ram_audio_timer,x
    ldy #$00
    lda (zp_audio_stream),y
    jsr initialize_audio_slot_header
    ldy zp_track_index
    iny
    iny
    sty zp_track_index
    inx
    inx
    inx
    inx
    cpx #AUDIO_FX_BIAS
    bcc @init_music_voice
    rts

; Selects SFX slot $10 (Pulse 1) and falls through to audio_enqueue_sfx_slot.
; In: zp_audio_param
; Out: A, Y, C, Z, N
; Clobbers: none
audio_queue_sfx_ch0:
    ldy #SFX_SLOT_SQ1

; Queues SFX ID zp_audio_param into ram_audio_pending_sfx[Y] unless already playing on slot Y.
; In: Y, zp_audio_param
; Out: A, C, Z, N
; Clobbers: none
audio_enqueue_sfx_slot:
    lda zp_audio_param
    cmp ram_audio_slots,y
    beq @already_active
    sta ram_audio_pending_sfx,y
@already_active:
    rts

; Tail-call veneer selecting SFX slot $14 (Pulse 2) for audio_enqueue_sfx_slot.
audio_queue_sfx_ch1:
    ldy #SFX_SLOT_SQ2
    jmp audio_enqueue_sfx_slot

; Tail-call veneer selecting SFX slot $18 (Triangle) for audio_enqueue_sfx_slot.
audio_queue_sfx_ch2:
    ldy #SFX_SLOT_TRI
    jmp audio_enqueue_sfx_slot

; Tail-call veneer selecting SFX slot $1C (Noise) for audio_enqueue_sfx_slot.
audio_queue_sfx_ch3:
    ldy #SFX_SLOT_NOISE
    jmp audio_enqueue_sfx_slot

; Activates SFX ID A on slot X, loading its stream pointer and 3-byte APU/rate header from effect_sources.
; In: A, X
; Out: A, Y, C, Z, N, V, zp_audio_stream, zp_audio_stream+1
; Clobbers: none
load_effect_stream:
    sta ram_audio_slots,x
    and #$FE
    tay
    lda effect_sources,y
    sta zp_audio_stream
    lda effect_sources + 1,y
    sta zp_audio_stream + 1
    ldy #$00
    lda (zp_audio_stream),y
    and #SFX_RATE_MASK
    sta ram_audio_timer,x
    lda (zp_audio_stream),y
    and #$F0
    sta ram_audio_regs,x
    iny
    lda (zp_audio_stream),y
    sta ram_apu_sweep,x
    sta SQ1_SWEEP - AUDIO_FX_BIAS,x
    iny
    lda (zp_audio_stream),y
    sta ram_apu_period_hi,x
    jmp audio_commit_header_stream

; Parses a music voice's 3-byte header into APU shadows and SQ1_SWEEP[X], then commits the stream PC.
; In: A, X, Y, zp_audio_stream, zp_audio_stream+1
; Out: A, Y, C, Z, N, V
; Clobbers: none
initialize_audio_slot_header:
    sta ram_audio_regs,x
    and #LEVEL_MASK
    sta ram_audio_level,x
    iny
    lda (zp_audio_stream),y
    sta ram_apu_sweep,x
    sta SQ1_SWEEP,x
    iny
    lda (zp_audio_stream),y
    sta ram_apu_period_hi,x

; Stores zp_audio_stream + Y + 1 into ram_audio_pc[X] and resets duration mode to DURATION_EXPLICIT.
audio_commit_header_stream:
    iny
    tya
    clc
    adc zp_audio_stream
    sta ram_audio_pc_lo,x
    lda zp_audio_stream + 1
    adc #$00
    sta ram_audio_pc_hi,x
    lda #DURATION_EXPLICIT
    sta ram_audio_cmd,x
    rts

; Branch trampoline skipping modulator updates to audio_branch_next_slot when no modulation is active.
audio_skip_modulators_to_next:
    jmp audio_branch_next_slot

; Steps pitch bend, vibrato, and volume fade/tremolo for music slot X and refreshes unmasked APU registers.
audio_update_modulators:
    lda ram_apu_period_hi,x
    sta zp_audio_vector
    lda ram_audio_vibrato,x
    ora ram_bend_reload,x
    ora ram_level_mode,x
    beq audio_skip_modulators_to_next
    lda ram_bend_reload,x
    beq @update_vibrato
    lda ram_bend_delay,x
    beq @step_bend_interval
    dec ram_bend_delay,x
    jmp @update_vibrato
@step_bend_interval:
    dec ram_bend_clock,x
    bne @update_vibrato
    lda ram_bend_reload,x
    sta ram_bend_clock,x
    lda ram_audio_bend,x
    beq @update_vibrato
    dec ram_audio_bend,x
    lda #$FF
    sta zp_audio_vector + 1
    lda ram_bend_invert_left,x
    beq @use_raw_bend_delta
    dec ram_bend_invert_left,x
    lda ram_bend_delta,x
    sec
    sbc #$01
    eor #$FF
    jmp @apply_bend_sign
@use_raw_bend_delta:
    lda ram_bend_delta,x
@apply_bend_sign:
    bmi @add_bend_delta
    inc zp_audio_vector + 1
@add_bend_delta:
    clc
    adc ram_apu_period_lo,x
    sta ram_apu_period_lo,x
    lda ram_apu_period_hi,x
    adc zp_audio_vector + 1
    sta ram_apu_period_hi,x
@update_vibrato:
    lda ram_audio_vibrato,x
    beq @update_volume_mod
    dec ram_vib_clock,x
    bne @update_volume_mod
    lda ram_vib_reload,x
    sta ram_vib_clock,x
    lda ram_apu_period_hi,x
    and #PERIOD_HI_MASK
    ora ram_apu_period_lo,x
    beq @update_volume_mod
    lda ram_audio_mod,x
    bmi @add_neg_vibrato
    clc
    adc ram_apu_period_lo,x
    sta ram_apu_period_lo,x
    lda ram_apu_period_hi,x
    adc #$00
    jmp @store_vibrato_hi
@add_neg_vibrato:
    clc
    adc ram_apu_period_lo,x
    sta ram_apu_period_lo,x
    lda ram_apu_period_hi,x
    adc #$FF
@store_vibrato_hi:
    sta ram_apu_period_hi,x
    dec ram_vib_half_left,x
    bne @update_volume_mod
    lda ram_audio_vibrato,x
    sta ram_vib_half_left,x
    dec ram_audio_mod,x
    lda ram_audio_mod,x
    eor #$FF
    sta ram_audio_mod,x
@update_volume_mod:
    lda ram_level_mode,x
    beq @write_modulated_apu
    cmp #ENV_TREMOLO
    beq @step_volume_interval
    lda ram_audio_level_param,x
    cmp #$01
    beq @step_volume_interval
    dec ram_audio_level_param,x
    bne @write_modulated_apu
@step_volume_interval:
    dec ram_level_clock,x
    bne @write_modulated_apu
    lda ram_level_reload,x
    sta ram_level_clock,x
    lda ram_level_mode,x
    cmp #ENV_FADE
    beq @step_volume_fade
    lda ram_audio_envelope,x
    clc
    adc ram_audio_level,x
    sta zp_audio_vector + 1
    and #APU_VOL_CONSTANT
    beq @step_tremolo_half
    lda zp_audio_vector + 1
    sta ram_audio_level,x
@step_tremolo_half:
    dec ram_tremolo_left,x
    bne @write_modulated_apu
    lda ram_audio_level_param,x
    sta ram_tremolo_left,x
    dec ram_audio_envelope,x
    lda ram_audio_envelope,x
    eor #$FF
    sta ram_audio_envelope,x
    jmp @write_modulated_apu
@step_volume_fade:
    lda ram_audio_level,x
    cmp ram_audio_envelope,x
    bcs @dec_fade_level
    inc ram_audio_level,x
    bcc @check_fade_target
@dec_fade_level:
    dec ram_audio_level,x
@check_fade_target:
    lda ram_audio_level,x
    eor ram_audio_envelope,x
    and #APU_VOL_MASK
    bne @write_modulated_apu
    sta ram_level_mode,x
@write_modulated_apu:
.ifdef VERSION_US
    lda ram_race_music_gate
    beq audio_branch_next_slot
.endif
    lda ram_audio_slots + AUDIO_FX_BIAS,x
    bne audio_branch_next_slot
    lda ram_apu_period_lo,x
    sta SQ1_LO,x
    lda ram_audio_regs,x
    and #APU_DUTY_HALT_MASK
    ora ram_audio_level,x
    sta SQ1_VOL,x
    lda ram_apu_period_hi,x
    cmp zp_audio_vector
    beq audio_branch_next_slot
    sta SQ1_HI,x

; Branch trampoline advancing from music/modulator handling to audio_advance_slot.
audio_branch_next_slot:
    jmp audio_advance_slot

; Branch trampoline routing non-beat music frames to audio_update_modulators.
audio_branch_modulators:
    jmp audio_update_modulators

; Ticks music slot X on beat frames (or runs modulators off-beat) and loads its stream PC on timer expiry.
audio_tick_music_slot:
    lda zp_audio_phase
    bne audio_branch_modulators
    dec ram_audio_timer,x
    bne audio_branch_next_slot
    lda ram_audio_pc_lo,x
    sta zp_audio_stream
    lda ram_audio_pc_hi,x
    sta zp_audio_stream + 1
    ldy #$00

; Decodes next music bytecode event: dispatches <$80 commands or writes >=$80 note periods to shadows/APU.
audio_fetch_music_event:
    lda (zp_audio_stream),y
    bmi @decode_music_note
    jmp audio_dispatch_command
@decode_music_note:
    asl a
    sty zp_audio_param
    tay
    lda ram_audio_slots + AUDIO_FX_BIAS,x
    beq @write_note_to_apu
.ifdef VERSION_US
    lda ram_race_music_gate
    beq @write_note_to_apu
.endif
    lda note_periods,y
    sta ram_apu_period_lo,x
    lda ram_apu_period_hi,x
    and #LENGTH_MASK
    ora note_periods + 1,y
    sta ram_apu_period_hi,x
    jmp @finish_music_note
@write_note_to_apu:
    lda ram_audio_vibrato,x
    lsr a
    bne @store_vib_half
    lda #$01
@store_vib_half:
    sta ram_vib_half_left,x
.ifdef VERSION_US
    lda ram_race_music_gate
    beq @finish_music_note
.endif
    lda ram_audio_regs,x
    and #APU_DUTY_HALT_MASK
    ora ram_audio_level,x
    sta SQ1_VOL,x
    lda ram_apu_sweep,x
    sta SQ1_SWEEP,x
    lda note_periods,y
    sta ram_apu_period_lo,x
    sta SQ1_LO,x
    lda ram_apu_period_hi,x
    and #LENGTH_MASK
    ora note_periods + 1,y
    sta ram_apu_period_hi,x
    sta SQ1_HI,x
@finish_music_note:
    ldy zp_audio_param

; Loads short or explicit note duration into ram_audio_timer[X] and advances the stream pointer.
audio_load_note_duration:
    lda ram_audio_cmd,x
    bpl @store_duration
    iny
    lda (zp_audio_stream),y
@store_duration:
    sta ram_audio_timer,x
    jmp audio_step_stream_ptr

; Branch trampoline routing active music voices (bit 7 set) to audio_tick_music_slot.
audio_branch_music_slot:
    jmp audio_tick_music_slot

; Polls SFX mailbox and advances the music/SFX sequencer (with PAL 51/256 cadence compensation on EU).
; In: zp_frame_counter, zp_track_index, zp_audio_phase, zp_audio_period, zp_tempo_fraction, zp_tempo_increment, zp_sound_requests
; Out: none
; Clobbers: A, X, Y, C, Z, N, V, zp_audio_phase, zp_audio_stream, zp_audio_stream+1, zp_audio_param, zp_audio_vector, zp_audio_vector+1, zp_tempo_fraction
audio_tick:
    jsr audio_poll_request
.ifdef VERSION_EU
    jsr audio_step_slots
    lda ram_pal_audio_phase
    clc
    adc #PAL_AUDIO_PHASE_STEP
    sta ram_pal_audio_phase
    bcs audio_step_slots
    rts
.endif

; Steps the music beat divider (fractional accumulator for Silly, mod period otherwise) and walks 8 slots.
; In: zp_track_index, zp_audio_phase, zp_audio_period, zp_tempo_fraction, zp_tempo_increment
; Out: none
; Clobbers: A, X, Y, C, Z, N, V, zp_audio_phase, zp_audio_stream, zp_audio_stream+1, zp_audio_param, zp_audio_vector, zp_audio_vector+1, zp_tempo_fraction
audio_step_slots:
    lda zp_track_index
    cmp #SILLY_ROW_END
    bne @step_standard_divider
    lda zp_tempo_increment
    clc
    adc zp_tempo_fraction
    sta zp_tempo_fraction
    lda #$00
    adc #$00
    eor #$01
    jmp @store_audio_phase
@step_standard_divider:
    inc zp_audio_phase
    lda zp_audio_phase
    cmp zp_audio_period
    bcc @begin_slot_walk
    lda #$00
@store_audio_phase:
    sta zp_audio_phase
@begin_slot_walk:
    ldx #$00

; Starts any pending SFX on slot X, dispatches music voices, or ticks an active SFX divider and loads its PC.
audio_process_slot:
    lda ram_audio_pending_sfx,x
    beq @check_slot_active
    jsr load_effect_stream
    lda #$00
    sta ram_audio_pending_sfx,x
@check_slot_active:
    lda ram_audio_slots,x
    bmi audio_branch_music_slot
    bne @tick_effect_slot
@skip_idle_slot:
    jmp audio_advance_slot
@tick_effect_slot:
    lda ram_audio_timer,x
    sec
    sbc #$10
    sta ram_audio_timer,x
    bcs @skip_idle_slot
    asl a
    asl a
    asl a
    asl a
    sta zp_audio_param
    lda ram_audio_timer,x
    and #SFX_RATE_MASK
    ora zp_audio_param
    sta ram_audio_timer,x
    lda ram_audio_pc_lo,x
    sta zp_audio_stream
    lda ram_audio_pc_hi,x
    sta zp_audio_stream + 1
    ldy ram_audio_fx_cursor,x

; Decodes next SFX event: $00 ends/mutes, <$10 runs commands, >=$10 writes volume and 11-bit period to APU.
audio_fetch_effect_event:
    lda (zp_audio_stream),y
    bne @decode_effect_byte
    sta ram_audio_slots,x
    lda #APU_VOL_CONSTANT
    sta SQ1_VOL - AUDIO_FX_BIAS,x
    jmp audio_advance_slot
@decode_effect_byte:
    cmp #$10
    bcc audio_dispatch_command
    lsr a
    lsr a
    lsr a
    lsr a
    sta zp_audio_param
    lda ram_audio_regs,x
    and #$F0
    ora zp_audio_param
    sta ram_audio_regs,x
    sta SQ1_VOL - AUDIO_FX_BIAS,x
    lda (zp_audio_stream),y
    and #PERIOD_HI_MASK
    sta zp_audio_param
    lda ram_apu_period_hi,x
    and #PERIOD_HI_MASK
    cmp zp_audio_param
    beq @write_effect_lo
    lda ram_apu_period_hi,x
    and #LENGTH_MASK
    ora zp_audio_param
    sta ram_apu_period_hi,x
    txa
    sec
    sbc #AUDIO_FX_BIAS
    tax
    lda ram_fx_period_hi,x
    sta SQ1_HI,x
    txa
    clc
    adc #AUDIO_FX_BIAS
    tax
@write_effect_lo:
    iny
    lda (zp_audio_stream),y
    sta ram_apu_period_lo,x
    sta SQ1_LO - AUDIO_FX_BIAS,x

; Increments stream offset Y by one byte and falls through to audio_save_stream_ptr.
audio_step_stream_ptr:
    iny

; Commits zp_audio_stream + Y back to ram_audio_pc_lo/hi[X] and falls through to advance slot.
audio_save_stream_ptr:
    tya
    clc
    adc zp_audio_stream
    sta ram_audio_pc_lo,x
    lda zp_audio_stream + 1
    adc #$00
    sta ram_audio_pc_hi,x

; Advances slot index X by 4 bytes (VOICE_STRIDE) and loops through all 8 music/SFX voices.
audio_advance_slot:
    inx
    inx
    inx
    inx
    cpx #AUDIO_SLOTS_END
    bcs @voices_complete
    jmp audio_process_slot
@voices_complete:
    rts

; Opcode $00 (SEQ_END): stops voice slot X, mutes SQ1_VOL[X] with $10, and advances to next slot.
audio_end_slot:
    lda #$00
    sta ram_audio_slots,x
    lda #APU_VOL_CONSTANT
    sta SQ1_VOL,x
    jmp audio_advance_slot

; Opcode $02 (SEQ_FX_EVEN): clears bit 0 of ram_audio_slots[X] and resumes fetching SFX events.
audio_clear_effect_low_bit:
    lda ram_audio_slots,x
    and #$FE
    sta ram_audio_slots,x
    iny
    jmp audio_fetch_effect_event

; Dispatches sequencer opcode A ($00..$12) via sequence_handlers word table while preserving slot X.
audio_dispatch_command:
    stx zp_audio_param
    asl a
    tax
    lda sequence_handlers,x
    sta zp_audio_vector
    lda sequence_handlers + 1,x
    sta zp_audio_vector + 1
    ldx zp_audio_param
    jmp (zp_audio_vector)

sequence_handlers:  .word audio_end_slot, audio_jump_stream, audio_clear_effect_low_bit, audio_yield
    .word audio_set_patch, audio_repeat_call, audio_repeat_or_return, audio_set_short_duration
    .word audio_use_explicit_duration, audio_write_apu_preset, audio_set_vibrato, audio_disable_vibrato
    .word audio_pitch_bend_three, audio_pitch_bend_nine, audio_set_volume, audio_start_fade
    .word audio_start_tremolo, audio_disable_level_modulation, audio_accelerate_tempo
    .assert (* - sequence_handlers) / 2 = AUDIO_COMMAND_COUNT, error, "audio command table size"

; Opcode $12 (SEQ_ACCELERATE): raises zp_tempo_increment by TEMPO_STEP (wrapping to $66) and continues.
audio_accelerate_tempo:
    lda zp_tempo_increment
    clc
    adc #TEMPO_STEP
    bcc @commit_tempo_step
    lda #TEMPO_WRAP
@commit_tempo_step:
    sta zp_tempo_increment
    iny
    jmp audio_fetch_music_event

; Opcode $03 (SEQ_YIELD): advances past opcode, saves stream PC, and yields until next tick.
audio_yield:
    iny
    jmp audio_save_stream_ptr

; Opcode $09 (SEQ_APU_PRESET): loads 4 bytes from apu_presets into APU shadows/regs, then loads duration.
audio_write_apu_preset:
    iny
    lda (zp_audio_stream),y
    sty zp_audio_param
    tay
    lda apu_presets,y
    sta ram_audio_regs,x
    sta SQ1_VOL,x
    lda apu_presets + 1,y
    sta ram_apu_sweep,x
    sta SQ1_SWEEP,x
    lda apu_presets + 2,y
    sta ram_apu_period_lo,x
    sta SQ1_LO,x
    lda apu_presets + 3,y
    sta ram_apu_period_hi,x
    sta SQ1_HI,x
    ldy zp_audio_param
    jmp audio_load_note_duration

; Four VoiceRegs presets indexed by unused opcode $09 (SEQ_APU_PRESET): vol_ctrl, sweep, period_lo, period_hi_length.
.macro apu_preset vol_ctrl, sweep, period_lo, period_hi_len
    .byte vol_ctrl, sweep, period_lo, period_hi_len
.endmacro

apu_presets:
    apu_preset $00, $00, $02, $A8
    apu_preset $03, $00, $0B, $08
    apu_preset $03, $00, $02, $A8
    apu_preset $0F, $00, $0F, $18

; Opcode $08 (SEQ_LONG_NOTES): enables per-note explicit duration bytes (DURATION_EXPLICIT) on slot X.
audio_use_explicit_duration:
    lda #DURATION_EXPLICIT
    sta ram_audio_cmd,x
    iny
    jmp audio_fetch_music_event

; Opcode $07 (SEQ_SHORT_NOTES): stores fixed note duration byte into ram_audio_cmd[X] and continues.
audio_set_short_duration:
    iny
    lda (zp_audio_stream),y
    sta ram_audio_cmd,x
    iny
    jmp audio_fetch_music_event

; Opcode $04 (SEQ_PATCH): updates duty/volume, sweep, and period-hi shadows from 3 inline stream bytes.
audio_set_patch:
    iny
    lda (zp_audio_stream),y
    sta ram_audio_regs,x
    and #LEVEL_MASK
    sta ram_audio_level,x
    iny
    lda (zp_audio_stream),y
    sta ram_apu_sweep,x
    iny
    lda (zp_audio_stream),y
    sta ram_apu_period_hi,x
    iny
    jmp audio_fetch_music_event

; Opcode $01 (SEQ_JUMP): reloads zp_audio_stream from inline 16-bit target address and resets Y = 0.
audio_jump_stream:
    iny
    lda (zp_audio_stream),y
    sta zp_audio_param
    iny
    lda (zp_audio_stream),y
    sta zp_audio_stream + 1
    lda zp_audio_param
    sta zp_audio_stream
    ldy #$00
    jmp audio_fetch_music_event

; Opcode $05 (SEQ_REPEAT_CALL): saves repeat count and return PC, then enters inline 16-bit phrase target.
audio_repeat_call:
    iny
    lda (zp_audio_stream),y
    sta ram_audio_repeats,x
    iny
    tya
    clc
    adc #$02
    adc zp_audio_stream
    sta ram_audio_return,x
    lda zp_audio_stream + 1
    adc #$00
    sta ram_audio_ret_hi,x
    lda (zp_audio_stream),y
    sta zp_audio_param
    iny
    lda (zp_audio_stream),y
    sta zp_audio_stream + 1
    lda zp_audio_param
    sta zp_audio_stream
    sta ram_audio_phrase_lo,x
    ldy #$00
    jmp audio_fetch_music_event

; Opcode $06 (SEQ_NEXT_RETURN): decrements repeat count and rewinds to phrase start or pops return PC.
audio_repeat_or_return:
    lda ram_audio_phrase_lo,x
    sec
    sbc zp_audio_stream
    clc
    adc zp_audio_stream
    sta zp_audio_stream
    lda zp_audio_stream + 1
    sbc #$00
    sta zp_audio_stream + 1
    ldy #$00
    dec ram_audio_repeats,x
    bne @resume_phrase
    lda ram_audio_return,x
    sta zp_audio_stream
    lda ram_audio_ret_hi,x
    sta zp_audio_stream + 1
@resume_phrase:
    jmp audio_fetch_music_event

; Opcode $0A (SEQ_VIBRATO): configures vibrato extent, step interval (+1), and negated period delta.
audio_set_vibrato:
    iny
    lda (zp_audio_stream),y
    sta ram_audio_vibrato,x
    lsr a
    sta ram_vib_half_left,x
    iny
    lda (zp_audio_stream),y
    clc
    adc #$01
    sta ram_vib_reload,x
    sta ram_vib_clock,x
    iny
    lda (zp_audio_stream),y
    sec
    sbc #$01
    eor #$FF
    sta ram_audio_mod,x
    iny
    jmp audio_fetch_music_event

; Opcode $0B (SEQ_VIBRATO_OFF): clears ram_audio_vibrato[X] to disable vibrato and continues.
audio_disable_vibrato:
    lda #$00
    sta ram_audio_vibrato,x
    iny
    jmp audio_fetch_music_event

; Opcode $0D (SEQ_BEND_9): initializes 2-step pitch bend with delta -9 ($F7) via audio_commit_pitch_bend.
audio_pitch_bend_nine:
    jsr audio_initialize_bend
    lda #$F7
    jmp audio_commit_pitch_bend

; Opcode $0C (SEQ_BEND_3): initializes 2-step pitch bend with delta -3 ($FD) and falls through to commit.
audio_pitch_bend_three:
    jsr audio_initialize_bend
    lda #$FD

; Stores pitch-bend delta A, sets 2 inverted steps in ram_bend_invert_left[X], and resumes music fetch.
audio_commit_pitch_bend:
    sta ram_bend_delta,x
    lda #$02
    sta ram_bend_invert_left,x
    iny
    jmp audio_fetch_music_event

; Initializes 2-step pitch-bend counters (delay 0, reload/clock 1) for slot X and returns.
; In: X, Y, zp_audio_stream, zp_audio_stream+1
; Out: A, Z, N
; Clobbers: none
audio_initialize_bend:
    lda #$00
    sta ram_bend_delay,x
    lda #$01
    sta ram_bend_reload,x
    sta ram_bend_clock,x
    lda #$02
    sta ram_audio_bend,x
    lda (zp_audio_stream),y
    rts

; Opcode $0E (SEQ_VOLUME): disables level modulation, reads inline volume, and falls through to commit.
audio_set_volume:
    lda #ENV_OFF
    sta ram_level_mode,x
    iny
    lda (zp_audio_stream),y

; Sets constant-volume flag ($10) on level A, writes ram_audio_level[X], and resumes music fetch.
audio_commit_volume:
    ora #APU_VOL_CONSTANT
    sta ram_audio_level,x
    iny
    jmp audio_fetch_music_event

; Opcode $0F (SEQ_FADE): configures linear volume fade delay, interval (+1), and target level on slot X.
audio_start_fade:
    lda #ENV_FADE
    sta ram_level_mode,x
    iny
    lda (zp_audio_stream),y
    clc
    adc #$01
    sta ram_audio_level_param,x
    iny
    lda (zp_audio_stream),y
    clc
    adc #$01
    sta ram_level_reload,x
    sta ram_level_clock,x
    iny
    lda (zp_audio_stream),y
    ora #APU_VOL_CONSTANT
    sta ram_audio_envelope,x

; Reloads ram_audio_level[X] and jumps to audio_commit_volume to enforce constant-volume mode.
audio_reload_volume_for_mod:
    lda ram_audio_level,x
    jmp audio_commit_volume

; Opcode $10 (SEQ_TREMOLO): configures tremolo depth, half-cycle, interval (+1), and step delta on slot X.
audio_start_tremolo:
    lda #ENV_TREMOLO
    sta ram_level_mode,x
    iny
    lda (zp_audio_stream),y
    sta ram_audio_level_param,x
    lsr a
    sta ram_tremolo_left,x
    iny
    lda (zp_audio_stream),y
    clc
    adc #$01
    sta ram_level_reload,x
    sta ram_level_clock,x
    iny
    lda (zp_audio_stream),y
    sta ram_audio_envelope,x
    jmp audio_reload_volume_for_mod

; Opcode $11 (SEQ_MOD_OFF): clears ram_level_mode[X] to disable fade/tremolo and resumes music fetch.
audio_disable_level_modulation:
    lda #ENV_OFF
    sta ram_level_mode,x
    iny
    jmp audio_fetch_music_event

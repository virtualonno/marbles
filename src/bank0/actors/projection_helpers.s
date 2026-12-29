; Bank 0: Other-player contact, transfer records, audio calls and orbit sprites.

; Tests whether player X overlaps the active opponent player (X ^ 1); Carry set on hit.
; In: X, zp_actor_index, zp_contact_mode
; Out: A, Y, C, Z, N
; Clobbers: X, V, zp_arg0, zp_arg0+1, zp_local0+2, zp_local0+4, zp_local0+5, zp_input_state, zp_aux_byte, zp_pad_shift_p1
test_other_player_overlap:
    txa
    eor #$01
    tay
    lda a:zp_in_game,y
    beq @no_overlap
    lda ram_actor_state,y
    cmp #STATE_PLAYER
    beq @test_overlap
    cmp #STATE_TRANSFER_START
    beq @test_overlap
    cmp #STATE_TRANSFER_FINISH
    bne @no_overlap
@test_overlap:
    jsr test_actor_overlap
    ldx zp_actor_index
    rts
@no_overlap:
    clc
    rts

; Eight 8-byte transfer-tube exit records (x_cell, y_cell, z_quarter, x_frac, y_frac, delay, event, checkpoint).
.macro transfer_record x_cell, y_cell, z_q, x_frac, y_frac, delay, evt, ckpt
    .byte x_cell, y_cell, z_q, x_frac, y_frac, delay, evt, ckpt
.endmacro

transfer_offsets:
    .byte 0 * 8, 0 * 8, 3 * 8, 4 * 8, 4 * 8, 6 * 8

transfer_records:
    transfer_record $48, $3E, $3A, $00, $FF, $40, EVENT_SCORE_4000, $0F
    transfer_record $68, $5E, $4A, $FF, $00, $40, EVENT_SCORE_2000, $1A
    transfer_record $68, $5E, $4A, $FF, $00, $40, EVENT_SCORE_2000, $1A
    transfer_record $44, $47, $34, $FF, $00, $40, EVENT_SCORE_2000, $10
    transfer_record $4B, $53, $0E, $FF, $00, $30, EVENT_SCORE_2000, $10
    transfer_record $4A, $4C, $0F, $FF, $00, $30, EVENT_SCORE_2000, $11
    transfer_record $21, $1A, $06, $00, $7F, $30, EVENT_SCORE_2000, $09
    transfer_record $19, $1A, $06, $00, $7F, $30, EVENT_SCORE_2000, $08
    .assert * - transfer_records = 8 * 8, error, "transfer_records table size"

; Calls Bank 3 export_audio_init_track with track ID Y.
call_audio_init:
    sty zp_track_index
    lda #<export_audio_init_track
    ldy #BANK_AUDIO
    jmp bank_call

; Calls Bank 3 export_audio_tick to poll SFX mailboxes and advance the sequencer.
call_audio_tick:
    lda #<export_audio_tick
    ldy #BANK_AUDIO
    jmp bank_call

orbit_sprite_tiles:  .byte $01, $42, $83, $C4, $05, $46, $87, $C8

; Emits OAM sprites for active player orbit points and updates zp_oam_cursor.
; In: zp_frame_counter, zp_oam_cursor, zp_orbit_phase, zp_orbit_phase+1
; Out: X, Z, N, zp_oam_cursor
; Clobbers: A, Y, C, V, zp_arg0, zp_local0+2, zp_input_state, zp_aux_byte
emit_orbit_sprites:
    ldx zp_oam_cursor
    beq @save_oam_cursor
    lda zp_frame_counter
    and #$07
    sta zp_input_state
    lda #$10
    sta zp_aux_byte
    lda #$03
    sta zp_local0 + 2
    lda zp_orbit_phase + 1
    cmp #$80
    bne @try_p1_orbit
    ldy #$17
@emit_orbit_point:
    tya
    clc
    adc zp_input_state
    and #$07
    tay
    lda orbit_sprite_tiles,y
    sta zp_arg0
    tya
    ora zp_aux_byte
    tay
    lda ram_orbit_y,y
    cmp #$D7
    bcs @advance_orbit_point
    sta ram_oam,x
    lda zp_arg0
    and #$01
    ora #$7A
    sta ram_oam_tile,x
    lda zp_arg0
    and #(OAM_FLIP_H | OAM_FLIP_V)
    ora zp_local0 + 2
    sta ram_oam_attr,x
    lda ram_orbit_x,y
    sta ram_oam_x,x
    inx
    inx
    inx
    inx
    beq @save_oam_cursor
@advance_orbit_point:
    dey
    bmi @save_oam_cursor
    cpy #$0F
    bne @emit_orbit_point
@try_p1_orbit:
    dec zp_local0 + 2
    lda zp_orbit_phase
    cmp #$80
    bne @save_oam_cursor
    lda #$00
    sta zp_aux_byte
    ldy #$07
    bne @emit_orbit_point
@save_oam_cursor:
    stx zp_oam_cursor
    rts

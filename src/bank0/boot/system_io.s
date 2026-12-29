; Bank 0: Controller reads, RAM/NT clearing, RNG, render/NMI and screen calls.

; Strobes JOY1/JOY2, reads 8 buttons each into zp_p1/p2_held, and computes rising-edge zp_p1/p2_pressed.
; In: zp_p1_held, zp_p2_held, zp_pad_shift_p1, zp_pad_shift_p2
; Out: A, X, C, Z, N, zp_p1_held, zp_p1_pressed, zp_p2_held, zp_p2_pressed, zp_pad_shift_p1, zp_pad_shift_p2
; Clobbers: none
poll_joypads:
    ldx #$01
    stx JOY1
    dex
    stx JOY1
    ldx #$08
@shift_button_bit:
    lda JOY1
    and #$03
    cmp #$01
    rol zp_pad_shift_p1
    lda JOY2
    and #$03
    cmp #$01
    rol zp_pad_shift_p2
    dex
    bne @shift_button_bit
    lda zp_pad_shift_p1
    tax
    eor zp_p1_held
    stx zp_p1_held
    and zp_pad_shift_p1
    sta zp_p1_pressed
    lda zp_pad_shift_p2
    tax
    eor zp_p2_held
    stx zp_p2_held
    and zp_pad_shift_p2
    sta zp_p2_pressed
    rts

; Clears WRAM pages $0300..$07FF (preserving $0600..$066E) and zero page $14..$FF (preserving zp_control_type).
; In: none
; Out: A, X, C, Z, N
; Clobbers: none
clear_game_ram:
    lda #$00
    tax
@clear_ram_page:
    sta ram_hud_tile,x
    sta ram_actor_phase,x
    sta ram_audio_cmd,x
    cpx #$6F
    bcc @clear_kernel_page
    sta ram_player_names,x
@clear_kernel_page:
    sta ram_pattern_kernel,x
    inx
    bne @clear_ram_page
    ldx #$14
@clear_zp_byte:
    cpx #zp_control_type
    bcc @zero_zp_slot
    cpx #zp_control_type + 2
    bcc @advance_zp_slot
@zero_zp_slot:
    sta zp_bank_shadow,x
@advance_zp_slot:
    inx
    bne @clear_zp_byte
    rts
.ifdef VERSION_US
; Calls Bank 3 export_upload_ppu_block to upload CHR block descriptor X (US location).
call_ppu_block:
    lda #<export_upload_ppu_block
    ldy #BANK_AUDIO
    jmp bank_call
.endif

; Clears both AxROM nametable pages and hides all 64 OAM sprites.
; In: none
; Out: A, X, Y, Z, N, zp_scroll_x, zp_scroll_y
; Clobbers: C
clear_nametables:
    lda #AXROM_PAGE_BIT
    jsr clear_selected_nametable
    jsr hide_all_sprites
    lda #$00

; Clears the AxROM nametable selected by A (bit 4) and resets scroll shadows to zero.
; In: A
; Out: A, X, Y, Z, N, zp_scroll_x, zp_scroll_y
; Clobbers: none
clear_selected_nametable:
    AXROM_WRITE_A_CLOBBER_Y
    lda PPUSTATUS
    lda #>PPU_NT0
    sta PPUADDR
    lda #$00
    sta PPUADDR
    tay
    ldx #$04
@zero_nt_byte:
    sta PPUDATA
    dey
    bne @zero_nt_byte
    dex
    bne @zero_nt_byte
    stx zp_scroll_x
    stx zp_scroll_y
    rts

; Hides all 64 OAM shadow entries ($0200..$02FC) by setting each sprite's OamEntry::y_pos = OAM_HIDE_Y.
; Deliberately bypasses hide_unused_sprites's Y == 0 early-exit sentinel.
; In: none
; Out: Y, Z, N
; Clobbers: A, C
hide_all_sprites:
    ldy #$00
    beq hide_sprites_from_y

; Hides unused OAM shadow entries from Y..$FC by writing OamEntry::y_pos = OAM_HIDE_Y.
; Precondition: Y is 4-byte aligned (a misaligned cursor never wraps to 0 by +4).
; Sentinel: Y == 0 means the 64-sprite OAM buffer wrapped full and returns immediately.
; In: Y
; Out: C, Z, N
; Clobbers: A, Y
hide_unused_sprites:
    cpy #$00
    beq hide_sprites_done

; Writes OamEntry::y_pos = OAM_HIDE_Y on ram_oam entries from 4-byte-aligned offset Y through $FC.
; In: Y
; Out: A, Y, Z, N
; Clobbers: none
hide_sprites_from_y:
    lda #OAM_HIDE_Y
@hide_oam_entry:
    sta ram_oam,y
    iny
    iny
    iny
    iny
    bne @hide_oam_entry

; Shared RTS exit for hide_unused_sprites and hide_sprites_from_y.
hide_sprites_done:
    rts

; Incoming carry participates in the first ADC; never insert CLC.
; In: C, zp_rng_state, zp_rng_state+1, zp_rng_state+2, zp_rng_mix_a, zp_rng_mix_b, zp_rng_mix_c, zp_frame_counter, zp_p1_held, zp_p1_pressed
; Out: A, C, Z, N, V, zp_rng_state, zp_rng_state+1, zp_rng_state+2
; Clobbers: none
next_random:
    lda zp_rng_state
    and #$48
    adc #$38
    asl a
    asl a
    rol zp_rng_state + 2
    rol zp_rng_state + 1
    rol zp_rng_state
    inc zp_rng_state
    lda zp_rng_state
    adc zp_p1_held
    adc zp_p1_pressed
    adc zp_rng_mix_a
    adc zp_rng_mix_b
    adc zp_rng_mix_c
    adc zp_frame_counter
    adc #$0D
    sta zp_rng_state
    rts
; LDX #(PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_1000); BNE to clipped-left rendering
    ldx #(PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_1000)
    bne enable_rendering_clipped_left

; A selects NMI mode; spins until full NMI resets SP via TXS (never returns).
enable_rendering_and_wait:
    ldx #(PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_1000)

; Selects unclipped BG+sprite PPUMASK in Y with caller PPUCTRL X and enters apply_rendering_and_wait.
enable_rendering_with_ppuctrl:
    ldy #(PPUMASK_SPR_ENABLE | PPUMASK_BG_ENABLE | PPUMASK_SPR_LEFT | PPUMASK_BG_LEFT)
    bne apply_rendering_and_wait

; Selects left-clipped BG+sprite PPUMASK in Y and falls through into apply_rendering_and_wait.
enable_rendering_clipped_left:
    ldy #(PPUMASK_SPR_ENABLE | PPUMASK_BG_ENABLE)

; Commits PPUCTRL (X), PPUMASK shadow (Y), and zp_nmi_mode (A), then falls through into wait_for_nmi.
apply_rendering_and_wait:
    stx zp_ppuctrl_shadow
    sty zp_ppumask_shadow
    sta zp_nmi_mode
    stx PPUCTRL

; Spins until full NMI fires and resets SP via TXS in nmi_main (never returns).
wait_for_nmi:
    jmp wait_for_nmi

; Blanks PPUMASK, selects bank 0/NT0, and switches to NMI_MODE_AUDIO_ONLY for safe VRAM writes.
; In: none
; Out: A, Z, N, zp_bank_shadow, zp_ppuctrl_shadow, zp_nmi_mode
; Clobbers: none
enter_audio_only:
    lda #NMI_MODE_AUDIO_ONLY
    sta zp_nmi_mode
    sei
    lda #(PPUCTRL_NMI_ENABLE | PPUCTRL_BG_1000 | PPUCTRL_SPR_1000)
    sta PPUCTRL
    sta zp_ppuctrl_shadow
    lda #$00
    sta PPUMASK
    sta zp_bank_shadow
    sta bank_bus_table
    rts

; Resets PPUADDR to $2000 and restores PPUSCROLL, PPUCTRL, and PPUMASK from zero-page shadows.
; In: zp_ppuctrl_shadow, zp_ppumask_shadow, zp_scroll_x, zp_scroll_y
; Out: A, Z, N
; Clobbers: none
restore_scroll_and_mask:
    lda PPUSTATUS
    lda #>PPU_NT0
    sta PPUADDR
    lda #$00
    sta PPUADDR
    lda zp_scroll_x
    sta PPUSCROLL
    lda zp_scroll_y
    sta PPUSCROLL
    lda zp_ppuctrl_shadow
    sta PPUCTRL
    lda zp_ppumask_shadow
    sta PPUMASK
    rts

; Calls Bank 2 export_upload_screen_resource to upload screen resource X to PPU.
call_screen_resource:
    lda #<export_upload_screen_resource
    ldy #BANK_COURSE
    jmp bank_call

system_io_padding:
.ifdef VERSION_EU
    .res 16, $FF
.else
    .res 3, $FF
.endif

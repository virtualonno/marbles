; Bank 0: Row addresses, forward/backward limits and scroll steps.

; Nametable attribute-row offsets ($23C0..$23F8, 30 visible tile rows) and
; 32-entry nametable row PPU addresses ($2000 + 32*i, split high/low bytes).
attr_row_offsets:
    .repeat 30, i
        .byte <PPU_ATTR0 + 8 * (i / 4)
    .endrepeat

row_ppu_hi:
    .repeat 32, i
        .byte >(PPU_NT0 + 32 * i)
    .endrepeat

row_ppu_lo:
    .repeat 32, i
        .byte <(PPU_NT0 + 32 * i)
    .endrepeat

; Advances camera +1 px downward (mod-240 zp_scroll_y, offset $E0), honoring course stops/CHR triggers.
; In: zp_scroll_y, zp_camera_lo, zp_camera_hi, zp_course
; Out: A, Y, C, Z, N
; Clobbers: V, zp_nmi_mode, zp_scroll_y, zp_camera_lo, zp_camera_hi, zp_row_camera_offset, zp_pattern_step, zp_pattern_group
scroll_forward:
    ldy zp_course
    lda scroll_forward_bases,y
    tay
@scan_trigger:
    lda zp_camera_hi
    cmp forward_steps,y
    bcc @advance_camera
    bne @next_trigger
    lda zp_camera_lo
    cmp forward_steps + 1,y
    bcc @advance_camera
    beq @handle_trigger
@next_trigger:
    iny
    iny
    iny
    jmp @scan_trigger
@handle_trigger:
    lda forward_steps + 2,y
    bpl @arm_pattern_upload
    rts
@arm_pattern_upload:
    sta zp_pattern_group
    tay
    lda pattern_group_steps,y
    sta zp_pattern_step
    lda #NMI_MODE_PATTERN
    sta zp_nmi_mode
@advance_camera:
    inc zp_camera_lo
    bne @wrap_scroll_y
    inc zp_camera_hi
@wrap_scroll_y:
    lda zp_scroll_y
    clc
    adc #$01
    cmp #PPU_SCREEN_HEIGHT
    bcc @commit_scroll_y
    sbc #PPU_SCREEN_HEIGHT
@commit_scroll_y:
    sta zp_scroll_y
    lda #$E0
    sta zp_row_camera_offset
    rts

; Retreats camera -1 px upward (clamped at $00F8, offset $00), honoring course stops/CHR triggers.
; In: zp_scroll_y, zp_camera_lo, zp_camera_hi, zp_course
; Out: A, Y, C, Z, N
; Clobbers: V, zp_nmi_mode, zp_scroll_y, zp_camera_lo, zp_camera_hi, zp_row_camera_offset, zp_pattern_step, zp_pattern_group
scroll_backward:
    ldy zp_course
    lda scroll_backward_bases,y
    tay
@scan_trigger:
    lda zp_camera_hi
    cmp backward_steps,y
    bcc @retreat_camera
    bne @next_trigger
    lda zp_camera_lo
    cmp backward_steps + 1,y
    bcc @retreat_camera
    beq @handle_trigger
@next_trigger:
    iny
    iny
    iny
    jmp @scan_trigger
@handle_trigger:
    lda backward_steps + 2,y
    bpl @arm_pattern_upload
    rts
@arm_pattern_upload:
    sta zp_pattern_group
    tay
    lda pattern_group_steps,y
    sta zp_pattern_step
    lda #NMI_MODE_PATTERN
    sta zp_nmi_mode
@retreat_camera:
    lda zp_camera_lo
    sec
    sbc #$01
    sta zp_camera_lo
    lda zp_camera_hi
    sbc #$00
    sta zp_camera_hi
    bne @dec_scroll_y
    lda zp_camera_lo
    cmp #$F8
    bcs @dec_scroll_y
    lda #$F8
    sta zp_camera_lo
    lda #$08
    bne @commit_scroll_y
@dec_scroll_y:
    lda zp_scroll_y
    sec
    sbc #$01
    bcs @commit_scroll_y
    adc #PPU_SCREEN_HEIGHT
@commit_scroll_y:
    sta zp_scroll_y
    lda #$00
    sta zp_row_camera_offset
    rts

; Per-course camera scroll triggers: big-endian camera position + pattern group (or $FF stop).
.macro camera_trigger cam_pos, group
    .byte >cam_pos, <cam_pos, group
.endmacro

.macro camera_stop cam_pos
    .byte >cam_pos, <cam_pos, $FF
.endmacro

scroll_forward_bases:
    .byte forward_practice - forward_steps
    .byte forward_beginner - forward_steps
    .byte forward_intermediate - forward_steps
    .byte forward_aerial - forward_steps
    .byte forward_silly - forward_steps
    .byte forward_ultimate - forward_steps

scroll_backward_bases:
    .byte backward_practice - backward_steps
    .byte backward_beginner - backward_steps
    .byte backward_intermediate - backward_steps
    .byte backward_aerial - backward_steps
    .byte backward_silly - backward_steps
    .byte backward_ultimate - backward_steps

forward_steps:
forward_practice:
    camera_stop    $029F
forward_beginner:
    camera_trigger $03A7, 3
    camera_trigger $041F, 0
    camera_stop    $0537
forward_intermediate:
    camera_trigger $0307, 1
    camera_trigger $037F, 2
    camera_stop    $0447
forward_aerial:
    camera_trigger $01A7, 4
    camera_trigger $0397, 7
    camera_stop    $0407
forward_silly:
    camera_stop    $021F
    camera_stop    $02B7
    camera_stop    $0487
forward_ultimate:
    camera_trigger $021F, 8
    camera_stop    $0343

backward_steps:
backward_practice:
    .byte $FF, $FF
backward_beginner:
    camera_stop    $03A8
    camera_stop    $0420
    .byte $FF, $FF
backward_intermediate:
    camera_stop    $0308
    camera_stop    $0380
    .byte $FF, $FF
backward_aerial:
    camera_stop    $01A8
    camera_stop    $0398
    .byte $FF, $FF
backward_silly:
    camera_trigger $0220, 6
    camera_trigger $02B8, 5
    .byte $FF, $FF
backward_ultimate:
    camera_stop    $0198
    .byte $FF, $FF

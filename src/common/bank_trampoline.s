; Only PAL has a conflict-safe byte for every possible bank/page value.
.macro PAL_BUS_PREFIX
    .repeat 20, bank_value
        .byte bank_value
    .endrep
.endmacro

.macro RARE_COPYRIGHT
.ifdef VERSION_EU
    .byte "(C) COPYRIGHT 1990 RARE LTD."
.else
    .byte " (C) COPYRIGHT 1988 RARE LTD. ENGLAND. "
.endif
.endmacro

; Helper macro emitting `<base>` in bank 0 and `<base>_bank<N>` in banks 1..3.
.macro BANK_LABEL base, bank_id
.if bank_id = 0
    ; Export entry label for the bank-local continuation emitted by this macro.
    .ident(base):
.else
    .ident(.concat(base, "_bank", .string(bank_id))):
.endif
.endmacro

; There is no fixed bank. Each mapper write changes the source of the very
; next instruction, so all four instances must agree on every return PC.
.macro BANK_TRAMPOLINE bank_id
    .local short_nmi, vectors, dispatch, nmi_stub, irq_stub, reset_stub

    ; Switches to bank Y preserving NT bit, calls export slot A ($80xx), and restores zp_bank_shadow.
    BANK_LABEL "bank_call", bank_id
    ; A selects a three-byte export slot, Y selects its bank. Stack the
    ; complete shadow so nested calls also restore the nametable bit.
    sta zp_bank_target_lo
    lda zp_bank_shadow
    pha
    and #AXROM_PAGE_BIT
    sta zp_bank_shadow
    tya
    ora zp_bank_shadow
    sta zp_bank_shadow
    AXROM_WRITE_A_CLOBBER_Y
    ; Target-bank continuation after bank switch: dispatches export slot, restores zp_bank_shadow, and switches back.
    BANK_LABEL "bank_call_enter", bank_id
    jsr dispatch
    pla
    sta zp_bank_shadow
.ifdef VERSION_EU
    sty zp_bank_target_lo
    tay
    sta bank_bus_table,y
    ; Caller-bank continuation after bank restore: restores Y from zp_bank_target_lo and returns.
    BANK_LABEL "bank_call_return", bank_id
    ldy zp_bank_target_lo
.else
    sta bank_bus_table
    ; Caller-bank continuation after bank restore: returns to caller.
    BANK_LABEL "bank_call_return", bank_id
.endif
    rts

    ; Executes indirect jump to (zp_bank_target_lo) in the newly mapped AxROM bank.
    BANK_LABEL "bank_dispatch", bank_id
    ; Indirect export dispatcher entered after the mapper write has settled.
dispatch:

    jmp (zp_bank_target_lo)
.ifdef VERSION_US
    .ident(.concat("bank", .string(bank_id), "_author_credit")):
    .byte " PAUL.P & RACHEL.M.E "
.endif

    ; NMI hardware vector stub: branches to short_nmi if zp_nmi_mode < 0, else switches to bank 0.
    BANK_LABEL "nmi_vector_stub", bank_id
    ; Hardware NMI entry that selects the full-frame or audio-only continuation.
nmi_stub:
    pha
    lda zp_nmi_mode
    bmi short_nmi
    lda #BANK_MAIN
    sta bank_bus_table
.if bank_id = BANK_MAIN
; Bank 0 continuation after NMI bank switch, jumping to full frame handler nmi_main.
nmi_bank_zero_entry:
    jmp nmi_main
.else
    nop
    nop
    nop
.endif
; Audio-only NMI path: saves Y/X, reads JOY2, switches to BANK_AUDIO, ticks audio, and restores bank.
short_nmi:
    tya
    pha
    txa
    pha
    lda JOY2
    lda #BANK_AUDIO
    AXROM_WRITE_CONST BANK_AUDIO
.if bank_id = BANK_AUDIO
; Bank 3 continuation in short_nmi, calling audio_tick before restoring caller's AxROM bank.
nmi_audio_bank_entry:
    jsr audio_tick
.else
    nop
    nop
    nop
.endif
    ; Only the audio bank executes the restore; the pops run in the caller (or Bank 3 when NMI hit Bank 3).
    lda zp_bank_shadow
    AXROM_WRITE_A_CLOBBER_Y
    ; Post-restore continuation in the resumed bank: pops X/Y/A and returns via RTI.
    BANK_LABEL "nmi_short_return", bank_id
    pla
    tax
    pla
    tay
    pla
    rti

    ; IRQ/BRK hardware vector stub: returns immediately via RTI.
    BANK_LABEL "irq_vector_stub", bank_id
    ; Hardware IRQ/BRK entry; the retail image deliberately acknowledges and returns.
irq_stub:
    rti

    ; RESET hardware vector stub: maps BANK_MAIN (bank 0) and continues into reset_bank_zero_entry.
    BANK_LABEL "reset_vector_stub", bank_id
    ; Hardware RESET entry that remaps bank zero before cold startup.
reset_stub:
    lda #BANK_MAIN
    sta bank_bus_table
.if bank_id = BANK_MAIN
; Bank 0 continuation after RESET bank switch, jumping to cold startup reset_main.
reset_bank_zero_entry:
    jmp reset_main
.else
    nop
    nop
    nop
.endif
    .ident(.concat("bank", .string(bank_id), "_tail_copyright")):
    RARE_COPYRIGHT
.ifdef VERSION_EU
    .res 6, $FF
.else
    .res 4, $FF
.endif
    ; Indirect reset redirect at $FFF7 jumping through the RESET vector at $FFFC.
    .ident(.concat("reset_indirect_jump_bank", .string(bank_id))):
    jmp (vectors + 2)
vectors:
    .assert vectors = $FFFA, lderror, "AxROM vector placement"
.if bank_id = 0
.ifdef VERSION_EU
    .assert vectors - bank_call + 6 = 128, error, "PAL trampoline length"
.else
    .assert vectors - bank_call + 6 = 151, error, "NTSC trampoline length"
.endif
.else
    .assert .ident(.concat("bank_call_bank", .string(bank_id))) = bank_call, lderror, "AxROM bank_call continuation PC mismatch"
    .assert .ident(.concat("bank_call_enter_bank", .string(bank_id))) = bank_call_enter, lderror, "AxROM bank_call_enter continuation PC mismatch"
    .assert .ident(.concat("bank_call_return_bank", .string(bank_id))) = bank_call_return, lderror, "AxROM bank_call_return continuation PC mismatch"
    .assert .ident(.concat("bank_dispatch_bank", .string(bank_id))) = bank_dispatch, lderror, "AxROM bank_dispatch continuation PC mismatch"
    .assert .ident(.concat("nmi_vector_stub_bank", .string(bank_id))) = nmi_vector_stub, lderror, "AxROM NMI continuation PC mismatch"
    .assert .ident(.concat("reset_vector_stub_bank", .string(bank_id))) = reset_vector_stub, lderror, "AxROM RESET continuation PC mismatch"
    .assert .ident(.concat("nmi_short_return_bank", .string(bank_id))) = nmi_short_return, lderror, "AxROM short-NMI return continuation PC mismatch"
.endif
    .word nmi_stub, reset_stub, irq_stub
.endmacro

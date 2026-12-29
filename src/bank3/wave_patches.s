; Bank 3: Page-one patcher, biased words and patch lists.

; Copies wave patch list wave_patch_sources[X - 12] into page one.
; In: X
; Out: A, Y, Z, N, zp_src_lo, zp_src_hi
; Clobbers: X
copy_page_one_runs:
    lda wave_patch_sources - 12,x
    sta zp_src_lo
    lda wave_patch_sources - 11,x
    sta zp_src_hi
    ldy #$00
@read_run_offset:
    lda (zp_src_lo),y
    beq @runs_complete
    tax
    iny
    lda (zp_src_lo),y
@copy_run_byte:
    sta ram_page_one,x
    inx
    iny
    lda (zp_src_lo),y
    bne @copy_run_byte
    iny
    jmp @read_run_offset
@runs_complete:
    rts

; Declarative page-one wave patch list macros:
;   patch_run offset, b0, b1, ... -> nonzero page-one offset, payload bytes, $00 run terminator
;   patch_end                     -> $00 list terminator
.macro patch_run off, b0, b1, b2, b3, b4, b5, b6, b7, b8, b9
    .assert (off) >= 1 && (off) <= $FF, error, "patch_run offset must be nonzero byte"
    .byte off, b0
    .ifnblank b1
        .byte b1
    .endif
    .ifnblank b2
        .byte b2
    .endif
    .ifnblank b3
        .byte b3
    .endif
    .ifnblank b4
        .byte b4
    .endif
    .ifnblank b5
        .byte b5
    .endif
    .ifnblank b6
        .byte b6
    .endif
    .ifnblank b7
        .byte b7
    .endif
    .ifnblank b8
        .byte b8
    .endif
    .ifnblank b9
        .byte b9
    .endif
    .byte WAVE_PATCH_END
.endmacro

.macro patch_end
    .byte WAVE_PATCH_END
.endmacro

wave_patch_sources:  .word wave_patch_00, wave_patch_00, wave_patch_00, wave_patch_03
    .word wave_patch_04, wave_patch_05, wave_patch_06, wave_patch_06
    .word wave_patch_08, wave_patch_09, wave_patch_10, wave_patch_11
    .word wave_patch_12, wave_patch_13, wave_patch_14, wave_patch_14
    .word wave_patch_16, wave_patch_17, wave_patch_18, wave_patch_18
    .word wave_patch_20, wave_patch_21, wave_patch_22, wave_patch_22
    .word wave_patch_24, wave_patch_25, wave_patch_26, wave_patch_26
    .word wave_patch_28, wave_patch_29, wave_patch_30, wave_patch_30
    .word wave_patch_32, wave_patch_33, wave_patch_34, wave_patch_35
    .word wave_patch_36, wave_patch_37, wave_patch_00, wave_patch_00
    .word wave_patch_00, wave_patch_00, wave_patch_00, wave_patch_00
    .word wave_patch_00, wave_patch_00
    .assert (* - wave_patch_sources) / 2 = 46, error, "wave_patch_sources must have 46 word entries"

wave_patch_03:
    patch_run $02, $16, $17, $9D, $9E
    patch_run $0D, $9D, $9E, $C6, $C6
    patch_run $18, $C6, $C6, $BC, $BD
    patch_run $23, $A4, $03
    patch_run $39, $EE
    patch_run $44, $97, $EF
    patch_end

wave_patch_04:
    patch_run $02, $16, $17, $9D, $9E
    patch_run $0E, $9D, $9E, $C6, $C6
    patch_run $1A, $C6, $C6, $A4, $BE
    patch_run $26, $A4, $03
    patch_run $3E, $EE
    patch_run $4A, $97, $EF
    patch_end

wave_patch_05:
    patch_run $02, $17, $9D, $9E
    patch_run $0D, $9E, $C6, $C6
    patch_run $18, $C6, $A4, $03
    patch_run $23, $03
    patch_run $44, $EF
    patch_end

wave_patch_06:
    patch_run $02, $C6, $C6
    patch_run $0D, $A4, $03
    patch_run $46, $E0, $E1
    patch_end

wave_patch_08:
    patch_run $02, $C6, $C6
    patch_run $0E, $A4, $03
    patch_run $4C, $E0, $E1
    patch_end

wave_patch_09:
    patch_run $02, $C6
    patch_run $0D, $03
    patch_run $45, $E0, $E1
    patch_end

; Identical payloads for phases 10 and 11 are kept physically distinct in ROM.
wave_patch_10:
    patch_run $39, $E0, $E1
    patch_run $44, $16, $17, $C6, $C6
    patch_end

wave_patch_11:
    patch_run $39, $E0, $E1
    patch_run $44, $16, $17, $C6, $C6
    patch_end

wave_patch_12:
    patch_run $3E, $E0, $E1
    patch_run $4A, $16, $17, $C6, $C6
    patch_end

wave_patch_13:
    patch_run $39, $E1
    patch_run $44, $17, $C6, $C6
    patch_end

wave_patch_14:
    patch_run $39, $C6, $C6
    patch_run $44, $C6, $C6, $30
    patch_end

wave_patch_16:
    patch_run $3E, $C6, $C6
    patch_run $4A, $C6, $C6, $30
    patch_end

wave_patch_17:
    patch_run $39, $C6
    patch_run $44, $C6, $30
    patch_end

wave_patch_18:
    patch_run $39, $30
    patch_run $44, $97, $EE
    patch_end

wave_patch_20:
    patch_run $3E, $30
    patch_run $4A, $97, $EE
    patch_end

wave_patch_21:
    patch_run $44, $EE
    patch_end

wave_patch_22:
    patch_run $47, $01
    patch_end

wave_patch_24:
    patch_run $4D, $01
    patch_end

wave_patch_25:
    patch_run $46, $01
    patch_end

wave_patch_26:
    patch_run $3A, $01
    patch_run $44, $01, $66, $81
    patch_end

wave_patch_28:
    patch_run $3F, $01
    patch_run $4A, $01, $66, $81
    patch_end

wave_patch_29:
    patch_run $39, $01
    patch_run $44, $66, $81
    patch_end

wave_patch_30:
    patch_run $39, $81
    patch_run $44, $C6, $20, $E0, $E1
    patch_end

wave_patch_32:
    patch_run $3E, $81
    patch_run $4A, $C6, $20, $E0, $E1
    patch_end

wave_patch_33:
    patch_run $45, $E0, $E1
    patch_end

wave_patch_34:
    patch_run $39, $E0, $E1
    patch_run $41, $46
    patch_run $44, $16, $17, $C6, $C6, $7F, $44, $46, $9E, $C6
    patch_end

wave_patch_35:
    patch_run $39, $E0, $E1
    patch_run $41, $46
    patch_run $44, $16, $17, $C6, $C6, $92, $93, $46, $9E, $C6
    patch_end

wave_patch_36:
    patch_run $3E, $E0, $E1
    patch_run $4A, $16, $17, $C6, $C6, $BA, $BB, $C0, $9E, $C6, $C6
    patch_run $46, $C0, $9E
    patch_end

wave_patch_37:
    patch_run $39, $E1
    patch_run $44, $17, $C6, $C6, $38, $4F, $C1, $C2, $C6, $C6
    patch_run $40, $C1, $C2
    patch_end

wave_patch_00:
    patch_end

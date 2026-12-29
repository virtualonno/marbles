; AxROM (Mapper 7) bus-conflict-safe bank and one-screen nametable writes.
; USA uses AOROM (submapper 1, no bus conflicts); Europe uses ANROM/AMROM
; (submapper 2, bus conflicts), requiring the outgoing bank's ROM byte at the
; target address to match the value written.
.ifndef MARBLE_AXROM_INC
MARBLE_AXROM_INC = 1

; Write known constant value already in A (4 cycles on both USA and Europe).
.macro AXROM_WRITE_CONST val
.ifdef VERSION_EU
    sta bank_bus_table + (val)
.else
    sta bank_bus_table
.endif
.endmacro

; Write dynamic value in A; clobbers Y/N/Z (7 cycles Europe, 4 cycles USA).
.macro AXROM_WRITE_A_CLOBBER_Y
.ifdef VERSION_EU
    tay
    sta bank_bus_table,y
.else
    sta bank_bus_table
.endif
.endmacro

; Write dynamic value in A while preserving Y via zp_bank_target_lo on Europe.
.macro AXROM_WRITE_A_PRESERVE_Y
.ifdef VERSION_EU
    sty zp_bank_target_lo
    tay
    sta bank_bus_table,y
    ldy zp_bank_target_lo
.else
    sta bank_bus_table
.endif
.endmacro

; Write $00 (bank 0, nametable 0): 0 AND ROM is always 0 (4 cycles both).
.macro AXROM_WRITE_ZERO
    sta bank_bus_table
.endmacro

.endif

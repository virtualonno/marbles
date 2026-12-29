; Bank 0: Pinned AxROM mapper bus-conflict table, followed by leading copyright.

.segment "BANK0_HEAD"
bank_bus_table:
.ifdef VERSION_EU
    PAL_BUS_PREFIX
.else
    .repeat 8, bank_number
        .byte bank_number
    .endrep
.endif

.segment "BANK0"
bank0_copyright:
    RARE_COPYRIGHT

; NES 2.0: 128 KiB AxROM, no CHR ROM, 8 KiB CHR RAM. The native NES
; adapter supplies this header independently of its four PRG windows.
.segment "HEADER"

.macro nes2_header prg_16k, chr_rom_8k, mapper, submapper, chr_ram_shift, timing_mode, expansion
    .byte "NES", $1A, prg_16k, chr_rom_8k
    .byte ((mapper & $0F) << 4)
    .byte NES2_HEADER_ID
    .byte ((submapper & $0F) << 4) | ((mapper >> 8) & $03)
    .byte 0, 0, chr_ram_shift, timing_mode, 0, expansion, 1
.endmacro

cartridge_header:
.ifdef VERSION_EU
    nes2_header 8, 0, MAPPER_AXROM, AXROM_SUBMAPPER_AMROM, CHR_RAM_8K_SHIFT, NES2_TIMING_PAL, NES2_EXP_STANDARD
.else
    nes2_header 8, 0, MAPPER_AXROM, AXROM_SUBMAPPER_AOROM, CHR_RAM_8K_SHIFT, NES2_TIMING_NTSC, NES2_EXP_STANDARD
.endif
    .assert * - cartridge_header = 16, error, "NES header length"

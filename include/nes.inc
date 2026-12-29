; =============================================================================
; NES / Famicom Hardware Registers (Ricoh 2A03 / 2C02 / 2C07 / AxROM Mapper 7)
; =============================================================================

; --- PPU Registers ($2000-$2007) ---
PPUCTRL          = $2000
PPUMASK          = $2001
PPUSTATUS        = $2002
OAMADDR          = $2003
OAMDATA          = $2004
PPUSCROLL        = $2005
PPUADDR          = $2006
PPUDATA          = $2007

; PPU address-space constants used by upload descriptors and raster setup.
PPU_CHR0             = $0000
PPU_CHR1             = $1000
PPU_NT0              = $2000
PPU_NT1              = $2400
PPU_NT2              = $2800
PPU_NT3              = $2C00
PPU_ATTR0            = $23C0
PPU_ATTR1            = $27C0
PPU_ATTR2            = $2BC0
PPU_ATTR3            = $2FC0
PPU_PALETTE_BG       = $3F00
PPU_PALETTE_SPR      = $3F10
PPU_HUD_CHR          = $1C00
PPU_HUD_P1_TOP       = PPU_HUD_CHR + $E0
PPU_HUD_P1_BOT       = PPU_HUD_CHR + $F0
PPU_HUD_P2_TOP       = PPU_HUD_CHR + $C0
PPU_HUD_P2_BOT       = PPU_HUD_CHR + $D0
PPU_MARBLE_CHR       = $1F00
PPU_AUX_CHR          = $1800
PPU_MARBLE_P1_CHR    = PPU_MARBLE_CHR + $80
PPU_MARBLE_P2_CHR    = PPU_MARBLE_CHR + $C0
PPU_MARBLE_P1_AUX    = PPU_AUX_CHR + $00
PPU_MARBLE_P2_AUX    = PPU_AUX_CHR + $20

; PPUCTRL ($2000) bit flags
PPUCTRL_NT_2000      = %00000000
PPUCTRL_NT_2400      = %00000001
PPUCTRL_NT_2800      = %00000010
PPUCTRL_NT_2C00      = %00000011
PPUCTRL_INC_32       = %00000100
PPUCTRL_SPR_1000     = %00001000
PPUCTRL_BG_1000      = %00010000
PPUCTRL_SPR_8X16     = %00100000
PPUCTRL_NMI_ENABLE   = %10000000

; PPUMASK ($2001) bit flags
PPUMASK_GRAYSCALE    = %00000001
PPUMASK_BG_LEFT      = %00000010
PPUMASK_SPR_LEFT     = %00000100
PPUMASK_BG_ENABLE    = %00001000
PPUMASK_SPR_ENABLE   = %00010000
PPUMASK_EMPH_RED     = %00100000
PPUMASK_EMPH_GREEN   = %01000000
PPUMASK_EMPH_BLUE    = %10000000

; PPUSTATUS ($2002) bit flags
PPUSTATUS_OVERFLOW   = %00100000
PPUSTATUS_SPR0_HIT   = %01000000
PPUSTATUS_VBLANK     = %10000000

; OAM sprite attribute flags (byte 2 of OamEntry)
OAM_PAL_0            = %00000000
OAM_PAL_1            = %00000001
OAM_PAL_2            = %00000010
OAM_PAL_3            = %00000011
OAM_PRIORITY_BEHIND  = %00100000
OAM_FLIP_H           = %01000000
OAM_FLIP_V           = %10000000

; --- APU & I/O Registers ($4000-$4017) ---
SQ1_VOL          = $4000
SQ1_SWEEP        = $4001
SQ1_LO           = $4002
SQ1_HI           = $4003
SQ2_VOL          = $4004
SQ2_SWEEP        = $4005
SQ2_LO           = $4006
SQ2_HI           = $4007
TRI_LINEAR       = $4008
TRI_UNUSED       = $4009
TRI_LO           = $400A
TRI_HI           = $400B
NOISE_VOL        = $400C
NOISE_UNUSED     = $400D
NOISE_LO         = $400E
NOISE_HI         = $400F
DMC_FREQ         = $4010
DMC_RAW          = $4011
DMC_START        = $4012
DMC_LEN          = $4013
OAMDMA           = $4014
APU_STATUS       = $4015
JOY1             = $4016
JOY2             = $4017
APU_FRAME        = $4017

; APU pulse/noise volume and duty flags ($4000/$4004/$400C)
APU_DUTY_12_5         = %00000000
APU_DUTY_25           = %01000000
APU_DUTY_50           = %10000000
APU_DUTY_75           = %11000000
APU_LEN_HALT          = %00100000
APU_DUTY_HALT_MASK    = (APU_DUTY_75 | APU_LEN_HALT)
APU_VOL_CONSTANT      = %00010000
APU_VOL_MASK          = %00001111
APU_SWEEP_ENABLE      = %10000000
APU_SWEEP_NEGATE      = %00001000
APU_TRI_LINEAR_CTRL   = %10000000
APU_NOISE_LOOP        = %10000000

; APU_STATUS ($4015) channel enable flags
APU_SQ1_ENABLE        = %00000001
APU_SQ2_ENABLE        = %00000010
APU_TRI_ENABLE        = %00000100
APU_NOISE_ENABLE      = %00001000
APU_DMC_ENABLE        = %00010000
APU_ENABLE_ALL_MELODY = (APU_SQ1_ENABLE | APU_SQ2_ENABLE | APU_TRI_ENABLE | APU_NOISE_ENABLE)

; DMC_FREQ ($4010) control flags
DMC_LOOP              = %01000000
DMC_IRQ_ENABLE        = %10000000

; APU_FRAME ($4017) frame counter control flags
APU_FRAME_IRQ_INHIBIT = %01000000
APU_FRAME_5STEP       = %10000000

; Standard NES Controller button masks
BTN_RIGHT        = %00000001
BTN_LEFT         = %00000010
BTN_DOWN         = %00000100
BTN_UP           = %00001000
BTN_START        = %00010000
BTN_SELECT       = %00100000
BTN_B            = %01000000
BTN_A            = %10000000

; --- Mapper 7 (AxROM / ANROM / AOROM) ---
AXROM_BANK_MASK  = %00000111
AXROM_VRAM_PAGE1 = %00010000
MAPPER_AXROM     = 7
AXROM_SUBMAPPER_AOROM = 1
AXROM_SUBMAPPER_AMROM = 2

; Ricoh 2C02 master-palette entries used by authored palette streams.
NES_BLACK        = $0F
NES_DK_GRAY      = $00
NES_LT_GRAY      = $10
NES_WHITE        = $30
NES_DK_BLUE      = $01
NES_MED_BLUE     = $11
NES_SKY_BLUE     = $21
NES_PALE_BLUE    = $31
NES_NAVY         = $02
NES_COBALT       = $12
NES_LT_COBALT    = $22
NES_PALE_COBALT  = $32
NES_INDIGO       = $13
NES_VIOLET       = $23
NES_DK_MAGENTA   = $04
NES_DK_CRIMSON   = $05
NES_CRIMSON      = $15
NES_PINK         = $25
NES_PALE_PINK    = $35
NES_DK_RED       = $06
NES_RED          = $16
NES_SALMON       = $26
NES_PALE_RED     = $36
NES_BROWN        = $17
NES_ORANGE       = $27
NES_OLIVE        = $18
NES_YELLOW       = $28
NES_DK_GREEN     = $09
NES_GREEN        = $19
NES_LIME         = $29
NES_MINT         = $2A
NES_CYAN         = $2C
NES_PALE_CYAN    = $3C

.macro pal4 c0, c1, c2, c3
    .byte c0, c1, c2, c3
.endmacro

.macro oam_entry y_pos, tile_id, attr_flags, x_pos
    .byte y_pos, tile_id, attr_flags, x_pos
.endmacro

; NES 2.0 header fields used by src/common/header.s.
NES2_HEADER_ID       = $08
NES2_TIMING_NTSC     = 0
NES2_TIMING_PAL      = 1
NES2_EXP_STANDARD    = 0
CHR_RAM_8K_SHIFT     = 7

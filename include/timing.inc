; NTSC (1988 USA) vs PAL (1990 Europe) timing and cadence constants.
; Cycle-critical instruction differences remain explicit in their owning routines.
;
; Sprite-0 raster split (`wait_sprite_zero_split`, src/bank0/raster.s) static CPU cycles
; from successful `BEQ` fallthrough through completion of the first `STA PPUMASK`
; (excluding interrupts/DMA; static arithmetic, not measured PPU dot position):
;   USA NTSC (SPLIT_LEAD_DELAY=$0D): LDX 2 + JSR 6 + LDY 2 + (5*13 + 9) + LDA/STA 6 = 90 cycles;
;     first write keeps sprites enabled (SPLIT_BLANK_MASK), second write (`LDA #$00; STA PPUMASK`) +6 cycles.
;   EU  PAL  (SPLIT_LEAD_DELAY=$0C): +6 cycles for `LDA zp_nmi_mode; STA zp_pal_pause_gate`,
;     -5 cycles from one fewer DEX pass = 91 cycles; first write sets grayscale only,
;     second write (`NOP; STX PPUMASK`, relying on X=0 after delay_one_pass) +6 cycles.
.ifndef MARBLE_TIMING_INC
MARBLE_TIMING_INC = 1

.ifdef VERSION_EU
    SPLIT_LEAD_DELAY        = $0C
    SPLIT_BLANK_MASK        = PPUMASK_GRAYSCALE
    SPLIT_EVEN_DELAY        = $07
    SPLIT_MARBLE_DELAY      = $4F
    TITLE_BLINK_MASK        = $0F
    RACE_BONUS_RNG_TARGET   = $4D
    RACE_BONUS_FRAME_TARGET = $5A
    PAL_AUDIO_PHASE_STEP    = $33 ; Extra sequencer phase per PAL frame.
.else
    SPLIT_LEAD_DELAY        = $0D
    SPLIT_BLANK_MASK        = PPUMASK_SPR_ENABLE | PPUMASK_SPR_LEFT | PPUMASK_BG_LEFT
    SPLIT_EVEN_DELAY        = $09
    SPLIT_MARBLE_DELAY      = $51
    TITLE_BLINK_MASK        = $3F
    RACE_BONUS_RNG_TARGET   = $52
    RACE_BONUS_FRAME_TARGET = $4D
.endif

.endif

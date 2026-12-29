; Audio sequencer pitch constants and stream macros for Bank 3 music data.
; Pitch indices $81-$BC map to note_periods[1..60] (C2 through B6 on NTSC APU);
; $80 is a rest and $C1-$D0 index the noise period table entries 0..15.
.ifndef MARBLE_MUSIC_MACROS_INC
MARBLE_MUSIC_MACROS_INC = 1

.enum
    NOTE_REST = SEQ_NOTE_BASE
    ; Octave 2 ($81-$8C)
    C_2
    Cs2
    D_2
    Ds2
    E_2
    F_2
    Fs2
    G_2
    Gs2
    A_2
    As2
    B_2
    ; Octave 3 ($8D-$98)
    C_3
    Cs3
    D_3
    Ds3
    E_3
    F_3
    Fs3
    G_3
    Gs3
    A_3
    As3
    B_3
    ; Octave 4 ($99-$A4, middle C = C_4)
    C_4
    Cs4
    D_4
    Ds4
    E_4
    F_4
    Fs4
    G_4
    Gs4
    A_4
    As4
    B_4
    ; Octave 5 ($A5-$B0)
    C_5
    Cs5
    D_5
    Ds5
    E_5
    F_5
    Fs5
    G_5
    Gs5
    A_5
    As5
    B_5
    ; Octave 6 ($B1-$BC)
    C_6
    Cs6
    D_6
    Ds6
    E_6
    F_6
    Fs6
    G_6
    Gs6
    A_6
    As6
    B_6
.endenum

; Noise channel period selectors ($C1-$D0 -> note_periods[65..80] = 0..15)
.enum
    NOISE_0 = $C1
    NOISE_1
    NOISE_2
    NOISE_3
    NOISE_4
    NOISE_5
    NOISE_6
    NOISE_7
    NOISE_8
    NOISE_9
    NOISE_10
    NOISE_11
    NOISE_12
    NOISE_13
    NOISE_14
    NOISE_15
.endenum

; Initial 3-byte voice headers, typed by APU channel hardware registers:
; - Pulse 1/2 ($4000/$4004): duty (0..3), length halt (0..1), constant vol (0..1),
;   level (0..15); sweep enable (0..1), divider (0..7), negate (0..1), shift (0..7);
;   length load (0..31), period hi/flags low 3 bits (0..7).
.macro voice_pulse duty, halt, const_vol, level, sweep_en, divider, negate, shift, length, lo3
    .assert ((duty) & ~3) = 0 && ((halt) & ~1) = 0 && ((const_vol) & ~1) = 0 && ((level) & ~15) = 0, error, "voice_pulse control field out of range"
    .assert ((sweep_en) & ~1) = 0 && ((divider) & ~7) = 0 && ((negate) & ~1) = 0 && ((shift) & ~7) = 0, error, "voice_pulse sweep field out of range"
    .assert ((length) & ~31) = 0 && ((lo3) & ~7) = 0, error, "voice_pulse length/hi field out of range"
    .byte ((duty) << 6) | ((halt) << 5) | ((const_vol) << 4) | (level)
    .byte ((sweep_en) << 7) | ((divider) << 4) | ((negate) << 3) | (shift)
    .byte ((length) << 3) | (lo3)
.endmacro

; - Triangle ($4008): linear-counter control/halt flag (0..1), linear reload (0..127),
;   unused sweep register byte ($4009), length load (0..31), period hi low 3 bits (0..7).
.macro voice_tri ctrl_flag, linear_load, unused_sweep, length, lo3
    .assert ((ctrl_flag) & ~1) = 0 && ((linear_load) & ~127) = 0, error, "voice_tri control field out of range"
    .assert ((length) & ~31) = 0 && ((lo3) & ~7) = 0, error, "voice_tri length/hi field out of range"
    .byte ((ctrl_flag) << 7) | (linear_load), unused_sweep, ((length) << 3) | (lo3)
.endmacro

; - Noise ($400C): unused top bits (0..3), length halt (0..1), constant vol (0..1),
;   level (0..15), unused sweep register byte ($400D), length load (0..31), low 3 bits (0..7).
.macro voice_noise unused_hi, halt, const_vol, level, unused_sweep, length, lo3
    .assert ((unused_hi) & ~3) = 0 && ((halt) & ~1) = 0 && ((const_vol) & ~1) = 0 && ((level) & ~15) = 0, error, "voice_noise control field out of range"
    .assert ((length) & ~31) = 0 && ((lo3) & ~7) = 0, error, "voice_noise length/hi field out of range"
    .byte ((unused_hi) << 6) | ((halt) << 5) | ((const_vol) << 4) | (level), unused_sweep, ((length) << 3) | (lo3)
.endmacro

; Bare SEQ_PATCH opcode immediately preceding a channel voice header so looping
; jumps re-apply the 3-byte header without duplicating bytes.
.macro reapply_following_header target_header
    .byte SEQ_PATCH
    .assert * = target_header, error, "reapply_following_header must sit immediately before its voice header"
.endmacro

; Sequencer control commands ($00-$12).
.macro seq_end
    .byte SEQ_END
.endmacro

.macro seq_jump target
    .byte SEQ_JUMP
    .word target
.endmacro

.macro seq_patch vol_duty, sweep, hi_flags
    .byte SEQ_PATCH, vol_duty, sweep, hi_flags
.endmacro

.macro seq_repeat count, target
    .byte SEQ_REPEAT_CALL, count
    .word target
.endmacro

.macro seq_return
    .byte SEQ_NEXT_RETURN
.endmacro

.macro seq_short dur
    .byte SEQ_SHORT_NOTES, dur
.endmacro

.macro seq_long
    .byte SEQ_LONG_NOTES
.endmacro

.macro seq_vibrato depth, delay, step
    .byte SEQ_VIBRATO, depth, delay, step
.endmacro

.macro seq_vibrato_off
    .byte SEQ_VIBRATO_OFF
.endmacro

.macro seq_bend_3
    .byte SEQ_BEND_3
.endmacro

.macro seq_bend_9
    .byte SEQ_BEND_9
.endmacro

.macro seq_volume level
    .byte SEQ_VOLUME, level
.endmacro

.macro seq_fade delay, rate, target
    .byte SEQ_FADE, delay, rate, target
.endmacro

.macro seq_tremolo depth, rate, step
    .byte SEQ_TREMOLO, depth, rate, step
.endmacro

.macro seq_mod_off
    .byte SEQ_MOD_OFF
.endmacro

.macro seq_accelerate
    .byte SEQ_ACCELERATE
.endmacro

; Explicit-duration note and rest events (used outside seq_short mode).
.macro note pitch, dur
    .byte pitch, dur
.endmacro

.macro rest dur
    .byte NOTE_REST, dur
.endmacro

; Sound effect stream macros (Bank 3 `load_effect_stream` / `audio_fetch_effect_event`).
; Header: high nibble = SQ/NOISE vol/duty flags ($F0), low nibble = frame divider ($0F),
; followed by APU sweep register and initial APU timer high/length register.
.macro sfx_header flags, rate, sweep, hi_flags
    .byte (flags) | (rate), sweep, hi_flags
.endmacro

; SFX step frame: 4-bit volume (1..15) in high nibble + 11-bit APU timer period ($000..$7FF).
.macro sfx_frame vol, period
    .byte ((vol) << 4) | (((period) >> 8) & $07), (period) & $FF
.endmacro

; End of SFX stream ($00 terminates slot and mutes channel with $10).
SFX_END_MARK = 0
.macro sfx_end
    .byte SFX_END_MARK
.endmacro

.endif

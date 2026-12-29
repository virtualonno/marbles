; Bank 1: US slack; EU score seeder, records, repeat counts and player schedule.

.ifdef VERSION_EU
; Copies 90 bytes (10 default ScoreRow entries) from initial_high_scores into ram_high_scores.
; In: none
; Out: A, X, Z, N
; Clobbers: none
seed_high_scores:
    ldx #(HIGH_SCORE_COUNT * SCORE_ROW_BYTES) - 1
@copy_score_byte:
    lda initial_high_scores,x
    sta ram_high_scores,x
    dex
    bpl @copy_score_byte
    rts

initial_high_scores:
    high_score "PAUL  ", 52500
    high_score "TIM   ", 52250
    high_score "CAROLE", 42000
    high_score "CHRIS ", 41750
    high_score "MARK  ", 31500
    high_score "SIMON ", 31250
    high_score "STEVEN", 21000
    high_score "HUW   ", 20750
    high_score "JOE   ", 10500
    high_score "SAM   ", 10250

surface_repeat_counts:
.repeat 14, i
    .byte i + 3
.endrepeat

player_frame_schedule:  .byte $00, $FF, $01
; Fourth frame selector ($FF), not fill
    .byte $FF
.endif

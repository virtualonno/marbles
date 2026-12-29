; Bank 3: Period words, effect pointers and streams, song rows and short music pool.

; 12-TET NTSC APU timer periods ($80 = rest, $81-$BC = C2..B6, $C1-$D0 = noise 0..15).
note_periods:
    .word 0                                                                     ; $80: rest
    .word 1710, 1613, 1524, 1438, 1358, 1281, 1208, 1141, 1077, 1016, 959, 905 ; C2..B2
    .word  854,  806,  761,  718,  678,  640,  604,  570,  538,  508, 479, 452 ; C3..B3
    .word  427,  403,  380,  359,  338,  319,  301,  284,  268,  253, 239, 226 ; C4..B4
    .word  213,  201,  189,  179,  169,  159,  150,  142,  134,  126, 119, 112 ; C5..B5
    .word  106,  100,   94,   89,   84,   79,   75,   70,   66,   63,  59,  56 ; C6..B6
    .word 0, 0, 0, 0                                                            ; $BD-$C0: unused
.repeat 16, i
    .word i                                                                     ; $C1-$D0: noise 0..15
.endrepeat

effect_sources:  .word 0, sfx_impact_light, sfx_impact_heavy, sfx_axis_flip
    .word sfx_finish_p1, sfx_finish_p2, sfx_mute, sfx_collision
    .word sfx_bounce, sfx_capture, sfx_transfer

sfx_transfer:
    sfx_header $80, 1, $B2, $37
    sfx_frame 15, $069
    sfx_frame 13, $099
    sfx_frame  6, $067
    sfx_frame  3, $069
    sfx_frame  4, $06C
    sfx_frame  3, $078
    sfx_frame  4, $09A
    sfx_frame  3, $09B
    sfx_frame  5, $0A9
    sfx_frame 13, $0B0
    sfx_frame  9, $0C4
    sfx_frame  2, $0D8
    sfx_frame  1, $0E4
    sfx_frame  2, $0EA
    sfx_frame  7, $103
    sfx_frame  2, $126
    sfx_frame 13, $136
    sfx_frame  3, $13B
    sfx_end

sfx_capture:
    sfx_header $30, 7, $00, $6D
    sfx_frame 12, $073
    sfx_frame 14, $071
    sfx_frame 10, $072
    sfx_frame  6, $073
    sfx_frame  4, $072
    sfx_frame  3, $073
    sfx_frame  2, $072
    sfx_end

sfx_bounce:
    sfx_header $20, 3, $00, $F3
    sfx_frame  9, $61F
    sfx_frame 13, $2BD
    sfx_frame 10, $349
    sfx_frame  5, $35F
    sfx_end

sfx_collision:
    sfx_header $30, 1, $00, $7E
    sfx_frame 15, $2C9
    sfx_frame 14, $2EB
    sfx_frame 11, $26C
    sfx_frame  6, $21A
    sfx_frame  2, $225
    sfx_frame  2, $2B7
    sfx_frame  5, $316
    sfx_frame  3, $29A
    sfx_frame  1, $24E
    sfx_end

sfx_mute:
    sfx_header $70, 0, $08, $00
    sfx_end
; Two zero pad bytes after SFX_MUTE ($0C) end, before sfx_finish_p1 header.
    .byte $00, $00

sfx_finish_p1:
    sfx_header $80, 4, $2A, $0A
    sfx_frame 15, $0B3
    sfx_frame 15, $086
    sfx_frame 15, $070
    sfx_frame 15, $064
    sfx_frame 15, $000
    sfx_frame 15, $064
    sfx_frame 15, $000
    sfx_frame 15, $064
    sfx_frame 15, $000
    sfx_frame 15, $064
    sfx_frame 15, $000
    sfx_frame 15, $064
    sfx_frame 15, $064
    sfx_end

sfx_finish_p2:
    sfx_header $80, 6, $2A, $0A
    sfx_frame 15, $0B3
    sfx_frame 15, $086
    sfx_frame 15, $070
    sfx_frame 15, $064
    sfx_frame 15, $064
    sfx_frame 15, $070
    sfx_frame 15, $086
    sfx_frame 15, $064
    sfx_frame 15, $070
    sfx_frame 15, $086
    sfx_end

sfx_axis_flip:
    sfx_header $B0, 15, $83, $07
    sfx_frame 10, $185
    sfx_end

sfx_impact_light:
    sfx_header $D0, 6, $EE, $0E
    sfx_frame 15, $0C0
    sfx_frame 13, $0C4
    sfx_frame 10, $0C8
    sfx_frame  8, $0CC
    sfx_frame  6, $0D0
    sfx_frame  4, $0D4
    sfx_frame  2, $0D8
    sfx_end

sfx_impact_heavy:
    sfx_header $D0, 6, $EE, $0E
    sfx_frame 15, $0C0
    sfx_frame 15, $0C0
    sfx_frame 13, $0C4
    sfx_frame 10, $0C8
    sfx_frame  8, $0CC
    sfx_frame  6, $0D0
    sfx_frame  4, $0D4
    sfx_frame  2, $0D8
    sfx_end

; Four-voice channel pointers per song (SQ1, SQ2, TRI, NOISE), indexed by SONG_*.
.assert SONG_PRACTICE = COURSE_PRACTICE, error, "course-to-song table alignment"
song_channels:
    .word song_practice_pulse1, song_practice_pulse2, song_practice_tri, song_practice_noise  ; SONG_PRACTICE
    .word song_beginner_pulse1, song_beginner_pulse2, song_beginner_tri, song_beginner_noise  ; SONG_BEGINNER
    .word song_intermediate_pulse1, song_intermediate_pulse2, song_intermediate_tri, song_intermediate_noise  ; SONG_INTERMEDIATE
    .word song_aerial_pulse1, song_aerial_pulse2, song_aerial_tri, song_aerial_noise  ; SONG_AERIAL
    .word song_silly_pulse1, song_silly_pulse2, song_silly_tri, song_silly_noise  ; SONG_SILLY
    .word song_ultimate_pulse1, song_ultimate_pulse2, song_ultimate_tri, song_ultimate_noise  ; SONG_ULTIMATE
    .word song_results_pulse1, song_results_pulse2, song_results_tri, song_results_noise  ; SONG_RESULTS
    .word song_intro_pulse1, song_intro_pulse2, song_intro_tri, intro_bonus_rest_end  ; SONG_PRACTICE_INTRO
    .word 0, 0, 0, 0                                                                   ; slot 8 (unused)
    .word song_timeout_pulse1, song_timeout_pulse2, song_timeout_tri, song_timeout_noise  ; SONG_TIMEOUT
    .word intro_bonus_rest_end, intro_bonus_rest_end, bonus_triangle_rest_end, intro_bonus_rest_end  ; SONG_BONUS_END

intro_bonus_rest_end:
    voice_noise 1, 0, 0, 0, $07, 0, 7
    rest 1
    seq_end

bonus_triangle_rest_end:
    voice_tri 0, $10, $07, 0, 7
    rest 1
    seq_end

song_intro_pulse1:
    voice_pulse 2, 1, 1, 7, 0, 4, 0, 3, 19, 2
    rest 2
    seq_jump practice_intro_melody

song_intro_pulse2:
    voice_pulse 2, 1, 1, 7, 0, 4, 0, 3, 19, 2

practice_intro_melody:
    seq_volume $06
    seq_vibrato $04, $00, $08
    seq_fade $00, $00, $0C
    note Ds2, 4
    seq_fade $08, $04, $00
    note Ds2, 32
    seq_end

song_intro_tri:
    voice_tri 1, $0F, $00, 5, 0
    note G_3, 20
    seq_end

; Bank 3: Music voice headers, sequencer streams, and shared repeat phrases.
; Loops directly ahead of a song channel emit reapply_following_header so initial
; playback reads the 3-byte voice_pulse/voice_tri/voice_noise header while loops re-apply it as a patch.

song_practice_pulse1:
    voice_pulse 2, 0, 0, 1, 0, 0, 0, 0, 19, 2
    seq_short 8

practice_sq1_restart:
    seq_repeat 19, music_phrase_00
    seq_jump practice_sq1_restart

music_phrase_00:
    .byte Fs4, Fs5, Cs5, Fs5, Cs4, Fs5, Cs5, Fs5
    seq_return

song_practice_pulse2:
    voice_pulse 2, 1, 1, 5, 0, 4, 0, 3, 19, 2

practice_sq2_restart:
    note Cs3, 192
    seq_repeat 2, music_phrase_02
    seq_jump practice_sq2_restart

music_phrase_02:
    note Fs3, 64
    note B_2, 192
    note Cs3, 64
    note Cs3, 192
    seq_return

song_practice_tri:
    voice_tri 1, $1F, $00, 19, 2

practice_tri_restart:
    rest 3
    note Fs4, 192
    seq_repeat 2, music_phrase_04
    seq_jump practice_tri_restart

music_phrase_04:
    note Cs5, 64
    note Fs4, 192
    note Gs4, 64
    note Fs4, 192
    seq_return

song_practice_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_end

beginner_sq1_restart:
    reapply_following_header song_beginner_pulse1

song_beginner_pulse1:
    voice_pulse 2, 1, 1, 12, 0, 0, 0, 0, 18, 7
    seq_repeat 2, music_phrase_06
    seq_patch $BC, $00, $9A
    seq_repeat 1, music_phrase_07
    seq_patch $BC, $00, $9A
    seq_repeat 1, music_phrase_08
    seq_repeat 2, music_phrase_06
    seq_repeat 1, music_phrase_07
    seq_patch $BC, $00, $9A
    seq_repeat 2, music_phrase_08
    seq_jump beginner_sq1_restart

music_phrase_08:
    note Gs4, 18
    note G_4, 18
    note F_4, 48
    note Gs4, 12
    note G_4, 18
    note F_4, 18
    note Ds4, 48
    rest 12
    seq_return

music_phrase_07:
    seq_patch $85, $00, $97
    rest 12
    note D_4, 9
    note D_4, 3
    note D_4, 12
    note Fs4, 6
    note Fs4, 6
    note Fs4, 12
    note Gs4, 12
    rest 24
    rest 12
    note D_4, 9
    note D_4, 3
    note D_4, 12
    note Gs4, 6
    note Gs4, 6
    note Gs4, 12
    note A_4, 24
    note A_4, 12
    seq_return

music_phrase_06:
    rest 6
    note Ds4, 6
    note Gs4, 6
    note B_4, 6
    note Cs5, 12
    note B_4, 6
    note Gs4, 6
    note Cs5, 12
    note B_4, 6
    note Gs4, 6
    note Cs5, 12
    note B_4, 6
    note F_4, 6
    note F_4, 6
    note Fs4, 6
    note Ds4, 24
    seq_patch $B0, $00, $9A
    note Ds4, 12
    seq_patch $BC, $00, $9A
    rest 12
    note As3, 6
    note As3, 6
    note B_3, 12
    rest 12
    seq_return

beginner_sq2_restart:
    reapply_following_header song_beginner_pulse2

song_beginner_pulse2:
    voice_pulse 1, 0, 0, 7, 0, 4, 0, 3, 19, 2
    seq_repeat 2, music_phrase_13
    seq_repeat 8, music_phrase_14
    seq_repeat 4, music_phrase_15
    seq_repeat 4, music_phrase_16
    seq_repeat 2, music_phrase_13
    seq_repeat 8, music_phrase_14
    seq_repeat 4, music_phrase_15
    seq_repeat 4, music_phrase_16
    seq_repeat 4, music_phrase_15
    seq_repeat 4, music_phrase_16
    seq_jump beginner_sq2_restart

music_phrase_15:
    note Cs3, 6
    note Cs4, 6
    note Cs3, 6
    note Cs4, 6
    seq_return

music_phrase_16:
    note Gs2, 6
    note Gs3, 6
    note Gs2, 6
    note Gs3, 6
    seq_return

music_phrase_14:
    note D_3, 6
    note D_4, 6
    note D_3, 6
    note D_4, 6
    seq_return

music_phrase_13:
    seq_short 6
    .byte Gs2, Gs3, Gs2, Gs3, As2, As3, As2, As3
    .byte B_2, B_3, B_2, B_3, Cs3, Cs4, Cs3, Cs4
    .byte B_2, B_3, B_2, B_3, B_2, B_3, B_2, B_3
    .byte F_2, F_3, F_2, F_3, F_2, F_3, F_2, F_3
    seq_long
    seq_return

beginner_tri_restart:
    reapply_following_header song_beginner_tri

song_beginner_tri:
    voice_tri 1, $1F, $00, 19, 2
    seq_repeat 2, music_phrase_24
    seq_repeat 8, music_phrase_14
    seq_repeat 1, music_phrase_26
    seq_repeat 2, music_phrase_24
    seq_repeat 8, music_phrase_14
    seq_repeat 2, music_phrase_26
    seq_jump beginner_tri_restart

music_phrase_26:
    note F_5, 18
    note Ds5, 18
    note Cs5, 48
    note F_5, 12
    note Ds5, 18
    note Cs5, 18
    note C_5, 48
    rest 12
    seq_return

music_phrase_24:
    note Ds4, 24
    note F_4, 24
    note Fs4, 24
    note Gs4, 24
    note Fs4, 48
    note F_3, 48
    seq_return

song_beginner_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_end

intermediate_sq1_restart:
    reapply_following_header song_intermediate_pulse1

song_intermediate_pulse1:
    voice_pulse 2, 1, 1, 10, 0, 0, 0, 0, 19, 2
    rest 40
    note Ds4, 8
    note C_4, 16
    note B_4, 2
    note Cs5, 2
    note F_5, 2
    note Gs5, 2
    note As5, 2
    note Gs5, 2
    note F_5, 2
    note Cs5, 2
    seq_patch $83, $00, $9A
    note B_4, 16
    rest 20
    note B_3, 4
    note C_4, 4
    note A_3, 4
    rest 20
    note B_3, 4
    note C_4, 4
    note A_3, 4
    note B_3, 4
    note C_4, 4
    rest 24
    seq_short 4
    .byte NOTE_REST, B_3, C_4, A_3, B_3, C_4, A_3, B_3
    .byte C_4, A_3, B_3, C_4, A_3, B_3, C_4, A_3
    .byte B_3, C_4, A_3, As3, B_3, G_3, A_3, Fs3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3, Ds3
    seq_patch $8F, $00, $9A
    .byte Ds4, Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3, Ds3, Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3, Ds3, Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3, Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_long
    seq_patch $B3, $00, $9A
    seq_repeat 3, music_phrase_31
    seq_short 4
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3, Ds3, Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3
    seq_patch $BF, $00, $9A
    .byte Ds4
    seq_patch $B3, $00, $9A
    .byte Ds3, Ds3, Ds3, Ds3
    seq_patch $B4, $00, $9A
    .byte Ds3
    seq_patch $B5, $00, $9A
    .byte Ds3
    seq_patch $B6, $00, $9A
    .byte Ds3
    seq_patch $B7, $00, $9A
    .byte Ds3
    seq_patch $B8, $00, $9A
    .byte Ds3
    seq_patch $B9, $00, $9A
    .byte Ds3
    seq_patch $BA, $00, $9A
    .byte Ds3
    seq_patch $BB, $00, $9A
    .byte Ds3
    seq_patch $BC, $00, $9A
    .byte Ds3
    seq_patch $BD, $00, $9A
    .byte Ds3
    seq_patch $BE, $00, $9A
    .byte Ds3
    seq_long
    seq_patch $BF, $00, $9A
    note Ds3, 8
    seq_patch $83, $00, $9A
    seq_short 4
    .byte As4, As4, B_3, As4, As4, E_4, As4, B_3
    .byte As4, E_4, As4, As4, B_3, As4, As4, E_4
    .byte As4, B_3, As4, E_4, As4, B_3, As4, As3
    .byte As4, G_3, As4, Fs3, As4, E_3, As4, As4
    .byte B_2, As4, As4, E_3, As4, B_2, As4, E_3
    .byte As4, As4, B_2, As4, As4, E_3, As4, B_2
    .byte As4, As4, E_3, As4
    seq_long
    seq_repeat 4, music_phrase_32
    note Ds4, 4
    seq_patch $43, $47, $9A
    seq_short 8
    .byte Ds2, Ds2, Ds2, Ds2, Ds2, Ds2, Ds2, Ds2
    .byte Ds2, Ds2
    seq_long
    note Ds2, 5
    note Fs5, 1
    note G_5, 1
    note A_5, 1
    note Ds2, 8
    note As2, 8
    seq_repeat 7, music_phrase_33
    seq_jump intermediate_sq1_restart

music_phrase_33:
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    seq_return

music_phrase_32:
    note Ds4, 2
    note Ds4, 2
    note Ds4, 2
    note Ds4, 2
    seq_return

music_phrase_36:
    note B_2, 8
    note B_2, 8
    note B_2, 8
    note B_2, 8
    seq_return

music_phrase_37:
    note As5, 1
    note A_5, 1
    note As5, 1
    note A_5, 1
    seq_return

music_phrase_31:
    note Ds3, 4
    note Ds3, 4
    note Ds3, 4
    note Ds3, 4
    seq_return

intermediate_sq2_restart:
    reapply_following_header song_intermediate_pulse2

song_intermediate_pulse2:
    voice_pulse 1, 0, 0, 5, 0, 4, 0, 3, 19, 2
    seq_repeat 12, music_phrase_35
    seq_patch $47, $43, $9A
    seq_repeat 5, music_phrase_36
    note B_2, 8
    note B_2, 8
    note As2, 8
    note Gs2, 8
    note Ds2, 4
    rest 8
    note Ds2, 4
    rest 12
    note Ds2, 4
    note Ds2, 4
    rest 16
    note Ds2, 4
    rest 4
    note Ds2, 4
    rest 8
    note Ds2, 4
    rest 16
    note Ds2, 4
    rest 12
    note Ds2, 4
    seq_patch $7E, $00, $9A
    note E_4, 8
    seq_patch $47, $43, $9A
    note Ds4, 4
    note Cs4, 4
    note B_3, 4
    note Cs4, 4
    note B_3, 4
    note Cs4, 4
    note Ds4, 4
    note Ds4, 4
    note Ds4, 8
    note Ds2, 4
    rest 16
    note Ds2, 4
    rest 8
    note Ds2, 4
    rest 4
    note Ds2, 4
    rest 4
    seq_patch $7E, $47, $9A
    note E_4, 8
    seq_patch $43, $47, $9A
    note Ds4, 4
    note E_4, 4
    note Ds4, 4
    note Cs4, 4
    note B_3, 4
    note As3, 4
    note Gs3, 4
    note As3, 4
    note B_3, 4
    note Cs4, 4
    note Ds4, 16
    rest 64
    seq_patch $B3, $00, $0F
    seq_volume $06
    seq_vibrato $02, $02, $02
    seq_repeat 4, music_phrase_37
    seq_volume $09
    note As5, 4
    seq_vibrato_off
    seq_volume $0B
    seq_bend_3
    note B_4, 4
    seq_bend_3
    note D_5, 4
    seq_bend_3
    note E_5, 4
    seq_bend_3
    note G_5, 4
    seq_bend_3
    note B_4, 4
    seq_bend_3
    note D_5, 4
    seq_bend_3
    note E_5, 4
    seq_bend_3
    note Fs5, 2
    note F_5, 2
    seq_fade $00, $02, $00
    note E_5, 2
    note Ds5, 2
    note D_5, 2
    note Cs5, 2
    note C_5, 2
    note B_4, 2
    seq_volume $0A
    seq_bend_3
    note B_4, 4
    seq_bend_3
    note D_5, 4
    seq_bend_3
    note E_5, 4
    seq_bend_3
    seq_fade $00, $02, $00
    note G_5, 24
    seq_volume $0C
    seq_bend_3
    note B_4, 4
    seq_bend_3
    note D_5, 4
    seq_bend_3
    note E_5, 4
    seq_bend_3
    note Gs5, 4
    seq_volume $09
    seq_bend_3
    note B_4, 4
    seq_bend_3
    note D_5, 4
    seq_bend_3
    note E_5, 4
    seq_bend_9
    seq_fade $00, $04, $00
    note Fs5, 52
    seq_patch $EF, $00, $9F
    seq_volume $0C
    note As4, 8
    seq_repeat 1, music_phrase_38
    note As3, 8
    note As4, 8
    seq_repeat 1, music_phrase_38
    note G_4, 4
    note Gs4, 4
    note G_4, 4
    note F_4, 4
    note Ds4, 4
    note D_4, 4
    note Ds4, 4
    note F_4, 4
    note G_4, 8
    note G_4, 4
    note Gs4, 4
    note G_4, 4
    note F_4, 4
    note Ds4, 4
    note D_4, 4
    note Ds4, 4
    note F_4, 4
    note G_4, 8
    note Ds4, 4
    note F_4, 4
    note G_4, 8
    note Ds4, 4
    note F_4, 4
    note G_4, 8
    note Ds4, 4
    note F_4, 4
    note G_4, 4
    note Ds4, 4
    seq_jump intermediate_sq2_restart

music_phrase_38:
    seq_short 4
    .byte A_4, As4, A_4, G_4, Fs4, E_4, Ds4, Cs4
    .byte Ds4, E_4, Fs4, G_4, Fs4, E_4, Ds4, Cs4
    .byte Ds4, E_4
    seq_long
    note Fs4, 5
    note Fs5, 1
    note G_5, 1
    note A_5, 1
    note As5, 8
    seq_return

music_phrase_35:
    note B_2, 4
    seq_patch $42, $43, $9A
    note B_2, 4
    seq_patch $45, $43, $9A
    seq_return

intermediate_tri_restart:
    reapply_following_header song_intermediate_tri

song_intermediate_tri:
    voice_tri 1, $1F, $00, 19, 2
    rest 16
    rest 16
    rest 9
    note Ds5, 8
    note C_5, 16
    note B_5, 2
    note Cs6, 2
    note F_6, 2
    note Gs6, 2
    note NOISE_0, 2
    note Gs6, 2
    note F_6, 2
    note Cs6, 2
    seq_patch $1F, $00, $9A
    note B_5, 15
    note B_2, 8
    note B_2, 8
    note B_2, 4
    note B_4, 4
    note C_5, 4
    note A_4, 4
    note B_2, 8
    note B_2, 8
    note B_2, 4
    note B_4, 4
    note C_5, 4
    note A_4, 4
    note B_4, 4
    note C_5, 4
    note B_2, 8
    note B_2, 8
    note B_2, 8
    seq_short 4
    .byte B_2, B_4, C_5, A_4, B_4, C_5, A_4, B_4
    .byte C_5, A_4, B_4, C_5, A_4, B_4, C_5, A_4
    .byte B_4, C_5, A_4, As4, B_4, G_4, A_4, Fs4
    seq_long
    seq_patch $1F, $00, $9A
    note As3, 4
    rest 8
    note As3, 4
    rest 12
    note As3, 4
    note As3, 4
    rest 16
    note As3, 4
    rest 4
    note As3, 4
    rest 8
    note As3, 4
    rest 16
    note As3, 4
    rest 12
    note As3, 4
    rest 48
    note As3, 4
    rest 16
    note As3, 4
    rest 8
    note As3, 4
    rest 4
    note As3, 4
    rest 4
    rest 64
    seq_patch $1F, $21, $41
    seq_short 4
    .byte G_5, G_5, NOTE_REST, G_5, G_5, NOTE_REST, G_5, NOTE_REST
    .byte G_5, NOTE_REST, G_5, G_5, NOTE_REST, G_5, G_5, NOTE_REST
    .byte G_5, NOTE_REST, G_5, NOTE_REST, G_5, NOTE_REST, G_5, NOTE_REST
    .byte G_5, NOTE_REST, G_5, NOTE_REST, G_5, NOTE_REST, G_5, G_5
    .byte NOTE_REST, G_5, G_5, NOTE_REST, G_5, NOTE_REST, G_5, NOTE_REST
    .byte G_5, G_5, NOTE_REST, G_5, G_5, NOTE_REST, G_5, NOTE_REST
    .byte G_5, G_5, NOTE_REST, G_5
    seq_long
    seq_repeat 4, music_phrase_41
    note As3, 4
    seq_patch $1F, $00, $43
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 8
    note Ds2, 5
    note Fs5, 1
    note G_5, 1
    note A_5, 1
    note As5, 8
    note As3, 8
    seq_repeat 6, music_phrase_42
    note As3, 4
    note As3, 4
    seq_patch $9F, $00, $9A
    note G_5, 4
    note Gs5, 4
    note G_5, 4
    note F_5, 4
    note G_5, 4
    note D_5, 4
    note Ds5, 4
    note F_5, 4
    note G_5, 8
    note G_5, 4
    note Gs5, 4
    note G_5, 4
    note F_5, 4
    note G_5, 4
    note D_5, 4
    note Ds5, 4
    note F_5, 4
    note G_5, 8
    note Ds5, 4
    note F_5, 4
    note G_5, 8
    note Ds5, 4
    note F_5, 4
    note G_5, 4
    note Ds5, 4
    note F_5, 4
    note G_5, 4
    seq_jump intermediate_tri_restart

music_phrase_42:
    note Ds4, 4
    note Ds4, 4
    note Ds4, 4
    note Ds4, 4
    seq_return

music_phrase_41:
    note As3, 2
    note As3, 2
    note As3, 2
    note As3, 2
    seq_return

intermediate_noise_restart:
    reapply_following_header song_intermediate_noise

song_intermediate_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_repeat 12, music_phrase_44
    seq_repeat 12, music_phrase_45
    rest 224
    rest 244
    seq_jump intermediate_noise_restart

music_phrase_45:
    note NOISE_2, 4
    note NOISE_0, 4
    note NOISE_2, 4
    note NOISE_0, 4
    seq_return

music_phrase_44:
    note NOISE_3, 2
    note NOISE_2, 2
    note NOISE_1, 2
    note NOISE_0, 2
    seq_return

aerial_sq1_restart:
    reapply_following_header song_aerial_pulse1

song_aerial_pulse1:
    voice_pulse 2, 0, 0, 15, 0, 0, 0, 0, 1, 5
    rest 2
    note As4, 2
    note B_4, 2
    note C_5, 2
    note As4, 2
    note B_4, 2
    note As4, 2
    note Fs5, 10
    rest 8
    seq_patch $B7, $00, $9A
    note D_5, 8
    note B_4, 20
    seq_patch $B3, $00, $9A
    note B_4, 8
    seq_patch $B7, $00, $9A
    note D_5, 8
    note As4, 8
    note As4, 20
    seq_patch $B3, $00, $9A
    note As4, 8
    seq_patch $B7, $00, $9A
    note As4, 32
    note As4, 32
    seq_repeat 5, music_phrase_47
    seq_jump aerial_sq1_restart

music_phrase_47:
    note G_4, 32
    note E_4, 32
    note Ds4, 32
    seq_return

aerial_sq2_restart:
    reapply_following_header song_aerial_pulse2

song_aerial_pulse2:
    voice_pulse 1, 0, 0, 15, 0, 4, 0, 3, 1, 7
    note As3, 8
    note G_3, 16
    rest 8
    seq_patch $77, $43, $9A
    note Fs4, 8
    note D_4, 20
    seq_patch $43, $47, $9A
    note D_4, 8
    seq_patch $77, $47, $9A
    note Fs4, 8
    note Cs4, 8
    note Cs4, 20
    seq_patch $43, $47, $9A
    note Cs4, 8
    seq_patch $77, $47, $97
    note C_4, 12
    note C_4, 4
    note C_4, 16
    note B_3, 12
    note B_3, 4
    note B_3, 16
    seq_repeat 5, music_phrase_49
    seq_jump aerial_sq2_restart

music_phrase_49:
    note Cs4, 12
    note Cs4, 4
    note Cs4, 16
    note C_4, 12
    note C_4, 4
    note C_4, 16
    note B_3, 12
    note B_3, 4
    note B_3, 16
    seq_return

aerial_tri_restart:
    reapply_following_header song_aerial_tri

song_aerial_tri:
    voice_tri 0, $17, $00, 8, 7
    rest 3
    note As5, 2
    note B_5, 2
    note C_6, 2
    note As5, 2
    note B_5, 2
    note C_6, 2
    note Fs6, 9
    rest 8
    seq_patch $9F, $00, $9A
    note As5, 8
    note Fs5, 20
    seq_patch $9F, $00, $1A
    note Fs5, 8
    seq_patch $9F, $00, $9A
    note As5, 8
    note F_5, 8
    note E_5, 20
    seq_patch $1F, $00, $1A
    note E_5, 8
    seq_patch $9F, $00, $9A
    note E_5, 32
    note Ds5, 32
    seq_repeat 5, music_phrase_51
    seq_jump aerial_tri_restart

music_phrase_51:
    note B_4, 32
    note As4, 32
    note As4, 32
    seq_return

song_aerial_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_end

silly_sq1_restart:
    reapply_following_header song_silly_pulse1

song_silly_pulse1:
    voice_pulse 2, 0, 0, 15, 1, 7, 1, 7, 19, 2
    rest 24
    rest 24
    rest 9
    note C_4, 3
    note F_4, 3
    note G_4, 3
    note A_4, 3
    note As4, 6
    note As4, 3
    note A_4, 3
    rest 12
    rest 12
    note C_4, 3
    note F_4, 3
    note G_4, 3
    note A_4, 3
    note As4, 6
    note As4, 3
    note A_4, 3
    note F_4, 3
    note Fs4, 3
    note Cs4, 9
    rest 24
    rest 21
    note C_4, 3
    note C_4, 24
    seq_short 2
    .byte C_5, Cs5, D_5, Ds5, D_5, Cs5, C_5, Cs5
    .byte D_5, Ds5, D_5, Cs5
    seq_long
    note C_5, 9
    note C_4, 3
    note F_4, 3
    note G_4, 3
    note A_4, 3
    note As4, 6
    note As4, 3
    note A_4, 3
    rest 15
    rest 9
    note C_4, 3
    note F_4, 3
    note G_4, 3
    note A_4, 3
    note As4, 6
    note As4, 3
    note A_4, 3
    note F_4, 3
    note Fs4, 3
    note Cs4, 9
    rest 24
    rest 21
    note Cs4, 3
    note Cs4, 24
    seq_short 2
    .byte C_5, Cs5, D_5, Ds5, D_5, Cs5, C_5, Cs5
    .byte D_5, Ds5, D_5, Cs5
    seq_long
    note C_5, 3
    note Cs5, 3
    note D_5, 3
    note Ds5, 3
    note D_5, 3
    note Cs5, 3
    note C_5, 6
    note B_4, 6
    note As4, 6
    note A_4, 6
    seq_accelerate
    seq_jump silly_sq1_restart

music_phrase_54:
    note C_2, 6
    note C_3, 6
    note C_2, 6
    note C_3, 6
    seq_return

music_phrase_57:
    note C_4, 6
    note A_3, 6
    note C_4, 6
    note A_3, 6
    seq_return

silly_sq2_restart:
    reapply_following_header song_silly_pulse2

song_silly_pulse2:
    voice_pulse 2, 0, 0, 7, 0, 4, 0, 3, 14, 7
    seq_repeat 6, music_phrase_54
    note C_2, 6
    note Cs3, 6
    note Cs2, 6
    note Cs3, 6
    note Cs2, 6
    note Cs3, 6
    note Cs2, 6
    note Cs3, 6
    seq_repeat 6, music_phrase_54
    seq_short 6
    .byte Ds2, Ds3, Ds2, Ds3, Ds2, Ds3, Ds2, Ds3
    .byte Cs2, Cs3, Cs2, Cs3, Cs2, Cs3, Cs2, Cs3
    seq_long
    note C_5, 4
    note Cs5, 3
    note D_5, 3
    note Ds5, 3
    note D_5, 3
    note Cs5, 4
    note C_5, 6
    note B_4, 6
    note As4, 6
    note A_4, 4
    seq_jump silly_sq2_restart

silly_tri_restart:
    reapply_following_header song_silly_tri

song_silly_tri:
    voice_tri 1, $77, $00, 8, 7
    seq_repeat 6, music_phrase_57
    note C_4, 6
    note As3, 6
    note Cs4, 6
    note As3, 6
    note Cs4, 6
    note As3, 6
    note Cs4, 6
    note As3, 6
    seq_repeat 6, music_phrase_57
    seq_short 6
    .byte Ds4, C_4, Ds4, C_4, Ds4, C_4, Ds4, C_4
    .byte Cs4, As3, Cs4, As3, Cs4, As3, Cs4
    seq_patch $1F, $00, $9A
    .byte As3
    seq_long
    rest 48
    seq_jump silly_tri_restart

silly_noise_restart:
    reapply_following_header song_silly_noise

song_silly_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_repeat 18, music_phrase_60
    rest 24
    rest 24
    seq_jump silly_noise_restart

music_phrase_60:
    rest 6
    note NOISE_0, 6
    rest 6
    note NOISE_0, 6
    seq_return

ultimate_sq1_restart:
    reapply_following_header song_ultimate_pulse1

song_ultimate_pulse1:
    voice_pulse 1, 0, 0, 5, 0, 4, 0, 3, 19, 2
    seq_volume $00
    seq_fade $00, $03, $0F
    seq_repeat 5, music_phrase_62
    note As2, 4
    note As2, 2
    note As2, 4
    note As2, 2
    note As2, 4
    note As2, 2
    note As2, 2
    note Cs3, 2
    note D_3, 2
    seq_repeat 12, music_phrase_63
    seq_repeat 5, music_phrase_64
    note Ds3, 4
    note Ds3, 2
    note Ds3, 4
    note Ds3, 2
    note Ds3, 4
    note Ds3, 2
    note Ds3, 2
    note D_3, 2
    note B_2, 2
    seq_repeat 4, music_phrase_62
    note As2, 4
    note As2, 2
    note As2, 4
    note As2, 2
    note As2, 4
    note As2, 2
    note As2, 2
    note Cs3, 2
    note D_3, 2
    seq_repeat 4, music_phrase_63
    seq_jump ultimate_sq1_restart

music_phrase_64:
    note Ds2, 4
    note Ds2, 2
    note Ds2, 4
    note Ds2, 2
    note Ds2, 4
    note Ds2, 2
    note Ds2, 4
    note Ds2, 2
    seq_return

music_phrase_63:
    note Ds3, 4
    note Ds3, 2
    note Ds3, 4
    note Ds3, 2
    note Ds3, 4
    note Ds3, 2
    note Ds3, 4
    note Ds3, 2
    seq_return

music_phrase_62:
    note As2, 4
    note As2, 2
    note As2, 4
    note As2, 2
    note As2, 4
    note As2, 2
    note As2, 4
    note As2, 2
    seq_return

ultimate_sq2_restart:
    reapply_following_header song_ultimate_pulse2

song_ultimate_pulse2:
    voice_pulse 2, 0, 0, 3, 0, 0, 0, 0, 20, 6
    seq_vibrato $01, $00, $01
    rest 24
    rest 24
    seq_repeat 6, music_phrase_68
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 2
    note C_5, 2
    note Cs5, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 2
    note Gs4, 2
    note F_4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 2
    note C_5, 2
    note Cs5, 2
    note As4, 6
    note E_4, 6
    rest 6
    note E_4, 6
    rest 6
    note E_4, 6
    rest 6
    note E_4, 6
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 2
    note C_5, 2
    note Cs5, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 2
    note Gs4, 2
    note F_4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 4
    note As4, 2
    note As4, 2
    note C_5, 2
    note Cs5, 2
    seq_short 6
    .byte As4, E_4, NOTE_REST, E_4, NOTE_REST, E_4, NOTE_REST, E_4
    seq_long
    note Ds6, 4
    note Ds6, 2
    seq_short 2
    .byte Ds6, Ds6, Ds6, Ds6, Cs6, As5, Gs5, Fs5
    .byte F_5, Ds5, Cs5, As4, Gs4, Fs4, F_4
    seq_patch $4F, $43, $91
    .byte Ds5, Ds5, Ds5, Ds5, Ds5, Ds5, Ds5, Cs5
    .byte As4, Gs4, Fs4, F_4, As5, Gs5, Fs5, Ds5
    .byte Cs5, As4, Gs4, As4, Cs5, Ds5, Fs5, Gs5
    .byte As5, Cs6, Ds6, F_6, Fs6, Gs6, Fs6, Gs6
    .byte Fs6, F_6, Ds6, C_6, As5, Gs5, Fs5, F_5
    .byte Ds5, Cs5, As4, Gs4, Fs4, F_4, Ds4, Cs4
    .byte As5, Gs5, Fs5, F_5, Ds5, Cs5
    seq_long
    seq_patch $83, $00, $9A
    rest 12
    note F_4, 2
    note F_4, 2
    note F_4, 2
    note F_4, 2
    note Fs4, 2
    note Gs4, 2
    rest 12
    note F_5, 2
    note F_5, 2
    note F_5, 2
    note F_5, 2
    note Fs5, 2
    note Gs5, 2
    seq_patch $BF, $00, $9A
    note Ds5, 6
    note F_4, 6
    note F_5, 6
    note F_4, 6
    note Fs5, 6
    note F_4, 6
    note F_4, 6
    note Gs5, 12
    seq_patch $B3, $00, $9A
    note F_4, 6
    note F_4, 6
    seq_patch $BF, $00, $9A
    note F_4, 2
    note As5, 2
    note Cs6, 2
    note Ds6, 6
    seq_patch $83, $00, $A6
    note F_4, 6
    rest 6
    note F_4, 6
    seq_repeat 3, music_phrase_68
    seq_jump ultimate_sq2_restart

music_phrase_68:
    rest 6
    note F_4, 6
    rest 6
    note F_4, 6
    seq_return

ultimate_tri_restart:
    reapply_following_header song_ultimate_tri

song_ultimate_tri:
    voice_tri 0, $1F, $00, 19, 2
    rest 24
    rest 24
    seq_repeat 16, music_phrase_71
    rest 24
    rest 12
    rest 24
    seq_short 2
    .byte Ds6, Cs6, As5, Gs5, Fs5, F_5, Ds5, F_5
    .byte Fs5, Gs5, As5, Cs6, Fs6, Gs6, Fs6, F_6
    .byte Ds6, C_6, As5, Gs5, Fs5, F_5, Ds5, Cs5
    .byte As4, Gs4, Fs4, F_4, Ds4, Cs4, As3, Gs3
    .byte Fs3, F_3, Ds3, Cs3
    seq_long
    rest 12
    seq_patch $9F, $00, $88
    note As3, 4
    note Fs4, 2
    note F_4, 6
    rest 12
    note As4, 4
    note Fs5, 2
    note F_5, 6
    rest 12
    seq_patch $9F, $00, $9A
    note Ds5, 6
    note As4, 6
    note F_5, 6
    note As4, 6
    note Fs5, 6
    note As4, 6
    note As4, 6
    note Gs5, 12
    note As4, 6
    note As4, 6
    note As4, 6
    seq_patch $1F, $00, $9A
    seq_repeat 4, music_phrase_71
    seq_jump ultimate_tri_restart

song_ultimate_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_end

music_phrase_71:
    rest 6
    note As4, 6
    rest 6
    note As4, 6
    seq_return

song_results_pulse1:
    voice_pulse 2, 0, 0, 7, 0, 0, 0, 0, 19, 2
    seq_vibrato $01, $00, $01
    rest 24
    rest 24
    rest 24
    seq_repeat 1, music_phrase_74
    seq_repeat 1, music_phrase_75
    seq_repeat 1, music_phrase_76
    rest 48
    seq_repeat 1, music_phrase_75
    seq_end

music_phrase_76:
    note Gs5, 1
    note As5, 3
    note Gs5, 1
    note As5, 3
    note Gs5, 1
    note As5, 3
    note Gs5, 4
    note As5, 14
    seq_short 2
    .byte As5, Gs5, Fs5, F_5, Ds5, F_5, Fs5, Gs5
    .byte As5, Gs5, Fs5, F_5, Ds5, F_5, Fs5, F_5
    .byte Ds5, Cs5, B_4, Cs5, Ds5, As5, Fs5, Ds5
    .byte As5, Fs5, Ds5
    seq_long
    note As5, 1
    note B_5, 3
    note C_6, 8
    note As5, 2
    note Fs5, 2
    note Ds5, 2
    note As5, 2
    note Fs5, 2
    note Ds5, 2
    note B_4, 1
    note C_5, 3
    note Cs5, 8
    note As5, 2
    note Fs5, 2
    note Ds5, 2
    note As5, 2
    note Fs5, 2
    note Ds5, 2
    note D_6, 1
    note Ds6, 3
    note D_6, 1
    note Ds6, 3
    note Cs6, 2
    note As5, 2
    note D_6, 2
    note Ds6, 4
    seq_fade $00, $06, $01
    note Ds6, 90
    seq_return

music_phrase_75:
    seq_patch $BF, $00, $9A
    note Cs5, 2
    note Ds5, 28
    note Cs5, 2
    note B_4, 2
    note As4, 2
    note Gs4, 2
    note Fs4, 2
    note F_4, 2
    note Ds4, 2
    note Cs4, 2
    note Ds4, 2
    note Ds4, 4
    note Ds4, 2
    note Ds4, 2
    note Cs4, 2
    note As3, 2
    note Cs4, 4
    note Ds4, 32
    seq_return

music_phrase_74:
    rest 6
    note As3, 6
    note As3, 2
    note As3, 4
    note As3, 4
    note Gs3, 8
    note Gs3, 6
    note Gs3, 2
    note Gs3, 4
    note Gs3, 4
    note Fs3, 2
    seq_return

song_results_pulse2:
    voice_pulse 1, 0, 0, 7, 0, 4, 0, 3, 19, 2
    rest 24
    seq_repeat 18, music_phrase_78
    rest 49
    seq_vibrato $02, $00, $01
    seq_repeat 1, music_phrase_75
    seq_end

music_phrase_78:
    note Ds2, 4
    note Ds2, 2
    note Ds2, 4
    note Ds2, 2
    note Ds2, 4
    note Ds2, 2
    note Ds2, 4
    note Ds2, 2
    seq_return

song_results_tri:
    voice_tri 0, $1A, $00, 19, 2
    rest 24
    rest 24
    rest 24
    seq_repeat 1, music_phrase_80
    seq_repeat 7, music_phrase_81
    seq_end

music_phrase_81:
    rest 6
    note As4, 6
    note As4, 2
    note As4, 4
    note As4, 4
    note Gs4, 8
    note Gs4, 6
    note Gs4, 2
    note Gs4, 4
    note Gs4, 4
    note Fs4, 2
    seq_return

music_phrase_80:
    rest 6
    note Ds4, 6
    note Ds4, 2
    note Ds4, 4
    note Ds4, 4
    note Ds4, 2
    rest 6
    note Ds4, 6
    note Ds4, 2
    note Ds4, 4
    note Ds4, 4
    note Ds4, 2
    seq_return

song_results_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_short 2
    .byte NOISE_6, NOISE_0, NOISE_0, NOISE_4, NOISE_0, NOISE_0, NOISE_6, NOISE_0
    .byte NOISE_6, NOISE_3, NOISE_3, NOISE_0
    seq_long
    seq_repeat 18, music_phrase_82
    seq_end

music_phrase_82:
    note NOISE_0, 4
    note NOISE_0, 2
    note NOISE_4, 4
    note NOISE_0, 2
    note NOISE_0, 4
    note NOISE_0, 2
    note NOISE_6, 4
    note NOISE_4, 2
    seq_return

song_timeout_pulse1:
    voice_pulse 0, 0, 1, 15, 0, 0, 0, 0, 5, 0
    seq_volume $0C
    seq_short 2
    .byte Ds4, Gs4, Fs4, F_4, Fs4, As4, Gs4, Fs4
    .byte Gs4, B_4, As4, Gs4, As4, Cs5, B_4, As4
    .byte B_4, Ds5, Cs5, B_4, Cs5, E_5, Ds5, Cs5
    .byte Ds5, Fs5, E_5, Ds5, F_5, Gs5, Fs5, F_5
    seq_long
    seq_volume $0F
    seq_fade $01, $05, $00
    seq_repeat 12, music_phrase_84
    seq_end

song_timeout_pulse2:
    voice_pulse 2, 1, 1, 7, 0, 4, 0, 3, 19, 2
    seq_volume $06
    seq_fade $00, $01, $0F
    note Ds2, 48
    seq_fade $00, $02, $00
    note Ds2, 48
    seq_end

song_timeout_tri:
    voice_tri 1, $1F, $00, 19, 2
    note As3, 80
    seq_end

song_timeout_noise:
    voice_noise 1, 0, 0, 0, $00, 2, 4
    seq_end

music_phrase_84:
    note Ds5, 2
    note Gs5, 2
    note G_5, 2
    note F_5, 2
    seq_return

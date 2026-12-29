; Bank 0: set_overlay, NT/caption streams, placement and clip bounds.

; Activates overlay A: loads zp_overlay_ptr, computes wrapped row/attr/caption phase, and sets delay $1F.
set_overlay:
    sta zp_overlay
    tay
    asl a
    tax
    lda overlay_streams,x
    sta zp_overlay_ptr
    lda overlay_streams + 1,x
    sta zp_overlay_ptr + 1
    lda #$00
    sta zp_overlay_step
    lda overlay_start_y,y
    jsr wrap_nametable_row
    and #$1E
    sta zp_overlay_line
    sta zp_overlay_row_copy
    tax
    lda attr_row_offsets,x
    sta zp_overlay_attr
    tya
    and #$1F
    sta zp_caption_position
    lda #$1F
    sta zp_overlay_delay
    rts

; Blank-panel overlay stream: `rows` lines of `width` blank tiles ($00), ended by $FF.
.macro overlay_blank_box rows, width
    .repeat rows
        .byte $00, $00, width, $00
    .endrepeat
    .byte $FF
.endmacro

; Nametable overlay stream control primitives (`src/bank0/overlay_upload.s`).
.macro nt_attrs8 a0, a1, a2, a3, a4, a5, a6, a7
    .byte 8, a0, a1, a2, a3, a4, a5, a6, a7
.endmacro

.macro nt_attrs16 a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15
    .byte 16, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15
.endmacro

.macro nt_blank count
    .assert (count) >= 1 && (count) <= $7F, error, "nt_blank count must be 1..127"
    .byte $00, count
.endmacro

.macro nt_eol
    .byte $00, $00
.endmacro

.macro nt_end
    .byte $00, $FF
.endmacro

; OAM sprite caption primitives (`src/bank0/overlay_frames.s:emit_caption_lines`).
; Explicit `x_off` on trailing blank lines is preserved because `draw_time_bonus_digits`
; inherits the resulting `(zp_arg0, zp_cursor_y)` cursor.
.macro caption_blank x_off
    .ifblank x_off
        .byte $00, $FF
    .else
        .byte x_off, $FF
    .endif
.endmacro

.macro caption_line x_off, text
    .byte x_off, text, $FF
.endmacro

.macro caption_end
    .byte $FF
.endmacro

; Active CHR-RAM tile maps (all defined with numeric ASCII codes for dual-assembler safety;
; always reset to `MarbleUiAsciiMap` before leaving this file or invoking `.strat()`).
; 1. Yellow common intro-banner letters surviving `course_setup.s` (`$1A50..$1BF0` + `$1680` '+').
.macro OverlayIntroCommonCharmap
    MarbleUiAsciiMap
    .charmap $2B, $68 ; '+'
    .charmap $3A, $A5 ; ':'
    .charmap $41, $A6 ; 'A'
    .charmap $43, $BF ; 'C' (glyph_set_12 overwrites 'Z')
    .charmap $45, $AA ; 'E'
    .charmap $46, $AB ; 'F'
    .charmap $47, $AC ; 'G'
    .charmap $48, $AD ; 'H'
    .charmap $49, $AE ; 'I'
    .charmap $4D, $B2 ; 'M'
    .charmap $4E, $B3 ; 'N'
    .charmap $4F, $B4 ; 'O'
    .charmap $52, $B7 ; 'R'
    .charmap $53, $B8 ; 'S'
    .charmap $54, $B9 ; 'T'
    .charmap $55, $BA ; 'U'
    .charmap $56, $BB ; 'V'
.endmacro

; 2. Per-course blue title subset uploaded by `@decode_ascii_glyph` (`src/bank2/chr_upload.s`).
; Resets identity ASCII first so `.strat()` sees raw ASCII under every assembler.
.macro overlay_map_subset charset, base
    MarbleUiAsciiMap
    .repeat .strlen(charset), i
        .charmap .strat(charset, i), (base) + i
    .endrepeat
.endmacro

; 3. Silly course "EVERYTHING YOU KNOW IS WRONG" map (`glyph_set_07` @ $18F0 -> $14E0 -> $1840).
.macro OverlaySillyCharmap
    MarbleUiAsciiMap
    .charmap $53, $8F ; 'S'
    .charmap $49, $90 ; 'I'
    .charmap $4C, $91 ; 'L'
    .charmap $59, $92 ; 'Y' (triggers PPUADDR seek -> $14E0)
    .charmap $45, $4E ; 'E'
    .charmap $56, $4F ; 'V'
    .charmap $52, $50 ; 'R'
    .charmap $54, $51 ; 'T'
    .charmap $48, $52 ; 'H'
    .charmap $4E, $53 ; 'N'
    .charmap $47, $54 ; 'G'
    .charmap $4B, $55 ; 'K' (triggers PPUADDR seek -> $1840)
    .charmap $4F, $84 ; 'O'
    .charmap $55, $85 ; 'U'
    .charmap $57, $86 ; 'W'
.endmacro

; 4. Post-intro sprite caption map (`overlay_upload.s` steps 8-16 + surviving `$A6..$BB` tiles).
.macro OverlayCaptionCharmap
    MarbleUiAsciiMap
    .charmap $20, $00 ; ' ' (skip +8px X without emitting OAM)
    .charmap $21, $8E ; '!'
    .charmap $41, $A6 ; 'A'
    .charmap $42, $8D ; 'B'
    .charmap $44, $8F ; 'D'
    .charmap $45, $AA ; 'E'
    .charmap $46, $AB ; 'F'
    .charmap $47, $AC ; 'G'
    .charmap $48, $AD ; 'H'
    .charmap $49, $AE ; 'I'
    .charmap $4C, $90 ; 'L'
    .charmap $4D, $B2 ; 'M'
    .charmap $4E, $B3 ; 'N'
    .charmap $4F, $B4 ; 'O'
    .charmap $50, $91 ; 'P'
    .charmap $52, $B7 ; 'R'
    .charmap $53, $B8 ; 'S'
    .charmap $54, $B9 ; 'T'
    .charmap $55, $BA ; 'U'
    .charmap $56, $BB ; 'V'
    .charmap $59, $92 ; 'Y'
.endmacro

; 5. 2P previous-race winner bonus map (`glyph_set_33` @ $1F80 -> $1800 after 'T', plus $8A '+').
.macro OverlayWinnerCharmap
    MarbleUiAsciiMap
    .charmap $20, $00 ; ' '
    .charmap $2B, $8A ; '+'
    .charmap $57, $F8 ; 'W'
    .charmap $4F, $F9 ; 'O'
    .charmap $4E, $FA ; 'N'
    .charmap $4C, $FB ; 'L'
    .charmap $41, $FC ; 'A'
    .charmap $53, $FD ; 'S'
    .charmap $54, $FE ; 'T' (triggers PPUADDR seek -> $1800)
    .charmap $52, $80 ; 'R'
    .charmap $43, $81 ; 'C'
    .charmap $45, $82 ; 'E'
.endmacro

; Shared Row 0 + Row 1 of all six course intro banners ("TIME TO FINISH").
.macro overlay_intro_header
    OverlayIntroCommonCharmap
    nt_blank 26
    nt_eol
    nt_blank 5
    .byte "TIME"
    nt_blank 1
    .byte "TO"
    nt_blank 1
    .byte "FINISH"
    nt_blank 7
    nt_eol
.endmacro

; Course Row 2 + Row 3: blue course name via unique-letter subset, yellow suffix, trailing blank row.
.macro overlay_intro_footer lead, charset, base, course_name, suffix, trail
    overlay_map_subset charset, base
    nt_blank lead
    .byte course_name
    OverlayIntroCommonCharmap
    nt_blank 1
    .byte suffix
    nt_blank trail
    nt_eol
    nt_blank 26
    nt_end
    MarbleUiAsciiMap
.endmacro

overlay_streams:
    .word overlay_intro_practice, overlay_intro_beginner, overlay_intro_intermediate, overlay_intro_aerial
    .word overlay_intro_silly, overlay_intro_ultimate, overlay_box_timeout, overlay_box_timeout
    .word overlay_box_game_over, overlay_silly_banner, overlay_box_player_ready, overlay_box_player_ready
    .word overlay_box_bonus_solo, overlay_box_bonus_solo, overlay_box_bonus_both, overlay_box_pause
    .word overlay_box_winner_bonus, overlay_box_winner_bonus
    .assert * - overlay_streams = (OVERLAY_EXTRA_TIME_R + 1) * 2, error, "overlay_streams table size"

; 2P previous-race winner +5s bonus blank panel (5 rows x 11 tiles).
overlay_box_winner_bonus:
    overlay_blank_box 5, $0B

; "WON / LAST / RACE +" sprite caption (2P previous-race winner +5s award).
    OverlayWinnerCharmap
caption_won_last_race:
    caption_blank
    caption_line $10, "WON"
    caption_line $10, "LAST"
    caption_line $10, "RACE +"
    caption_end
    MarbleUiAsciiMap

; Pause blank panel (5 rows x 12 tiles).
overlay_box_pause:
    overlay_blank_box 5, $0C

; "PAUSE" sprite caption.
    OverlayCaptionCharmap
caption_pause:
    caption_blank
    caption_blank
    caption_line $1C, "PAUSE"
    caption_end
    MarbleUiAsciiMap

; Silly course banner: "EVERYTHING YOU KNOW IS WRONG" (chains directly into overlay_intro_silly).
    OverlaySillyCharmap
overlay_silly_banner:
    nt_attrs8 $F0, $F0, $F0, $F0, $F0, $F0, $F0, $F0
    nt_blank 32
    nt_eol
    nt_blank 2
    .byte "EVERYTHING"
    nt_blank 1
    .byte "YOU"
    nt_blank 1
    .byte "KNOW"
    nt_blank 1
    .byte "IS"
    nt_blank 1
    .byte "WRONG"
    nt_blank 1
    nt_eol
    nt_blank 32
    nt_end
    MarbleUiAsciiMap

; Two-player finish blank panel (8 rows x 26 tiles).
overlay_box_bonus_both:
    overlay_blank_box 8, $1A

; Post-intro sprite captions and start-of-race countdown lines.
    OverlayCaptionCharmap

; "TIME / TIME / BONUS / BONUS" two-player finish caption (trailing x_off=$98 seeds P2 digit X).
caption_bonus_both:
    caption_blank
    caption_line $24, "TIME"
    caption_line $9C, "TIME"
    caption_line $20, "BONUS"
    caption_line $98, "BONUS"
    caption_blank $98
    caption_end

; Solo finish blank panel (7 rows x 11 tiles).
overlay_box_bonus_solo:
    overlay_blank_box 7, $0B

; "TIME / BONUS" solo finish caption (trailing x_off=$20 seeds bonus digit X).
caption_bonus_solo:
    caption_blank
    caption_line $24, "TIME"
    caption_blank
    caption_line $20, "BONUS"
    caption_blank $20
    caption_end

; Player-ready blank panel (6 rows x 10 tiles).
overlay_box_player_ready:
    overlay_blank_box 6, $0A

; "RIGHT / PLAYER" caption.
caption_right_player:
    caption_blank
    caption_line $1C, "RIGHT"
    caption_line $18, "PLAYER"
    caption_blank
    caption_end

; "LEFT / PLAYER" caption.
caption_left_player:
    caption_blank
    caption_line $20, "LEFT"
    caption_line $18, "PLAYER"
    caption_blank
    caption_end

; Start-of-race countdown captions: "READY", "SET", "GO!".
caption_countdown_ready:
    caption_line $1C, "READY"
    caption_end

caption_countdown_set:
    caption_line $24, "SET"
    caption_end

caption_countdown_go:
    caption_line $24, "GO!"
    caption_end

; Game-over blank panel (6 rows x 14 tiles).
overlay_box_game_over:
    overlay_blank_box 6, $0E

; "OUT OF TIME / GAME OVER" captions (centered, P2 right, P1 left).
caption_game_over:
    caption_blank
    caption_line $28, "OUT OF"
    caption_line $30, "TIME"
    caption_blank
    caption_line $1C, "GAME OVER"
    caption_end

caption_timeout_right:
    caption_blank
    caption_line $24, "OUT OF"
    caption_line $2C, "TIME"
    caption_blank
    caption_line $18, "GAME OVER"
    caption_end

; Out-of-time blank panel (6 rows x 13 tiles).
overlay_box_timeout:
    overlay_blank_box 6, $0D

; Separate ROM copy identical to caption_timeout_right (for OVERLAY_OUT_LEFT).
caption_timeout_left:
    caption_blank
    caption_line $24, "OUT OF"
    caption_line $2C, "TIME"
    caption_blank
    caption_line $18, "GAME OVER"
    caption_end

    MarbleUiAsciiMap

; Course intro banners: "TIME TO FINISH <PRACTICE|BEGINNER|INTERMEDIATE|AERIAL|SILLY|ULTIMATE> RACE:[+]".
overlay_intro_practice:
    nt_attrs8 $00, $FF, $FF, $FF, $FF, $FF, $FF, $00
    overlay_intro_header
    overlay_intro_footer 6, "PRACTIE", $8C, "PRACTICE", "RACE:", 6

overlay_intro_beginner:
    nt_attrs8 $00, $FF, $FF, $FF, $FF, $FF, $FF, $00
    overlay_intro_header
    overlay_intro_footer 6, "BEGINR", $8D, "BEGINNER", "RACE:", 6

overlay_intro_intermediate:
    nt_attrs8 $00, $FF, $FF, $FF, $FF, $FF, $FF, $00
    overlay_intro_header
    overlay_intro_footer 2, "INTERMDA", $8B, "INTERMEDIATE", "RACE:+", 5

overlay_intro_aerial:
    nt_attrs8 $00, $FF, $FF, $FF, $FF, $FF, $FF, $55
    overlay_intro_header
    overlay_intro_footer 8, "AERIL", $8E, "AERIAL", "RACE:+", 5

overlay_intro_silly:
    nt_attrs16 $05, $F0, $F0, $F0, $F0, $F0, $F1, $00, $00, $0F, $0F, $0F, $0F, $0F, $0F, $00
    overlay_intro_header
    overlay_intro_footer 9, "SILY", $8F, "SILLY", "RACE:+", 5

overlay_intro_ultimate:
    nt_attrs8 $00, $FF, $FF, $FF, $FF, $FF, $FF, $55
    overlay_intro_header
    overlay_intro_footer 6, "ULTIMAE", $8C, "ULTIMATE", "RACE:+", 5

overlay_start_y:  .byte $38, $38, $38, $38, $40, $38, $90, $90, $A0, $80, $A0, $A0, $40, $40, $40, $58
    .byte $40, $40
unused_overlay_row_heights:
    .byte $04, $04, $04, $04, $04, $04, $09, $09, $06, $03, $06, $06, $07, $07, $08, $03, $05, $05

overlay_start_col:  .byte $03, $03, $03, $03, $03, $03, $02, $11, $09, $00, $04, $12, $03, $12, $03, $0A
    .byte $01, $14
unused_overlay_columns:
    .byte $01, $01, $01, $01, $01, $01, $01, $03, $02, $00, $00, $00, $00, $00
    .byte $00, $00, $00, $00, $06, $06, $06, $06, $06, $06, $04, $04, $08, $08, $00, $00
    .byte $00, $00, $00, $00, $00, $00, $01, $01, $01, $01, $01, $01, $FF, $FF, $01, $01
    .byte $01, $01, $01, $01, $01, $01, $01, $01

overlay_left_edge:  .byte $18, $18, $18, $18, $18, $18, $08, $80, $40, $00, $18, $88, $10, $88, $10, $50
    .byte $08, $A0

overlay_right_edge:  .byte $E0, $E0, $E0, $E0, $E0, $E0, $80, $F8, $D8, $FF, $78, $C8, $80, $F8, $F8, $B8
    .byte $68, $FF

overlay_top_edge:  .byte $2F, $2E, $2F, $2F, $2F, $2F, $87, $87, $97, $97, $97, $97, $37, $37, $37, $4F
    .byte $37, $37

overlay_bottom_edge:  .byte $57, $56, $57, $57, $57, $57, $CF, $CF, $C7, $C7, $C7, $C7, $7F, $7F, $7F, $7F
    .byte $5F, $5F

; Initial Sprite-0 OAM entry copied to ram_oam[0..3] in course_setup.s.
overlay_settings:  oam_entry $D7, $C0, OAM_PAL_1, 0

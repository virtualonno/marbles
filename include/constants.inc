; Marble Madness shared game constants and subsystem definitions.
; This file does not alter the caller's character mapping.
.ifndef MARBLE_CONSTANTS_INC
MARBLE_CONSTANTS_INC = 1

; AxROM PRG bank assignments (selected via bank_call / bank_bus_table).
.enum
    BANK_MAIN = 0
    BANK_COLLISION
    BANK_COURSE
    BANK_AUDIO
.endenum
AXROM_PAGE_BIT = AXROM_VRAM_PAGE1

; Course identifiers (six retail courses, Practice through Ultimate).
.enum
    COURSE_PRACTICE = 0
    COURSE_BEGINNER
    COURSE_INTERMEDIATE
    COURSE_AERIAL
    COURSE_SILLY
    COURSE_ULTIMATE
    COURSE_COUNT
.endenum

.macro COURSE_SIDE_LIMITS
    .byte 75, 128, 106, 111, 123, 104
.endmacro

; Overlay banner / prompt IDs ($FF means no active overlay).
OVERLAY_NONE = $FF
.enum
    OVERLAY_OUT_LEFT = $06
    OVERLAY_OUT_RIGHT
    OVERLAY_GAME_OVER
    OVERLAY_SILLY
    OVERLAY_LEFT_READY
    OVERLAY_RIGHT_READY
    OVERLAY_BONUS_LEFT
    OVERLAY_BONUS_RIGHT
    OVERLAY_BONUS_BOTH
    OVERLAY_PAUSE
    OVERLAY_EXTRA_TIME_L
    OVERLAY_EXTRA_TIME_R
.endenum

; Entity slot pool (slots 0..1 are players; slots 2..7 are dynamic spawns).
PLAYER_COUNT      = 2
OBJECT_SLOT_COUNT = 8
FIRST_SPAWN_SLOT  = PLAYER_COUNT
.enum
    STATE_INACTIVE         = $00
    STATE_PLAYER           = $01
    STATE_FINISH_SPRITE    = $03
    STATE_SHATTER_FALL     = $07
    STATE_SHATTER_DEBRIS   = $08
    STATE_RESPAWN          = $09
    STATE_CAPTOR           = $0A
    STATE_REENTRY_WAIT     = $0B
    STATE_CAPTURED         = $0C
    STATE_PATH_MOVER       = $10
    STATE_PATH_AIRBORNE
    STATE_PATH_LANDING
    STATE_PATH_REVERSING
    STATE_DEFERRED_ANIM    = $14
    STATE_PRACTICE_FIXED_A = $16
    STATE_PRACTICE_FIXED_B = $17
    STATE_MARBLE_MOVER     = $18
    STATE_WAIT_PATH_STOP   = $1A
    STATE_TRANSFER_START   = $1B
    STATE_TRANSFER_FINISH
    STATE_CAPTOR_HOLDING
    STATE_REENTRY_SELECT
    STATE_SILLY_FIXED      = $1F
    STATE_SILLY_AXIS       = $20
    STATE_SILLY_DIR        = $21
    STATE_ADVANCE_ANIM     = $22
    STATE_MOVING_REENTRY   = $23
    STATE_FLASH            = $24
    STATE_TERMINAL_ANIM    = $25
    STATE_REENTRY_HIT      = $26
    STATE_GROUP_DRAW       = $27
    STATE_CONTACT_HAZARD   = $28
    STATE_MOVING_PRESS     = $29
    STATE_CRUSHED          = $2A
    STATE_FALLOUT_A        = $2B
    STATE_FALLOUT_B        = $2C
    STATE_GROUP_ASSIGN     = $2D
.endenum

; PPU memory bases, OAM, drawing, HUD, scoring, and gameplay constants.
PPU_PALETTE           = PPU_PALETTE_BG
PPU_SCREEN_HEIGHT     = $F0 ; 240 visible scanlines (mod-240 vertical scroll wrap)
NT_ROW_COUNT          = $1E ; 30 nametable tile rows (0..29)
VIEWPORT_TILE_ROWS    = $1C ; 28 visible tile rows for animated-rectangle clipping
OAM_HIDE_Y            = $F8
DRAW_REENTRY_ORBIT    = $30
DRAW_AERIAL_GRID      = $5F
SCORE_GLYPH_WIDTH     = 7
SCORE_BASE            = 100 ; Base-100 limb radix for 6-digit scores and decimal division
HIGH_SCORE_COUNT      = 10
PLAYER_NAME_LEN       = 6
RESULT_PARTICLE_COUNT = 32
RESULT_AXIS_STRIDE    = $A0

; Race clock, respawn/bonus budget, physics stun, wand, and overlay pacing constants.
MAX_RACE_TIME           = 99  ; Maximum clamped race clock seconds (99; overflow check is + 1)
RACE_SECOND_FRAMES      = 70  ; Frame ticks per 1-second race clock decrement (mod-8 gated)
LOW_TIME_WARNING        = 5   ; Remaining seconds threshold (< 5) triggering flashing timer attributes
RESULTS_BONUS_BASE      = 20  ; $14: finish bonus base (20,000 pts) and ram_respawn_count cap (20 - respawns >= 0)
SHATTER_FALL_TICKS      = 24  ; $18: airborne ticks before a hard landing shatters the marble
LANDING_DIZZY_BASE      = 70  ; $46: base dizzy stun ticks added to airborne ticks on landing
HARD_LANDING_DIZZY_BONUS = 25 ; $19: extra dizzy ticks on a survivable hard landing launch
HAZARD_DIZZY_DURATION   = 30  ; $1E: dizzy stun ticks inflicted by contact hazards
SHATTER_DEBRIS_END      = $1B ; Final shatter-debris phase before transitioning to STATE_RESPAWN
WAND_RACE_BUDGET        = 3   ; Max magic-wand bonus appearances per game
WAND_TIMER_MASK         = $7F ; 128-frame magic-wand freeze/award duration mask
WAND_TIME_BONUS         = 10  ; Seconds granted when magic-wand animation completes
OVERLAY_STEP_DISMISS    = $08 ; zp_overlay_step entry value for post-overlay dismissal/glyph upload
OVERLAY_STEP_FINISH     = $11 ; zp_overlay_step value to skip glyph reload on unpause
COUNTDOWN_DURATION      = $30 ; zp_overlay_phase limit cycling READY / SET / GO!
TIMEOUT_BANNER_DURATION = $4B ; zp_overlay_phase hold duration (75 ticks) for Out of Time / Game Over
BONUS_BANNER_DURATION   = $32 ; zp_overlay_phase hold duration (50 ticks) for finish bonus & results tally

; UI, HUD, and name-entry tile/grid constants.
UI_TILE_DASH            = $1A ; BG UI font '-' (loaded over slot $1A via CHR_DESC_DASH_GLYPH)
UI_TILE_DIGIT_ZERO      = $1B ; BG UI font '0'..'9' ($1B..$24)
UI_TILE_UNDERSCORE      = $24 ; Name-entry placeholder / blinking cursor glyph
UI_TILE_COMMA           = $25 ; BG UI thousands separator ','
UI_TILE_HASH            = $26 ; Rankings '#' rank prefix tile
UI_TILE_COPYRIGHT       = $97 ; BG UI copyright '(C)' tile (encoded as '%' in text resources)
UI_TILE_PERIOD          = $98 ; BG UI period '.' tile
HUD_TILE_COMMA          = $C1 ; In-race HUD score OAM sprite ','
HUD_TILE_DIGIT_ZERO     = $C2 ; In-race HUD score OAM sprite '0'..'9' ($C2..$CB)
BONUS_TILE_DIGIT_ZERO   = $20 ; Post-course time-bonus sprite digit '0'..'9' ($20..$29)
BONUS_TILE_COMMA        = $2A ; Post-course time-bonus sprite ','
DIZZY_STAR_TILE_BASE    = $7C ; Base OAM tile for the four dizzy-star sprites ($7C..$7F)
NAME_GRID_MAX_X         = $90 ; Rightmost column (6 * 24) on 7x4 name-entry keyboard
NAME_GRID_MAX_Y         = $48 ; Bottom row (3 * 24) on 7x4 name-entry keyboard
NAME_KEY_RUB            = $1A ; Key index 26 ("RUB" backspace) after A..Z (0..25)
NAME_KEY_END            = $1B ; Key index 27 ("END" confirm)

; Course gimmick state-machine bounds (Intermediate waves and Ultimate shifting floor).
INTERM_WAVE_PHASES      = $2E ; 46-phase Intermediate wave cycle
INTERM_WAVE_GAP         = $16 ; 22-phase spacing before second Intermediate wave activates
INTERM_WAVE_RECT_BASE   = $06 ; First animated rectangle ID for Intermediate waves
ULTIMATE_FLOOR_PHASES   = $17 ; 23-phase Ultimate moving-floor cycle
ULTIMATE_RECT_BASE      = $37 ; First animated rectangle ID (55) for Ultimate floor phases

; Aerial platform 6x6 cell grid and program bytecode opcodes (`src/bank2/aerial_groups.s`).
AERIAL_CELL_COUNT       = 36  ; $24: cells per 6x6 aerial platform grid (and cell-ID upper bound)
AERIAL_OP_REPEAT        = $40 ; $40 | count (1..$3F): begin repeat loop
AERIAL_OP_ANCHOR        = $50 ; $50 + .word x, y: set group world anchor
AERIAL_OP_END_REPEAT    = $7E ; Decrement repeat counter and branch back if nonzero
AERIAL_OP_RESTART       = $7F ; Jump program cursor back to offset 0
AERIAL_OP_DELAY         = $80 ; $80 | ticks (1..$7F): delay ticks (decremented immediately)

; Palette table offsets in `score_and_palette` (`src/bank0/score_and_palette.s`).
PAL_STRIDE_COURSE         = $18 ; 24 bytes per course (16 BG + 8 sprite colors; 6 courses = $00..$8F)
PAL_OFFSET_UI_RANKINGS    = $90 ; Title/menu/rankings/results UI palette (32 bytes at $90..$AF)
PAL_OFFSET_NAME_ENTRY     = $B0 ; Name-entry & control-layout palette (24 bytes at $B0..$C7)
PAL_OFFSET_PLAYER_SPRITES = $C0 ; Shared P1/P2 marble sprite palettes (8 bytes at $C0..$C7 -> $3F18..$3F1F)

; 4-bit isometric acceleration axis mask (`map_control_axes` -> `accelerate_actor_axes`).
AXIS_POS_Y = %00000001 ; Bit 0: +Y (screen down-left)
AXIS_POS_X = %00000010 ; Bit 1: +X (screen down-right)
AXIS_NEG_Y = %00000100 ; Bit 2: -Y (screen up-right)
AXIS_NEG_X = %00001000 ; Bit 3: -X (screen up-left)

; Path-follower / captor directional bytecode (`src/bank2/scroll_events.s`, `actor_sequences.s`, `path_actors.s`).
.enum
    PATH_NEG_X = 1
    PATH_NEG_Y
    PATH_POS_Y
    PATH_POS_X
.endenum
PATH_LOOP = $FF

; Actor-player overlap / collision modes passed in A -> zp_contact_mode (`test_player_contact`, `test_actor_overlap`).
CONTACT_MODE_BOUNCE_DOUBLE = $00 ; Separate both actors; double player push (enemy marble movers)
CONTACT_MODE_SEPARATE      = $01 ; Separate both actors; single player push (path movers, hazards, captor)
CONTACT_MODE_UNSCALED_HIT  = $80 ; Hit test only (no separation, unscaled Y gap: moving press)
CONTACT_MODE_LETHAL_HIT    = $FE ; Hit test only (no separation, doubled Y gap: landing smash / sweeper)
CONTACT_MODE_BONUS_HIT     = $FF ; Hit test only (no separation, doubled Y gap: Silly mover +3s pickup)

; Bank 1 terrain surface probe modes (`zp_probe_mode` in `surface_probe.s`).
PROBE_MODE_HEIGHT_ONLY  = $00 ; Compute surface Z only (checkpoint placement / spawn height)
PROBE_MODE_FULL_CONTACT = $FF ; Full collision, contact handler dispatch, and offscreen respawn check

; Score / time bonus event IDs (`apply_score_or_time_event` in `src/bank0/path_actors.s`).
EVENT_NONE = $FF
.enum
    EVENT_SCORE_1000 = 0 ; +1,000 pts (Practice finish / enemy marble fallout)
    EVENT_SCORE_2000     ; +2,000 pts (Beginner finish / transfer tubes)
    EVENT_SCORE_3000     ; +3,000 pts (Intermediate finish / surface bonus)
    EVENT_SCORE_4000     ; +4,000 pts (Aerial finish / Practice tube / surface bonus)
    EVENT_SCORE_5000     ; +5,000 pts (Silly finish / surface bonus)
    EVENT_SCORE_6000     ; +6,000 pts (Ultimate finish / surface bonus)
    EVENT_PENALTY_5_SEC  ; -5 sec offscreen penalty
    EVENT_BONUS_10_SEC   ; +10 sec time award
    EVENT_BONUS_3_SEC    ; +3 sec Silly mover bonus
.endenum
.assert EVENT_BONUS_10_SEC = 7, error, "EVENT_BONUS_10_SEC must be ID 7"

; Bank 2 screen resource IDs (`SCREEN_TABLE` in `src/bank2/screens.s`).
.enum
    SCREEN_HIGH_ROLLERS         = $00 ; "HIGH ROLLERS" ($21CA)
    SCREEN_TITLE_ATTRS          = $01 ; Title logo attributes ($23C0)
    SCREEN_TITLE_LOGO           = $02 ; Title logo nametable via PPU_BLOCK_LOGO_NT ($20B1)
    SCREEN_ONE_PLAYER           = $03 ; "1 PLAYER" ($224C)
    SCREEN_TWO_PLAYERS          = $04 ; "2 PLAYERS" ($228C)
    SCREEN_MENU_ATTRS           = $05 ; Title menu attributes ($23E0)
    SCREEN_PRESS_START          = $06 ; "PRESS START" ($230B)
    SCREEN_PRESS_START_BLANK    = $07 ; Blank erase for "PRESS START" ($230B)
    SCREEN_COPYRIGHT_TENGEN     = $08 ; "   (C) 1984 TENGEN  " ($2367)
    SCREEN_CURSOR_1P            = $09 ; 1P selector dot ($224A)
    SCREEN_CURSOR_2P            = $0A ; 2P selector dot ($224A)
    SCREEN_BOOT_PUBLISHER       = $0B ; "M I L T O N  B R A D L E Y" ($20C3)
    SCREEN_BOOT_PRESENTS        = $0C ; "PRESENTS" ($210C)
    SCREEN_BOOT_ATTRS           = $0D ; Boot splash logo attributes ($23D0)
    SCREEN_BOOT_LOGO            = $0E ; Boot splash logo via PPU_BLOCK_LOGO_NT ($2151)
    SCREEN_LICENSE_HEADER       = $0F ; Licensing scroll sequence start ($0F..$16, 8 lines)
    SCREEN_PLAYER_PREFIX        = $19 ; "PLAYER " ($20AC; followed by digit write at $1A)
    SCREEN_ENTER_NAME           = $1A ; "ENTER YOUR NAME." ($20E8)
    SCREEN_NAME_ATTRS_P1        = $1F ; Name/control attributes for P1 ($23C8)
    SCREEN_NAME_ATTRS_P2        = $20 ; Name/control attributes for P2 ($23C8)
    SCREEN_LICENSE_BOTTOM_ATTRS = $21 ; Licensing bottom attributes ($23F0)
    SCREEN_BOOT_BOTTOM_ATTRS    = $22 ; Boot splash bottom attributes ($23F0)
    SCREEN_RESULTS_CONGRATS     = $23 ; "CONGRATULATIONS" ($2068)
    SCREEN_RESULTS_LEFT_PLAYER  = $24 ; "LEFT PLAYER" ($20AB)
    SCREEN_RESULTS_RIGHT_PLAYER = $25 ; "RIGHT PLAYER" ($20AA)
    SCREEN_RESULTS_COMPLETED    = $26 ; "YOU HAVE COMPLETED THE ULTIMATE RACE!" ($20E7; sequence $26..$2C)
    SCREEN_RANKINGS_ATTRS       = $2D ; High-score rankings attributes ($23E0)
    SCREEN_BOOT_LICENSE_LINE    = $2E ; Boot splash Nintendo license line ($2385 US / $23A6 EU)
    SCREEN_CONTROL_PROMPT       = $2F ; "SELECT CONTROL TYPE" ($20E6)
    SCREEN_CONTROL_90           = $30 ; "A   90 deg" ($21ED)
    SCREEN_CONTROL_45           = $31 ; "B   45 deg" ($224D)
    SCREEN_CONTROL_90_BLANK     = $32 ; Blank erase for "A   90 deg" ($21ED)
    SCREEN_CONTROL_45_BLANK     = $33 ; Blank erase for "B   45 deg" ($224D)
    SCREEN_BOOT_CREDIT_TAIL     = $34 ; Boot credit tail ($34 "AMERICA INC." US; $34..$37 Rare credits EU)
.endenum
.assert SCREEN_TITLE_ATTRS + 1 = SCREEN_TITLE_LOGO, error, "title header sequence"
.assert SCREEN_ONE_PLAYER + 1 = SCREEN_TWO_PLAYERS && SCREEN_TWO_PLAYERS + 1 = SCREEN_MENU_ATTRS, error, "title menu sequence"
.assert (SCREEN_PRESS_START | 1) = SCREEN_PRESS_START_BLANK && SCREEN_PRESS_START_BLANK + 1 = SCREEN_COPYRIGHT_TENGEN, error, "press-start blink & copyright sequence"
.assert SCREEN_CURSOR_1P + 1 = SCREEN_CURSOR_2P, error, "1P/2P cursor IDs must be consecutive"
.assert SCREEN_BOOT_PUBLISHER + 1 = SCREEN_BOOT_PRESENTS && SCREEN_BOOT_PRESENTS + 1 = SCREEN_BOOT_ATTRS && SCREEN_BOOT_ATTRS + 1 = SCREEN_BOOT_LOGO, error, "boot splash sequence"
.assert SCREEN_PLAYER_PREFIX + 1 = SCREEN_ENTER_NAME, error, "name-entry player digit injection check"
.assert SCREEN_NAME_ATTRS_P1 + 1 = SCREEN_NAME_ATTRS_P2, error, "P1/P2 name-entry attributes must be consecutive"
.assert SCREEN_RESULTS_CONGRATS + 1 = SCREEN_RESULTS_LEFT_PLAYER && SCREEN_RESULTS_LEFT_PLAYER + 1 = SCREEN_RESULTS_RIGHT_PLAYER, error, "results banner sequence"
.assert (SCREEN_CONTROL_90 | 1) = SCREEN_CONTROL_45 && (SCREEN_CONTROL_90 | 2) = SCREEN_CONTROL_90_BLANK && (SCREEN_CONTROL_90 | 3) = SCREEN_CONTROL_45_BLANK, error, "control-type blink bit-trick"

; Fixed directory and buffer dimensions.
RECTANGLE_COUNT         = 101
MASK_COLUMNS_PER_COURSE = 32
MASK_SHAPE_COUNT        = 101
DRAW_ID_PAGE_ONE_A      = $67
DRAW_POINTER_COUNT      = 109
AUDIO_COMMAND_COUNT     = 19

; Structured record layouts for OAM, CHR descriptors, course headers, scores, and audio slots.
.struct OamEntry
    y_pos .byte
    tile  .byte
    attr  .byte
    x_pos .byte
.endstruct

.struct ChrDescriptor
    src_ptr .addr
    ppu_hi  .byte
    ppu_lo  .byte
    count   .byte
.endstruct

.struct CourseHeader
    nt_rows_lo     .addr
    attr_rows      .addr
    sprite_rows_lo .addr
    events         .addr
    nt_rows_hi     .addr
    sprite_rows_hi .addr
.endstruct

.struct ScoreRow
    name  .res 6
    score .res 3
.endstruct

; Bank 3 audio voice record layouts (4-byte stride per voice; slots 0..3 music, 4..7 SFX).
.struct VoiceSlot
    kind   .byte ; Bit 7 = music voice; low bits = active SFX ID (0 = idle).
    timer  .byte ; Music note tick countdown, or packed SFX reload/countdown nibbles.
    pc_lo  .byte ; Current sequence/SFX bytecode stream pointer low.
    pc_hi  .byte ; Current sequence/SFX bytecode stream pointer high.
.endstruct

.struct VoiceRegs
    control          .byte ; APU $4000/$4004/$4008/$400C duty/volume control template.
    sweep            .byte ; APU $4001/$4005 sweep register shadow.
    period_lo        .byte ; APU $4002/$4006/$400A/$400E timer period low byte.
    period_hi_length .byte ; APU $4003/$4007/$400B/$400F length counter + period high 3 bits.
.endstruct

.struct VoiceReturn
    ret_lo    .byte ; Repeat-call return pointer low.
    ret_hi    .byte ; Repeat-call return pointer high.
    repeats   .byte ; Remaining repeat iterations before returning.
    phrase_lo .byte ; Music: phrase restart pointer low; SFX: stream byte index Y.
.endstruct

.struct VoiceCommand
    duration_mode .byte ; Negative = explicit duration byte follows each note; >= 0 = short mode.
    level         .byte ; Current 5-bit volume/envelope level byte.
    level_param   .byte ; Fade delay counter or tremolo extent.
    pending_sfx   .byte ; Queued SFX ID waiting to start on this channel.
.endstruct

.struct VoiceVibrato
    extent    .byte ; Signed vibrato amplitude limit (0 = vibrato disabled).
    half_left .byte ; Remaining steps until vibrato direction flips.
    reload    .byte ; Interval reload between vibrato steps.
    clock     .byte ; Interval countdown until next vibrato step.
.endstruct

.struct VoiceMod
    vib_delta   .byte ; Current signed vibrato period delta per step.
    bend_reload .byte ; Pitch-bend step interval reload (0 = pitch bend disabled).
    level_clock .byte ; Volume fade/tremolo countdown timer.
    bend_clock  .byte ; Pitch-bend interval countdown timer.
.endstruct

.struct VoiceBend
    steps_left  .byte ; Remaining pitch-bend steps before stopping.
    delay       .byte ; Initial delay ticks before pitch bend begins.
    delta       .byte ; Signed period delta applied on each bend step.
    invert_left .byte ; Remaining initial sign-inverted steps before normal delta.
.endstruct

.struct VoiceEnvelope
    target_or_step .byte ; Fade target level or signed tremolo step.
    tremolo_left   .byte ; Remaining tremolo steps in current half-cycle.
    mode           .byte ; 0 = off, 1 = linear fade, 2 = tremolo.
    reload         .byte ; Interval reload for fade/tremolo updates.
.endstruct

OAM_DYNAMIC_START   = 13 * .sizeof(OamEntry) ; $34: first OAM slot after sprite-0 + 12 HUD timer sprites
CHR_REC_SIZE        = .sizeof(ChrDescriptor)
COURSE_HEADER_BYTES = .sizeof(CourseHeader)
SCORE_ROW_BYTES     = .sizeof(ScoreRow)

; Bank 2 glyph_descriptors byte offsets (index * CHR_REC_SIZE) for 1-bpp CHR uploads (`src/bank2/chr_upload.s`).
CHR_DESC_INTRO_FONT         = 0  * CHR_REC_SIZE ; $00: glyph_set_00 -> $1A50 (27 tiles, ':' + A..Z)
CHR_DESC_PRACTICE_TITLE     = 1  * CHR_REC_SIZE ; $05: glyph_set_01 ("PRACTIE")
CHR_DESC_DIZZY_STARS        = 2  * CHR_REC_SIZE ; $0A: glyph_set_02 -> $17C0 (4 dizzy star tiles)
CHR_DESC_MENU_FONT_P0       = 3  * CHR_REC_SIZE ; $0F: glyph_set_03 -> $0010 (44 tiles, plane 0)
CHR_DESC_BEGINNER_TITLE     = 4  * CHR_REC_SIZE ; $14: glyph_set_04 ("BEGINR")
CHR_DESC_INTERMEDIATE_TITLE = 5  * CHR_REC_SIZE ; $19: glyph_set_05 ("INTERMDA")
CHR_DESC_AERIAL_TITLE       = 6  * CHR_REC_SIZE ; $1E: glyph_set_06 ("AERIL")
CHR_DESC_SILLY_TITLE        = 7  * CHR_REC_SIZE ; $23: glyph_set_07 ("SILYEVRTHNGKOUW")
CHR_DESC_ULTIMATE_TITLE     = 8  * CHR_REC_SIZE ; $28: glyph_set_08 ("ULTIMAE")
CHR_DESC_COURSE_TITLE_END   = 9  * CHR_REC_SIZE ; $2D: exclusive upper bound for course title range ($14..$28)
CHR_DESC_PLUS_GLYPH_1680    = 9  * CHR_REC_SIZE ; $2D: glyph_set_09 -> $1680 (1 '+' tile)
CHR_DESC_BONUS_POPUP_GLYPHS = 10 * CHR_REC_SIZE ; $32: glyph_set_10 -> $1560 (11 bonus popup tiles)
CHR_DESC_COPYRIGHT_PERIOD   = 11 * CHR_REC_SIZE ; $37: glyph_set_11 -> $0970 (2 tiles: '(C)', '.')
CHR_DESC_INTRO_LETTER_C     = 12 * CHR_REC_SIZE ; $3C: glyph_set_12 -> $1BF0 (1 'C' tile)
CHR_DESC_DASH_GLYPH         = 13 * CHR_REC_SIZE ; $41: glyph_set_13 -> $01A0 (1 '-' tile)
CHR_DESC_AMPERSAND_GLYPH    = 14 * CHR_REC_SIZE ; $46: glyph_set_14 -> $0180 (1 '&' tile)
CHR_DESC_EXCLAMATION_GLYPH  = 17 * CHR_REC_SIZE ; $55: glyph_set_17 -> $00A0 (1 '!' tile)
CHR_DESC_COLON_GLYPH        = 18 * CHR_REC_SIZE ; $5A: glyph_set_00 -> $00B0 (1 ':' tile)
CHR_DESC_LOGO_TILES         = 26 * CHR_REC_SIZE ; $82: glyph_set_26 -> $0270 (65 title logo tiles)
CHR_DESC_NAME_RUB_END       = 30 * CHR_REC_SIZE ; $96: glyph_set_30 -> $01E0 (7 tiles: RUB, END, '_')
CHR_DESC_MENU_FONT_P1       = 31 * CHR_REC_SIZE ; $9B: glyph_set_03 -> $0680 (44 tiles, plane 1)
CHR_DESC_MENU_FONT_P2       = 32 * CHR_REC_SIZE ; $A0: glyph_set_03 -> $0A00 (44 tiles, both planes)
CHR_DESC_RACE_COMMON_GLYPHS = 33 * CHR_REC_SIZE ; $A5: glyph_set_33 ("WONLASTRCE@")
CHR_DESC_WINNER_PLUS_GLYPH  = 34 * CHR_REC_SIZE ; $AA: glyph_set_09 -> $18A0 (1 '+' winner caption tile)
CHR_DESC_DEGREE_GLYPH       = 35 * CHR_REC_SIZE ; $AF: glyph_set_35 -> $01A0 (1 degree sign tile)
.ifdef VERSION_EU
CHR_DESC_PAL_SLASH_GLYPH    = 36 * CHR_REC_SIZE ; $B4: pal_glyph_set_36 -> $0110 (1 '/' tile for PAL Rare credit)
.endif

; Bank 3 ppu_block_descriptors byte offsets (index * CHR_REC_SIZE) for 2-bpp CHR/NT blocks (`src/bank3/ppu_blocks.s`).
PPU_BLOCK_COMMON_BG         = 0  * CHR_REC_SIZE ; $00: RLE -> $0010 (255 common BG tiles)
PPU_BLOCK_PRACTICE_OBJ      = 1  * CHR_REC_SIZE ; $05: RLE -> $1010 (48 tiles; tiles $130C+ overlap Bank 3 audio)
PPU_BLOCK_HUD_DIGITS        = 2  * CHR_REC_SIZE ; $0A: raw -> $1D00 (40 HUD digit tiles)
PPU_BLOCK_HUD_COMMON        = 3  * CHR_REC_SIZE ; $0F: raw -> $1C10 (11 HUD tiles; matches APU_ENABLE_ALL_MELODY)
PPU_BLOCK_AERIAL_EXTRA      = 4  * CHR_REC_SIZE ; $14: RLE -> $1200 (53 Aerial sprite tiles)
PPU_BLOCK_COMMON_OBJ_1930   = 5  * CHR_REC_SIZE ; $19: RLE -> $1930 (18 common sprite tiles)
PPU_BLOCK_COMMON_OBJ_1690   = 6  * CHR_REC_SIZE ; $1E: RLE -> $1690 (19 common sprite tiles)
PPU_BLOCK_INTERM_ULT_EXTRA  = 7  * CHR_REC_SIZE ; $23: RLE -> $1200 (31 Intermediate/Ultimate tiles)
PPU_BLOCK_COURSE_EXTRA_13F0 = 8  * CHR_REC_SIZE ; $28: RLE -> $13F0 (13 Beginner/Interm/Ultimate tiles)
PPU_BLOCK_COMMON_OBJ_1610   = 9  * CHR_REC_SIZE ; $2D: RLE -> $1610 (7 common sprite tiles)
PPU_BLOCK_ULTIMATE_EXTRA    = 10 * CHR_REC_SIZE ; $32: raw -> $1610 (4 Ultimate override tiles)
PPU_BLOCK_MENU_UI           = 11 * CHR_REC_SIZE ; $37: raw -> $0990 (1 menu selector dot tile)
PPU_BLOCK_HUD_1A70          = 12 * CHR_REC_SIZE ; $3C: RLE -> $1A70 (3 HUD tiles)
PPU_BLOCK_HUD_1AF0          = 13 * CHR_REC_SIZE ; $41: RLE -> $1AF0 (3 HUD tiles)
PPU_BLOCK_HUD_1B50          = 14 * CHR_REC_SIZE ; $46: RLE -> $1B50 (2 HUD tiles)
PPU_BLOCK_HUD_1BC0          = 15 * CHR_REC_SIZE ; $4B: RLE -> $1BC0 (3 HUD tiles)
PPU_BLOCK_PRACTICE_EXTRA    = 16 * CHR_REC_SIZE ; $50: RLE -> $1200 (12 Practice extra tiles)
PPU_BLOCK_BEGINNER_EXTRA    = 17 * CHR_REC_SIZE ; $55: RLE -> $14C0 (8 Beginner extra tiles)
PPU_BLOCK_BEGINNER_OBJ      = 18 * CHR_REC_SIZE ; $5A: RLE -> $1010 (31 Beginner sprite tiles)
PPU_BLOCK_INTERMEDIATE_OBJ  = 19 * CHR_REC_SIZE ; $5F: RLE -> $1010 (31 Intermediate sprite tiles)
PPU_BLOCK_AERIAL_OBJ        = 20 * CHR_REC_SIZE ; $64: RLE -> $1010 (31 Aerial sprite tiles)
PPU_BLOCK_SILLY_OBJ         = 21 * CHR_REC_SIZE ; $69: RLE -> $11F0 (47 Silly sprite tiles)
PPU_BLOCK_ULTIMATE_OBJ      = 22 * CHR_REC_SIZE ; $6E: RLE -> $1010 (32 Ultimate sprite tiles)
PPU_BLOCK_LOGO_NT           = 24 * CHR_REC_SIZE ; $78: RLE -> caller PPUADDR (20-row logo nametable)
PPU_BLOCK_RESULTS_SPRITES   = 25 * CHR_REC_SIZE ; $7D: raw -> $1F00 (12 bouncing results marble tiles)
VOICE_STRIDE        = .sizeof(VoiceRegs)
AUDIO_FX_BIAS       = 4 * VOICE_STRIDE
AUDIO_SLOTS_END     = 8 * VOICE_STRIDE
SFX_SLOT_SQ1        = AUDIO_FX_BIAS
SFX_SLOT_SQ2        = AUDIO_FX_BIAS + VOICE_STRIDE
SFX_SLOT_TRI        = AUDIO_FX_BIAS + 2 * VOICE_STRIDE
SFX_SLOT_NOISE      = AUDIO_FX_BIAS + 3 * VOICE_STRIDE

.assert .sizeof(OamEntry) = 4, error, "OAM DMA entry must be 4 bytes"
.assert .sizeof(ScoreRow) = 9 && (ScoreRow::score - ScoreRow::name) = PLAYER_NAME_LEN, error, "High-score row must be 9 bytes (6-byte name + 3-byte score)"
.assert .sizeof(VoiceSlot) = 4 && .sizeof(VoiceRegs) = 4, error, "Audio voice stride must be 4 bytes"

; Music song selectors (slot 8 is a null-pointer row, not a stop command).
.enum
    SONG_PRACTICE       = COURSE_PRACTICE
    SONG_BEGINNER
    SONG_INTERMEDIATE
    SONG_AERIAL
    SONG_SILLY
    SONG_ULTIMATE
    SONG_RESULTS
    SONG_PRACTICE_INTRO
    SONG_TIMEOUT        = 9
    SONG_BONUS_END
.endenum

; Sound effect selectors (even byte offsets into the SFX pointer table).
.enum
    SFX_IMPACT_1  = $02
    SFX_IMPACT_2  = $04
    SFX_AXIS_FLIP = $06
    SFX_FINISH_P1 = $08
    SFX_FINISH_P2 = $0A
    SFX_MUTE      = $0C
    SFX_COLLISION = $0E
    SFX_BOUNCE    = $10
    SFX_CAPTURE   = $12
    SFX_TRANSFER  = $14
.endenum

; Audio sequencer opcodes ($00-$12); bit 7 set ($80+) encodes a music note.
.enum
    SEQ_END = $00
    SEQ_JUMP
    SEQ_FX_EVEN
    SEQ_YIELD
    SEQ_PATCH
    SEQ_REPEAT_CALL
    SEQ_NEXT_RETURN
    SEQ_SHORT_NOTES
    SEQ_LONG_NOTES
    SEQ_APU_PRESET
    SEQ_VIBRATO
    SEQ_VIBRATO_OFF
    SEQ_BEND_3
    SEQ_BEND_9
    SEQ_VOLUME
    SEQ_FADE
    SEQ_TREMOLO
    SEQ_MOD_OFF
    SEQ_ACCELERATE
.endenum
SEQ_NOTE_BASE = $80

; Audio sequencer voice-slot, envelope, period, and Silly-tempo constants (`src/bank3/audio_engine.s`).
VOICE_MUSIC_INIT  = $90 ; Bit 7 = music slot active; $10 = initial voice flags
LEVEL_MASK        = $1F ; 5-bit constant-volume + 4-bit volume level mask ($4000/$4004/$400C)
ENV_OFF           = $00
ENV_FADE          = $01
ENV_TREMOLO       = $02
SFX_RATE_MASK     = $0F ; Low nibble of SFX header byte 0 = frame divider
PERIOD_HI_MASK    = $07 ; Low 3 bits of APU period-high/length register ($4003/$4007/$400B)
LENGTH_MASK       = $F8 ; High 5 bits of APU period-high/length register (length counter load)
DURATION_EXPLICIT = $FF ; Negative ram_audio_cmd selects per-note explicit duration bytes
SILLY_ROW_END     = (SONG_SILLY + 1) * 8 ; Post-init zp_track_index selecting Silly's accelerating tempo
TEMPO_STEP        = 10  ; Fractional tempo increment added by SEQ_ACCELERATE ($12)
TEMPO_WRAP        = $66 ; Reload value after zp_tempo_increment wraps past 255

; Main NMI handler modes ($FF runs audio only; even offsets select main NMI handlers).
NMI_MODE_AUDIO_ONLY = $FF
NMI_MODE_ATTRACT    = $00
NMI_MODE_SCROLL     = $02
NMI_MODE_SELECT     = $04
NMI_MODE_TALLY      = $06
NMI_MODE_PATTERN    = $08
NMI_MODE_BOOT_TITLE = $0A
NMI_MODE_LICENSING  = $0C
NMI_MODE_NAME_ENTRY = $0E
NMI_MODE_RANKINGS   = $10
NMI_MODE_LAYOUT     = $12

; CHR block RLE control flags and tile size.
CHR_FLAG_RUNS  = $80
CHR_RUN_ONES   = $FF
CHR_TILE_BYTES = 16

; Screen descriptor mode flags and course row stream escape byte.
SCREEN_TEXT      = $80
SCREEN_PAIRS     = $40
SCREEN_ROWS_MASK = $3F
COURSE_ROW_ESC   = $FF
WAVE_PATCH_END   = 0

; Optional character map for UI tile IDs (restore ASCII map before emitting text).
.macro MarbleUiTileMap
    .charmap $20, $00
    .charmap $23, UI_TILE_HASH
    .charmap $25, UI_TILE_COPYRIGHT
    .charmap $2C, UI_TILE_COMMA
    .charmap $2E, UI_TILE_PERIOD
    .repeat 10, digit
        .charmap $30 + digit, UI_TILE_DIGIT_ZERO + digit
    .endrepeat
    .repeat 26, letter
        .charmap $41 + letter, 1 + letter
    .endrepeat
.endmacro

.macro MarbleUiAsciiMap
    .repeat 59, code
        .charmap $20 + code, $20 + code
    .endrepeat
.endmacro

; Nine-byte default high-score record: 6-character name + 3 base-100 score bytes.
.macro high_score name, points
    .assert points >= 0 && points <= 999999, error, "high_score points out of 6-digit base-100 range"
    .byte name
    .byte (points / 10000), (points / 100) - (points / 10000) * 100, points - (points / 100) * 100
.endmacro
.endif

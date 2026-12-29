; Bank 2 declarative course nametable RLE, attribute quad, and row-sprite macros
; (`src/bank2/scroll_decoder.s`).
;
; Nametable rows decode left-to-right into 32 tiles (`ram_scroll_row[31..0]`,
; uploaded in reverse order by `raster.s`). Escape byte `$FF` encodes
; `(recipe << 4) | count` where `count` is 1..15 output tiles (never 0, which
; would wrap `DEY` to 256 and trigger `@halt_row_overrun`).
.ifndef MARBLE_COURSE_MACROS_INC
MARBLE_COURSE_MACROS_INC = 1

; Row-sprite streams use the hardware OAM_* attribute flags from `include/nes.inc`.

; Course nametable RLE opcode nibbles (`$FF`, `(recipe << 4) | count`), shared with `src/bank2/scroll_decoder.s`.
ROW_COUNT_MASK      = $0F
ROW_OP_MASK         = $F0
ROW_OP_ALT_16       = $0
ROW_OP_BLANK        = $1
ROW_OP_FILL_20      = $2
ROW_OP_FILL_97      = $3
ROW_OP_CYCLE_ABC    = $4
ROW_OP_ASCENDING    = $5
ROW_OP_REPEAT       = $6
ROW_OP_FILL_D7      = $7
ROW_OP_ALT_AA       = $8
ROW_OP_ALT_F2       = $9
ROW_OP_ALT_49       = $A
ROW_OP_ALT_DD       = $B
ROW_OP_ALT_BLANK_D7 = $C
ROW_OP_FILL_50      = $D

ROW_CELLS .set 0

; Begins a self-contained 32-tile course nametable row checked by `row_end`.
.macro row_begin
    ROW_CELLS .set 0
.endmacro

; Verifies the preceding row macros expand to exactly 32 nametable tiles.
.macro row_end
    .assert ROW_CELLS = 32, error, "course nametable row must expand to exactly 32 tiles"
.endmacro

.macro _row_esc recipe, count
    .assert (count) >= 1 && (count) <= 15, error, "course row RLE count must be 1..15"
    .byte COURSE_ROW_ESC, (((recipe) << 4) | (count))
    ROW_CELLS .set ROW_CELLS + (count)
.endmacro

; Recipe $0: alternating tiles $16, $17 (`eor #$01`).
.macro row_alt16 count
    _row_esc ROW_OP_ALT_16, count
.endmacro

; Recipe $1: blank tile $00 fill.
.macro row_blank count
    _row_esc ROW_OP_BLANK, count
.endmacro

; Recipe $2: flat floor tile $20 fill.
.macro row_fill20 count
    _row_esc ROW_OP_FILL_20, count
.endmacro

; Recipe $3: edge/shadow tile $97 fill.
.macro row_fill97 count
    _row_esc ROW_OP_FILL_97, count
.endmacro

; Recipe $4: cycling three-tile border motif $0A, $0B, $0C.
.macro row_cycle_abc count
    _row_esc ROW_OP_CYCLE_ABC, count
.endmacro

; Recipe $5: ascending tile sequence starting at `first` (+1 per output tile).
.macro row_ascending count, first
    _row_esc ROW_OP_ASCENDING, count
    .byte first
.endmacro

; Recipe $6: repeat arbitrary tile `tile` `count` times.
.macro row_repeat count, tile
    _row_esc ROW_OP_REPEAT, count
    .byte tile
.endmacro

; Recipe $7: tile $D7 fill.
.macro row_fill_d7 count
    _row_esc ROW_OP_FILL_D7, count
.endmacro

; Recipe $8: alternating tiles $AA, $AB.
.macro row_alt_aa count
    _row_esc ROW_OP_ALT_AA, count
.endmacro

; Recipe $9: alternating tiles $F2, $F3.
.macro row_alt_f2 count
    _row_esc ROW_OP_ALT_F2, count
.endmacro

; Recipe $A: alternating tiles $49, $48 (`eor #$01` from $49).
.macro row_alt_49 count
    _row_esc ROW_OP_ALT_49, count
.endmacro

; Recipe $B: alternating tiles $DD, $DE (`eor #$03` from $DD).
.macro row_alt_dd count
    _row_esc ROW_OP_ALT_DD, count
.endmacro

; Recipe $C: alternating blank $00 and $D7 (`eor #$D7`).
.macro row_alt_blank_d7 count
    _row_esc ROW_OP_ALT_BLANK_D7, count
.endmacro

; Recipe $D/$E/$F default path: tile $50 fill (`recipe` defaults to ROW_OP_FILL_50 = $D).
.macro row_fill50 count, recipe
    .ifblank recipe
        _row_esc ROW_OP_FILL_50, count
    .else
        .assert (recipe) >= ROW_OP_FILL_50 && (recipe) <= $F, error, "row_fill50 recipe must be $D..$F"
        _row_esc recipe, count
    .endif
.endmacro

; Literal non-escape nametable tiles (up to 16 tiles per call; rejects $FF).
.macro row_lit t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15
    .assert (t0) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
    .byte t0
    ROW_CELLS .set ROW_CELLS + 1
    .ifnblank t1
        .assert (t1) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t1
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t2
        .assert (t2) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t2
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t3
        .assert (t3) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t3
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t4
        .assert (t4) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t4
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t5
        .assert (t5) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t5
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t6
        .assert (t6) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t6
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t7
        .assert (t7) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t7
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t8
        .assert (t8) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t8
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t9
        .assert (t9) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t9
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t10
        .assert (t10) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t10
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t11
        .assert (t11) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t11
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t12
        .assert (t12) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t12
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t13
        .assert (t13) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t13
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t14
        .assert (t14) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t14
        ROW_CELLS .set ROW_CELLS + 1
    .endif
    .ifnblank t15
        .assert (t15) <> COURSE_ROW_ESC, error, "row_lit cannot emit $FF escape"
        .byte t15
        ROW_CELLS .set ROW_CELLS + 1
    .endif
.endmacro

; Packs one NES 2x2 metatile attribute byte: top-left, top-right, bottom-left, bottom-right (each 0..3).
.macro attr_quad tl, tr, bl, br
    .assert ((tl) & ~3) = 0 && ((tr) & ~3) = 0 && ((bl) & ~3) = 0 && ((br) & ~3) = 0, error, "attribute palette index must be 0..3"
    .byte ((tl) | ((tr) << 2) | ((bl) << 4) | ((br) << 6))
.endmacro

; Emits one row-sprite record (nonzero CHR tile, OAM attribute flags, screen X).
.macro row_sprite tile, attr, xpos
    .assert (tile) <> 0, error, "row_sprite tile cannot be $00 (reserved for sprite_row_end)"
    .byte tile, attr, xpos
.endmacro

; Terminates one scroll row's OAM sprite list (advances Y by +8 in `scroll_decoder.s`).
SPRITE_ROW_END = 0
.macro sprite_row_end
    .byte SPRITE_ROW_END
.endmacro

; Uncompressed 2D nametable tile patch grids (`src/bank0/{course,ultimate}_rectangles.s`,
; `src/bank0/rectangle_queue.s`): statically checks row and column counts against `RECTANGLE_TABLE`.
RECT_EXP_ROWS .set 0
RECT_EXP_COLS .set 0
RECT_CUR_ROWS .set 0

.macro rect_begin rows, cols
    .assert (rows) >= 1 && (rows) <= 15 && (cols) >= 1 && (cols) <= 11, error, "rectangle dimensions out of range"
    RECT_EXP_ROWS .set rows
    RECT_EXP_COLS .set cols
    RECT_CUR_ROWS .set 0
.endmacro

.macro rect_row t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10
    _rect_cols .set 1
    .byte t0
    .ifnblank t1
        .byte t1
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t2
        .byte t2
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t3
        .byte t3
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t4
        .byte t4
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t5
        .byte t5
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t6
        .byte t6
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t7
        .byte t7
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t8
        .byte t8
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t9
        .byte t9
        _rect_cols .set _rect_cols + 1
    .endif
    .ifnblank t10
        .byte t10
        _rect_cols .set _rect_cols + 1
    .endif
    .assert _rect_cols = RECT_EXP_COLS, error, "rect_row tile count must match rect_begin cols"
    RECT_CUR_ROWS .set RECT_CUR_ROWS + 1
.endmacro

.macro rect_end
    .assert RECT_CUR_ROWS = RECT_EXP_ROWS, error, "rect_begin/rect_end row count mismatch"
.endmacro

.endif

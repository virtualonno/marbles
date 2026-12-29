; Bank 1 declarative isometric contact-geometry stream macros
; (`src/bank1/surface_probe.s`, `src/bank1/surface_controls.s`).
;
; Each diagonal record begins with a 3-byte header (`y_offset` to the Y-major
; branch, followed by a 16-bit LE `base_height`), then X-major cells at +3
; and Y-major cells at +y_offset. Normal cell bytes ($00..$3F) may carry bit 7
; (`$80`) to select the upper contact flag while stepping the masked index.
.ifndef MARBLE_TERRAIN_MACROS_INC
MARBLE_TERRAIN_MACROS_INC = 1

; Terrain cell and control opcodes shared with `src/bank1/surface_probe.s` and `surface_controls.s`.
TERRAIN_CELL_FLAT_LO      = $03 ; Low solid flat cell
TERRAIN_CELL_FLAT_HI      = $83 ; High solid flat cell (bit 7 = snap-bypass flag)
TERRAIN_CELL_TWO_FLATS    = $14 ; Two low flat cells packed in one byte
TERRAIN_CELL_TWO_FLATS_HI = $94 ; Two high flat cells packed in one byte
TERRAIN_CELL_MOVING       = $3B ; Parameterized moving/special surface cell (+1 param byte)
TERRAIN_CTRL_BASE         = $40 ; Bit 6 set ($40..$7F) selects terrain stream control opcodes
TERRAIN_CTRL_SOLID_HI     = $5A ; Force high solid flat termination ($83)
TERRAIN_CTRL_SOLID_LO     = $5B ; Force low solid flat termination ($03)
TERRAIN_CTRL_CHECKPOINT   = $5F ; Select checkpoint ID (+1 ID byte)
TERRAIN_CTRL_CLEAR_CP     = $60 ; Clear checkpoint selector to $FF
TERRAIN_CTRL_REPEAT_BASE  = $62 ; Repeat next cell 3..16 times ($62..$6F)
TERRAIN_CTRL_PHASE_OFF    = $70 ; Set pending player surface phase = 0 (ice/boost)
TERRAIN_CTRL_PHASE_ON     = $71 ; Set pending player surface phase = 1 (normal)
TERRAIN_CTRL_ESCAPE       = $72 ; Escape next literal cell byte (bypasses control dispatch)
TERRAIN_CTRL_RAISE_1C     = $73 ; Raise surface height H by $1C
TERRAIN_CTRL_NO_INTERVAL  = $7E ; Disable moving-platform phase interval ($FF)
TERRAIN_CTRL_INTERVAL     = $7F ; Select moving-platform phase interval (+1 slot byte)

; Diagonal record header: byte offset to Y-major branch + 16-bit LE base height H
; (fixed-point elevation biased at $8000, not a ROM pointer; emitted as lo/hi bytes).
.macro terrain_row y_offset, base_height
    .byte y_offset, <(base_height), >(base_height)
.endmacro

; Two flat floor cells encoded in one byte ($14 = low flat $03, $94 = high flat $83).
.macro t_two_flats
    .byte TERRAIN_CELL_TWO_FLATS
.endmacro

.macro t_two_flats_hi
    .byte TERRAIN_CELL_TWO_FLATS_HI
.endmacro

; Parameterized moving/special surface cell ($3B + parameter byte).
.macro t_moving param
    .byte TERRAIN_CELL_MOVING, param
.endmacro

; Extended height-drop control ($40..$59, $5C..$5E, $61).
.macro t_drop code
    .assert ((code) >= TERRAIN_CTRL_BASE && (code) <= $59) || ((code) >= $5C && (code) <= $5E) || (code) = $61, error, "t_drop code out of range"
    .byte code
.endmacro

; Force solid flat termination ($5A -> $83 high solid, $5B -> $03 low solid).
.macro t_solid_hi
    .byte TERRAIN_CTRL_SOLID_HI
.endmacro

.macro t_solid_lo
    .byte TERRAIN_CTRL_SOLID_LO
.endmacro

; Checkpoint selector control ($5F + checkpoint ID; $60 clears to $FF).
.macro t_checkpoint id
    .byte TERRAIN_CTRL_CHECKPOINT, id
.endmacro

.macro t_clear_cp
    .byte TERRAIN_CTRL_CLEAR_CP
.endmacro

; Repeat following cell byte `count` times (3..16 -> opcodes $62..$6F).
.macro t_repeat count, cell
    .assert (count) >= 3 && (count) <= 16, error, "t_repeat count must be 3..16"
    .byte (TERRAIN_CTRL_REPEAT_BASE + (count) - 3), cell
.endmacro

; Toggle player contact phase flag ($70 = off, $71 = on).
.macro t_phase_off
    .byte TERRAIN_CTRL_PHASE_OFF
.endmacro

.macro t_phase_on
    .byte TERRAIN_CTRL_PHASE_ON
.endmacro

; Escaped literal cell byte ($72 + raw byte; bypasses control dispatch).
.macro t_escape raw
    .byte TERRAIN_CTRL_ESCAPE, raw
.endmacro

; Raise surface height H by $1C ($73).
.macro t_raise_1c
    .byte TERRAIN_CTRL_RAISE_1C
.endmacro

; Moving-platform phase interval controls ($7E disables; $7F + slot selects interval).
.macro t_no_interval
    .byte TERRAIN_CTRL_NO_INTERVAL
.endmacro

.macro t_interval slot
    .byte TERRAIN_CTRL_INTERVAL, slot
.endmacro

; Literal surface cell bytes (up to 12 per call).
.macro t_cell c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11
    .byte c0
    .ifnblank c1
        .byte c1
    .endif
    .ifnblank c2
        .byte c2
    .endif
    .ifnblank c3
        .byte c3
    .endif
    .ifnblank c4
        .byte c4
    .endif
    .ifnblank c5
        .byte c5
    .endif
    .ifnblank c6
        .byte c6
    .endif
    .ifnblank c7
        .byte c7
    .endif
    .ifnblank c8
        .byte c8
    .endif
    .ifnblank c9
        .byte c9
    .endif
    .ifnblank c10
        .byte c10
    .endif
    .ifnblank c11
        .byte c11
    .endif
.endmacro

.endif

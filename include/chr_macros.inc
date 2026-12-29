; Declarative 1bpp/2bpp CHR bitplane and $00/$FF RLE pattern stream macros
; shared by Bank 0 (`pattern_decode.s`), Bank 1 (`marble_patterns.s`),
; Bank 2 (`chr_upload.s`), and Bank 3 (`ppu_blocks.s`, `course_unpack.s`,
; `animated_patterns.s`, `hud_digits.s`).
.ifndef MARBLE_CHR_MACROS_INC
MARBLE_CHR_MACROS_INC = 1

; Visual 8x8 1-bit bitplane (used for Bank 2 1bpp glyphs and Bank 1/3 raw 2bpp planes).
.macro chr_plane r0, r1, r2, r3, r4, r5, r6, r7
    .byte r0, r1, r2, r3, r4, r5, r6, r7
.endmacro

; Alias for Bank 2 1-bit font/logo glyphs (`src/bank2/chr_upload.s`).
.macro chr_1bpp r0, r1, r2, r3, r4, r5, r6, r7
    .byte r0, r1, r2, r3, r4, r5, r6, r7
.endmacro

; RLE run of `count` zero bytes (1..256; 256 encodes as `$00, $00`).
.macro chr_zero count
    .assert (count) >= 1 && (count) <= 256, error, "chr_zero count must be 1..256"
    .byte $00, <(count)
.endmacro

; RLE run of `count` $FF bytes (1..256; 256 encodes as `$FF, $00`).
.macro chr_ones count
    .assert (count) >= 1 && (count) <= 256, error, "chr_ones count must be 1..256"
    .byte CHR_RUN_ONES, <(count)
.endmacro

; Literal non-escape RLE pattern bytes ($01..$FE; rejects $00 and $FF run tokens).
.macro chr_lit b0, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12, b13, b14, b15
    .assert (b0) <> $00 && (b0) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
    .byte b0
    .ifnblank b1
        .assert (b1) <> $00 && (b1) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b1
    .endif
    .ifnblank b2
        .assert (b2) <> $00 && (b2) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b2
    .endif
    .ifnblank b3
        .assert (b3) <> $00 && (b3) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b3
    .endif
    .ifnblank b4
        .assert (b4) <> $00 && (b4) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b4
    .endif
    .ifnblank b5
        .assert (b5) <> $00 && (b5) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b5
    .endif
    .ifnblank b6
        .assert (b6) <> $00 && (b6) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b6
    .endif
    .ifnblank b7
        .assert (b7) <> $00 && (b7) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b7
    .endif
    .ifnblank b8
        .assert (b8) <> $00 && (b8) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b8
    .endif
    .ifnblank b9
        .assert (b9) <> $00 && (b9) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b9
    .endif
    .ifnblank b10
        .assert (b10) <> $00 && (b10) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b10
    .endif
    .ifnblank b11
        .assert (b11) <> $00 && (b11) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b11
    .endif
    .ifnblank b12
        .assert (b12) <> $00 && (b12) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b12
    .endif
    .ifnblank b13
        .assert (b13) <> $00 && (b13) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b13
    .endif
    .ifnblank b14
        .assert (b14) <> $00 && (b14) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b14
    .endif
    .ifnblank b15
        .assert (b15) <> $00 && (b15) <> CHR_RUN_ONES, error, "chr_lit cannot emit $00 or $FF run token"
        .byte b15
    .endif
.endmacro

.endif

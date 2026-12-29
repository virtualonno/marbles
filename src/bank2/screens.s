; Bank 2: Screen loader, six columns, text and attribute pairs.

; Delegates screen resource upload to Bank 3 PPU block $78 while preserving X.
; In: X, C, V
; Out: A, Y, C, Z, N, V, zp_src_lo, zp_src_hi
; Clobbers: zp_bank_shadow, zp_bank_target_lo, zp_arg0, zp_arg0+1
; Preserves: X
delegate_screen_to_ppu_block:
    txa
    pha
    ldx #PPU_BLOCK_LOGO_NT
    lda #<export_upload_ppu_block
    ldy #BANK_AUDIO
    jsr bank_call_bank2
    pla
    tax
    rts

; Uploads nametable/attribute screen resource X (raw, ASCII, or pair-encoded) to PPU.
; In: X, C, V
; Out: A, X, Y, C, Z, N, zp_arg0, zp_local0, zp_local0+1, zp_src_lo, zp_src_hi, zp_dispatch_lo, zp_dispatch_hi
; Clobbers: V, zp_bank_shadow, zp_bank_target_lo, zp_arg0+1
upload_screen_resource:
    lda screen_width,x
    sta zp_arg0
    lda screen_mode,x
    sta zp_local0 + 1
    and #SCREEN_ROWS_MASK
    sta zp_local0
    lda screen_dest_lo,x
    sta zp_ppu_dst_lo
    lda screen_dest_hi,x
    sta zp_ppu_dst_hi
    lda screen_sources_lo,x
    sta zp_src_lo
    lda screen_sources_hi,x
    sta zp_src_hi
    inx
    ldy #$00
@row_loop:
    lda PPUSTATUS
    lda zp_ppu_dst_hi
    sta PPUADDR
    lda zp_ppu_dst_lo
    sta PPUADDR
    lda zp_src_hi
    beq delegate_screen_to_ppu_block
    lda zp_arg0
    sta zp_arg0 + 1
    lda zp_local0 + 1
    bpl @non_text_mode
@text_char:
    lda (zp_src_lo),y
    cmp #'.'
    beq @glyph_period
    cmp #'%'
    beq @glyph_percent
    cmp #' '
    beq @glyph_space
    cmp #'#'
    beq @glyph_hash
    cmp #','
    beq @glyph_comma
    cmp #'A'
    bcs @glyph_letter
    sec
    sbc #'0' - UI_TILE_DIGIT_ZERO
    bne @write_tile
@glyph_percent:
    lda #UI_TILE_COPYRIGHT
    bne @write_tile
@glyph_period:
    lda #UI_TILE_PERIOD
    bne @write_tile
@glyph_comma:
    lda #UI_TILE_COMMA
    bne @write_tile
@glyph_hash:
    lda #UI_TILE_HASH
    bne @write_tile
@glyph_letter:
    sbc #'A' - 1
    bne @write_tile
@glyph_space:
    lda #$00
@write_tile:
    sta PPUDATA
    iny
    dec zp_arg0 + 1
    bne @text_char
    beq @advance_row
@non_text_mode:
    cmp #SCREEN_PAIRS
    bcs @rle_pairs
@raw_tile:
    lda (zp_src_lo),y
    sta PPUDATA
    iny
    bne @raw_no_carry
    inc zp_src_hi
@raw_no_carry:
    dec zp_arg0 + 1
    bne @raw_tile
@advance_row:
    lda zp_ppu_dst_lo
    clc
    adc #$20
    sta zp_ppu_dst_lo
    lda zp_ppu_dst_hi
    adc #$00
    sta zp_ppu_dst_hi
    dec zp_local0
    beq @rows_complete
    jmp @row_loop
@rows_complete:
    rts
@rle_pairs:
    txa
    pha
@pair_loop:
    lda (zp_src_lo),y
    tax
    iny
    lda (zp_src_lo),y
    iny
@repeat_tile:
    sta PPUDATA
    dec zp_arg0 + 1
    beq @pairs_done
    dex
    bne @repeat_tile
    beq @pair_loop
@pairs_done:
    pla
    tax
    rts

; X indexes all six arrays. A null source selects the bank 3 block path.
; For text, width * rows is the string length, including trailing spaces.
.macro screen_item col, width, mode, ppu_addr, src
    .if col = 0
        .byte width
    .elseif col = 1
        .byte mode
    .elseif col = 2
        .byte <ppu_addr
    .elseif col = 3
        .byte >ppu_addr
    .elseif col = 4
        .byte <src
    .else
        .byte >src
    .endif
.endmacro

.macro SCREEN_TABLE col
    screen_item col, 12, SCREEN_TEXT | 1 , $21CA, screen_resource_00
    screen_item col, 32, SCREEN_PAIRS | 1, $23C0, screen_resource_01
    screen_item col, 15, 9               , $20B1, 0
    screen_item col,  8, SCREEN_TEXT | 1 , $224C, screen_resource_03
    screen_item col,  9, SCREEN_TEXT | 1 , $228C, screen_resource_04
    screen_item col, 32, SCREEN_PAIRS | 1, $23E0, screen_resource_05
    screen_item col, 11, SCREEN_TEXT | 1 , $230B, screen_resource_06
    screen_item col, 11, SCREEN_TEXT | 1 , $230B, screen_resource_07
    screen_item col, 26, SCREEN_TEXT | 1 , $2367, screen_resource_08
    screen_item col,  1, 3               , $224A, screen_resource_09
    screen_item col,  1, 3               , $224A, screen_resource_10
    screen_item col, 26, SCREEN_TEXT | 1 , $20C3, screen_resource_11
    screen_item col,  8, SCREEN_TEXT | 1 , $210C, screen_resource_12
    screen_item col, 32, SCREEN_PAIRS | 1, $23D0, screen_resource_13
    screen_item col, 15, 9               , $2151, 0
    screen_item col, 24, SCREEN_TEXT | 1 , $2024, screen_resource_15
    screen_item col, 28, SCREEN_TEXT | 1 , $2062, screen_resource_16
    screen_item col, 22, SCREEN_TEXT | 1 , $20C5, screen_resource_17
    screen_item col, 28, SCREEN_TEXT | 1 , $2142, screen_resource_18
.ifdef VERSION_EU
    screen_item col, 22, SCREEN_TEXT | 1 , $21C5, screen_resource_19
.else
    screen_item col, 11, SCREEN_TEXT | 1 , $21CB, screen_resource_19
.endif
    screen_item col, 27, SCREEN_TEXT | 1 , $2263, screen_resource_20
.ifdef VERSION_EU
    screen_item col,  1, SCREEN_TEXT | 1 , $2204, pal_screen_resource_21
    screen_item col, 24, SCREEN_TEXT | 1 , $22A5, screen_resource_22
.else
    screen_item col, 24, SCREEN_TEXT | 1 , $2204, screen_resource_21
    screen_item col, 18, SCREEN_TEXT | 1 , $22A8, screen_resource_22
.endif
    screen_item col, 21, SCREEN_TEXT | 1 , $2086, screen_resource_23
    screen_item col, 12, SCREEN_TEXT | 1 , $20AB, screen_resource_00
    screen_item col,  7, SCREEN_TEXT | 1 , $20AC, screen_resource_25
    screen_item col, 16, SCREEN_TEXT | 1 , $20E8, screen_resource_26
    screen_item col, 19, SCREEN_TEXT | 1 , $2166, screen_resource_27
    screen_item col, 19, SCREEN_TEXT | 1 , $21C6, screen_resource_28
    screen_item col, 19, SCREEN_TEXT | 1 , $2226, screen_resource_29
    screen_item col, 20, SCREEN_TEXT | 1 , $2286, screen_resource_30
    screen_item col, 40, SCREEN_PAIRS | 1, $23C8, screen_resource_31
    screen_item col,  8, SCREEN_PAIRS | 1, $23C8, screen_resource_32
    screen_item col,  8, SCREEN_PAIRS | 1, $23F0, screen_resource_33
    screen_item col,  8, SCREEN_PAIRS | 1, $23F0, screen_resource_33
    screen_item col, 15, SCREEN_TEXT | 1 , $2068, screen_resource_35
    screen_item col, 11, SCREEN_TEXT | 1 , $20AB, screen_resource_36
    screen_item col, 12, SCREEN_TEXT | 1 , $20AA, screen_resource_37
    screen_item col, 18, SCREEN_TEXT | 2 , $20E7, screen_resource_38
    screen_item col, 19, SCREEN_TEXT | 1 , $2182, screen_resource_39
    screen_item col, 15, SCREEN_TEXT | 1 , $21C6, screen_resource_40
    screen_item col, 21, SCREEN_TEXT | 1 , $2200, screen_resource_41
    screen_item col,  5, SCREEN_TEXT | 1 , $2250, screen_resource_42
    screen_item col, 48, SCREEN_PAIRS | 1, $23C0, screen_resource_43
    screen_item col, 12, SCREEN_TEXT | 1 , $22A9, screen_resource_44
    screen_item col, 24, SCREEN_PAIRS | 1, $23E0, screen_resource_45
.ifdef VERSION_EU
    screen_item col, 23, SCREEN_TEXT | 1 , $23A6, screen_resource_19
.else
    screen_item col, 23, SCREEN_TEXT | 1 , $2385, screen_resource_19
.endif
    screen_item col, 19, SCREEN_TEXT | 1 , $20E6, screen_resource_47
    screen_item col,  7, SCREEN_TEXT | 1 , $21ED, screen_resource_48
    screen_item col,  7, SCREEN_TEXT | 1 , $224D, screen_resource_49
    screen_item col,  7, SCREEN_TEXT | 1 , $21ED, screen_resource_50
    screen_item col,  7, SCREEN_TEXT | 1 , $224D, screen_resource_50
.ifdef VERSION_EU
    screen_item col,  1, SCREEN_TEXT | 1 , $23A4, pal_screen_resource_52
.else
    screen_item col, 12, SCREEN_TEXT | 1 , $23AA, screen_resource_52
.endif
.ifdef VERSION_EU
    screen_item col, 27, SCREEN_TEXT | 1 , $22C3, screen_resource_20
    screen_item col, 24, SCREEN_TEXT | 1 , $2305, screen_resource_22
    screen_item col,  8, SCREEN_PAIRS | 1, $23F0, pal_screen_resource_55
.endif
.endmacro

.ifdef VERSION_EU
    SCREEN_RESOURCE_COUNT = 56
.else
    SCREEN_RESOURCE_COUNT = 53
.endif

screen_width:
    SCREEN_TABLE 0
    .assert * - screen_width = SCREEN_RESOURCE_COUNT, error, "screen_width count"
screen_mode:
    SCREEN_TABLE 1
    .assert * - screen_mode = SCREEN_RESOURCE_COUNT, error, "screen_mode count"
screen_dest_lo:
    SCREEN_TABLE 2
    .assert * - screen_dest_lo = SCREEN_RESOURCE_COUNT, error, "screen_dest_lo count"
screen_dest_hi:
    SCREEN_TABLE 3
    .assert * - screen_dest_hi = SCREEN_RESOURCE_COUNT, error, "screen_dest_hi count"
screen_sources_lo:
    SCREEN_TABLE 4
    .assert * - screen_sources_lo = SCREEN_RESOURCE_COUNT, error, "screen_sources_lo count"
screen_sources_hi:
    SCREEN_TABLE 5
    .assert * - screen_sources_hi = SCREEN_RESOURCE_COUNT, error, "screen_sources_hi count"

screen_resource_47:
    .byte "SELECT CONTROL TYPE"

screen_resource_48:
    .byte "A   90Z"

screen_resource_49:
    .byte "B   45Z"

screen_resource_50:
    .byte "       "

screen_resource_45:  .byte $18, $AA

screen_resource_43:  .byte $08, $FF, $08, $50, $08, $55, $01, $A5, $01, $65, $04, $55, $02, $AA, $01, $55
    .byte $01, $AA, $03, $55, $01, $99, $02, $AA, $08, $FF

screen_resource_35:
    .byte "CONGRATULATIONS"

screen_resource_36:
    .byte "LEFT PLAYER"

screen_resource_37:
    .byte "RIGHT PLAYER"

screen_resource_38:
    .byte "YOU HAVE COMPLETEDTHE ULTIMATE RACEJ"

screen_resource_39:
    .byte "BONUS FOR FINISHING"

screen_resource_40:
    .byte "SEC LEFT X 1000"

screen_resource_41:
    .byte "DIED    TIMES X Z1000"

screen_resource_42:
    .byte "TOTAL"

screen_resource_44:
    .byte "FINAL SCOREK"
.ifdef VERSION_EU
pal_screen_resource_55:  .byte $08, $05
.endif
screen_resource_33:  .byte $08, $0F

screen_resource_32:  .byte $08, $AA

screen_resource_31:  .byte $08, $55, $18, $00, $08, $F0

screen_resource_25:
    .byte "PLAYER "

screen_resource_26:
    .byte "ENTER YOUR NAME."

screen_resource_27:
    .byte "A  B  C  D  E  F  G"

screen_resource_28:
    .byte "H  I  J  K  L  M  N"

screen_resource_29:
    .byte "O  P  Q  R  S  T  U"

screen_resource_30:
    .byte "V  W  X  Y  Z 345678"

screen_resource_23:
    .byte "ENTER THE RANK OF THE"

screen_resource_15:
    .byte "   TM X % 1984 TENGEN   "

screen_resource_16:
    .byte "DISTRIBUTED UNDER LICENSE BY"

screen_resource_17:
    .byte "MILTON BRADLEY COMPANY"

screen_resource_18:
    .byte "A SUBSIDIARY OF HASBRO, INC."

screen_resource_19:
.ifdef VERSION_EU
    .byte "LICENSED BY NINTENDO."

pal_screen_resource_21:
.else
    .byte "LICENSED BY "

screen_resource_21:
    .byte "NINTENDO OF"
.endif
    .byte " "
.ifdef VERSION_EU
pal_screen_resource_52:
    .byte " "
.else
screen_resource_52:
    .byte "AMERICA INC."
.endif
screen_resource_20:
    .byte "PROGRAM AND AUDIO VISUAL BY"

screen_resource_22:
.ifdef VERSION_EU
    .byte "RARE Q RARE COINZIT,INC."
.else
    .byte "RARE COINZIT, INC."
.endif
screen_resource_11:
    .byte "M I L T O N  B R A D L E Y"

screen_resource_12:
    .byte "PRESENTS"

screen_resource_09:  .byte $99, $00, $00

screen_resource_10:  .byte $00, $00, $99

screen_resource_08:
    .byte "   % 1984 TENGEN  "

screen_resource_07:
    .byte "        "
    .byte "   "

screen_resource_06:
    .byte "PRESS START"

screen_resource_05:  .byte $03, $55, $07, $00, $01, $55, $07, $00, $06, $0F, $08, $00

screen_resource_04:
    .byte "2 PLAYERS"

screen_resource_03:
    .byte "1 PLAYER"

screen_resource_00:
    .byte "HIGH ROLLERS"

screen_resource_13:  .byte $08, $50, $18, $55
; Unselected count/value pairs (32 tiles)
    .byte $02, $AA, $04, $5A, $04, $AA, $04, $F5, $04, $AA, $04, $AF, $04, $AA, $04, $5A
    .byte $02, $AA

screen_resource_01:  .byte $20, $55
; Unselected count/value pairs (32 tiles)
    .byte $0A, $AA, $04, $55, $04, $AA, $04, $FF, $04, $AA, $04, $5A, $02, $AA

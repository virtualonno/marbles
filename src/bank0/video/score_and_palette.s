; Bank 0: CHR calls, base-100 addition, HUD columns, split marker, palettes.

.ifdef VERSION_EU
; Uploads CHR_DESC_DASH_GLYPH ($41, dash glyph) in mode 0 (EU only).
upload_dash_glyph_chr:
    ldx #CHR_DESC_DASH_GLYPH
    bne call_chr_mode_zero

; Uploads CHR_DESC_MENU_FONT_P0 ($0F, menu font glyphs) in mode 0 (EU only).
upload_menu_font_chr:
    ldx #CHR_DESC_MENU_FONT_P0
.endif

; Calls Bank 2 export_upload_chr_mode_zero to upload 1-bit CHR descriptor X to plane 0.
call_chr_mode_zero:
    lda #<export_upload_chr_mode_zero
    ldy #BANK_COURSE
    jmp bank_call

; Calls Bank 2 export_upload_chr_mode_ff to upload 1-bit CHR descriptor X to plane 1.
call_chr_mode_ff:
    lda #<export_upload_chr_mode_ff
    ldy #BANK_COURSE
    jmp bank_call

.ifdef VERSION_EU
; Calls Bank 3 export_upload_ppu_block to upload CHR block descriptor X (EU location).
call_ppu_block:
    lda #<export_upload_ppu_block
    ldy #BANK_AUDIO
    jmp bank_call
.endif

; Uploads mode-$FF CHR descriptor X via call_chr_mode_ff and pads timing with $5A delay.
upload_glyphs_and_delay:
    jsr call_chr_mode_ff
    ldx #$5A
    jmp delay_one_pass

; Calls Bank 2 export_upload_chr_mode_one to upload 1-bit CHR descriptor X to both planes.
call_chr_mode_one:
    lda #<export_upload_chr_mode_one
    ldy #BANK_COURSE
    jmp bank_call

; Adds Y to base-100 score limb A of player X (0 or 1), propagating carries upward (restores X via $15).
; In: A, X, Y
; Out: A, Y, C, Z, N, V, zp_arg0, zp_arg0+1
; Clobbers: none
; Preserves: X
add_player_score:
    stx zp_arg0 + 1
    sty zp_arg0
    clc
    adc score_place_values,x
    tay
    lda zp_arg0
@add_score_limb:
    ldx #$00
    clc
    adc a:zp_p1_score,y
@reduce_base100:
    cmp #SCORE_BASE
    bcc @write_remainder
    sbc #SCORE_BASE
    inx
    bne @reduce_base100
@write_remainder:
    sta a:zp_p1_score,y
    txa
    beq @restore_player
    dey
    bmi @restore_player
    cpy #$02
    bne @add_score_limb
@restore_player:
    ldx zp_arg0 + 1
    rts

score_place_values:  .byte 0, zp_p2_score - zp_p1_score

; Builds 3 stacked 2-sprite HUD timer columns from OAM X at screen X=A with middle tiles $CC..$CF.
; In: A, X, zp_arg0, zp_arg0+1
; Out: A, X, C, Z, N, V
; Clobbers: none
build_hud_sprite_columns:
    jsr position_hud_sprite_column
    pha
    lda zp_arg0
    and #$02
    eor #$CE
    sta ram_oam_tile,x
    adc #$01
    sta ram_oam_tile + .sizeof(OamEntry),x
    pla
    jsr position_hud_sprite_column

; Places a stacked OAM pair at (A, $14) and (A, $1C) with attr zp_arg0+1; advances X and A by 8.
; In: A, X, zp_arg0+1
; Out: A, X, C, Z, N, V
; Clobbers: none
position_hud_sprite_column:
    pha
    sta ram_oam_x,x
    sta ram_oam_x + .sizeof(OamEntry),x
    lda zp_arg0 + 1
    sta ram_oam_attr,x
    sta ram_oam_attr + .sizeof(OamEntry),x
    lda #$14
    sta ram_oam,x
    lda #$1C
    sta ram_oam + .sizeof(OamEntry),x
    txa
    clc
    adc #$08
    tax
    pla
    clc
    adc #$08
    rts

; Swaps split-row col-0 tile with $FF, copies its CHR with bit-7 scanline hit pixel to PPU $0FF0.
; In: zp_scroll_y
; Out: A, X, Y, C, Z, N, V, zp_arg0+1, zp_split_addr_lo, zp_split_addr_hi, zp_split_tile
; Clobbers: none
patch_split_marker_tile:
    lda zp_scroll_y
    lsr a
    lsr a
    lsr a
    clc
    adc #$1B
    cmp #NT_ROW_COUNT
    bcc @split_row_wrapped
    sbc #NT_ROW_COUNT
@split_row_wrapped:
    tay
    lda row_ppu_hi,y
    sta PPUADDR
    sta zp_split_addr_hi
    lda row_ppu_lo,y
    sta PPUADDR
    sta zp_split_addr_lo
    lda #$00
    sta zp_arg0 + 1
    lda PPUDATA
    lda PPUDATA
    sta zp_split_tile
    asl a
    rol zp_arg0 + 1
    asl a
    rol zp_arg0 + 1
    asl a
    rol zp_arg0 + 1
    asl a
    rol zp_arg0 + 1
    tax
    lda zp_split_addr_hi
    sta PPUADDR
    lda zp_split_addr_lo
    sta PPUADDR
    lda #$FF
    sta PPUDATA
    lda zp_arg0 + 1
    sta PPUADDR
    stx PPUADDR
    lda PPUDATA
    ldy #$00
@capture_split_tile:
    lda PPUDATA
    sta ram_split_chr,y
    iny
    cpy #CHR_TILE_BYTES
    bne @capture_split_tile
    lda zp_scroll_y
    and #$07
    tay
    lda ram_split_plane1,y
    ora #$80
    sta ram_split_plane1,y
    lda #$0F
    sta PPUADDR
    lda #$F0
    sta PPUADDR
    ldy #$00
@upload_split_tile:
    lda ram_split_chr,y
    sta PPUDATA
    iny
    cpy #CHR_TILE_BYTES
    bne @upload_split_tile
    rts

; Waits two VBlanks and writes X palette bytes from course_palettes[Y..] to PPU $3F00+A.
; In: A, X, Y
; Out: A, X, Y, Z, N
; Clobbers: none
upload_palette:
    pha
@first_vblank:
    lda PPUSTATUS
    bpl @first_vblank
@second_vblank:
    lda PPUSTATUS
    bpl @second_vblank
    lda #>PPU_PALETTE
    sta PPUADDR
    pla
    sta PPUADDR
@write_palette_entry:
    lda course_palettes,y
    sta PPUDATA
    iny
    dex
    bne @write_palette_entry
    rts

; Per-course $3F0D..$3F0F intro-banner restore colors (Practice through Ultimate).
course_colors_a:  .byte NES_DK_GRAY, NES_DK_GRAY, NES_DK_GRAY, NES_DK_GRAY, NES_DK_GRAY, NES_SALMON

course_colors_b:  .byte NES_DK_GRAY, NES_DK_GRAY, NES_DK_GRAY, NES_YELLOW, NES_RED, NES_DK_RED

course_colors_c:  .byte NES_YELLOW, NES_YELLOW, NES_YELLOW, NES_RED, NES_YELLOW, NES_RED

; Three eight-byte rows (six 4-color palettes) per course, then seven common UI/marble rows.
course_palettes:
    ; Practice
    pal4 NES_BLACK, NES_DK_GRAY, NES_LT_GRAY, NES_DK_RED
    pal4 NES_BLACK, NES_DK_GRAY, NES_LT_GRAY, NES_YELLOW
    pal4 NES_BLACK, NES_DK_GRAY, NES_DK_RED,  NES_YELLOW
    pal4 NES_BLACK, NES_BLACK,   NES_BLACK,   NES_BLACK
    pal4 NES_BLACK, NES_LT_GRAY, NES_YELLOW,  NES_DK_RED
    pal4 NES_BLACK, NES_SALMON,  NES_RED,     NES_DK_RED
    ; Beginner
    pal4 NES_BLACK, NES_DK_GRAY, NES_LT_GRAY, NES_DK_BLUE
    pal4 NES_BLACK, NES_DK_GRAY, NES_LT_GRAY, NES_SKY_BLUE
    pal4 NES_BLACK, NES_DK_GRAY, NES_PINK,    NES_DK_BLUE
    pal4 NES_BLACK, NES_BLACK,   NES_BLACK,   NES_BLACK
    pal4 NES_BLACK, NES_DK_GRAY, NES_SKY_BLUE, NES_DK_BLUE
    pal4 NES_BLACK, NES_YELLOW,  NES_BLACK,   NES_GREEN
    ; Intermediate
    pal4 NES_BLACK, NES_BROWN,   NES_ORANGE,  NES_DK_GRAY
    pal4 NES_BLACK, NES_BROWN,   NES_PINK,    NES_DK_GRAY
    pal4 NES_BLACK, NES_GREEN,   NES_MINT,    NES_DK_GRAY
    pal4 NES_BLACK, NES_BLACK,   NES_BLACK,   NES_BLACK
    pal4 NES_BLACK, NES_BROWN,   NES_BLACK,   NES_DK_GRAY
    pal4 NES_BLACK, NES_LIME,    NES_DK_GREEN, NES_GREEN
    ; Aerial
    pal4 NES_BLACK, NES_DK_GRAY, NES_DK_RED,  NES_RED
    pal4 NES_BLACK, NES_SALMON,  NES_DK_RED,  NES_RED
    pal4 NES_BLACK, NES_DK_GRAY, NES_OLIVE,   NES_YELLOW
    pal4 NES_BLACK, NES_BLACK,   NES_BLACK,   NES_BLACK
    pal4 NES_BLACK, NES_RED,     NES_DK_RED,  NES_BLACK
    pal4 NES_BLACK, NES_YELLOW,  NES_OLIVE,   NES_BLACK
    ; Silly
    pal4 NES_BLACK, NES_DK_GRAY, NES_OLIVE,   NES_YELLOW
    pal4 NES_BLACK, NES_DK_MAGENTA, NES_OLIVE, NES_RED
    pal4 NES_BLACK, NES_PINK,    NES_YELLOW,  NES_ORANGE
    pal4 NES_BLACK, NES_BLACK,   NES_BLACK,   NES_BLACK
    pal4 NES_BLACK, NES_BLACK,   NES_OLIVE,   NES_YELLOW
    pal4 NES_BLACK, NES_LIME,    NES_GREEN,   NES_BLACK
    ; Ultimate
    pal4 NES_BLACK, NES_DK_GRAY, NES_DK_RED,  NES_RED
    pal4 NES_BLACK, NES_YELLOW,  NES_DK_RED,  NES_RED
    pal4 NES_BLACK, NES_SKY_BLUE, NES_DK_RED, NES_RED
    pal4 NES_BLACK, NES_BLACK,   NES_BLACK,   NES_BLACK
    pal4 NES_BLACK, NES_YELLOW,  NES_DK_GRAY, NES_SKY_BLUE
    pal4 NES_BLACK, NES_LIME,    NES_BLACK,   NES_GREEN
    ; UI, menus, name entry, and marble sprite palettes
    pal4 NES_BLACK, NES_WHITE,   NES_DK_GRAY, NES_DK_GRAY
    pal4 NES_BLACK, NES_SKY_BLUE, NES_INDIGO, NES_DK_BLUE
    pal4 NES_BLACK, NES_ORANGE,  NES_SALMON,  NES_LT_COBALT
    pal4 NES_BLACK, NES_YELLOW,  NES_BROWN,   NES_DK_CRIMSON
    pal4 NES_BLACK, NES_YELLOW,  NES_RED,     NES_DK_RED
    pal4 NES_BLACK, NES_CYAN,    NES_COBALT,  NES_OLIVE
    pal4 NES_BLACK, NES_ORANGE,  NES_BROWN,   NES_VIOLET
    pal4 NES_BLACK, NES_SALMON,  NES_CRIMSON, NES_INDIGO
    pal4 NES_BLACK, NES_WHITE,   NES_DK_GRAY, NES_DK_GRAY
    pal4 NES_BLACK, NES_LT_COBALT, NES_DK_GRAY, NES_DK_GRAY
    pal4 NES_BLACK, NES_SALMON,  NES_DK_GRAY, NES_DK_GRAY
    pal4 NES_BLACK, NES_YELLOW,  NES_DK_GRAY, NES_DK_GRAY
    pal4 NES_BLACK, NES_PALE_CYAN, NES_COBALT, NES_DK_BLUE
    pal4 NES_BLACK, NES_PINK,    NES_RED,     NES_DK_RED

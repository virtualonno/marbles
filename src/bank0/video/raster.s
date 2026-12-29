; Bank 0: Split waits, marble/row/HUD uploads, race NMI, delays, color splits, CHR clear.

; Waits for sprite-0 hit, blanks to upload row/pattern/marble/HUD tile, shows HUD strip, and waits NMI.
; Static BEQ->first STA PPUMASK: 90 cyc US / 91 cyc EU (+6 to second write; see include/timing.inc).
wait_sprite_zero_split:
    lda #PPUSTATUS_SPR0_HIT
@wait_for_hit:
    bit PPUSTATUS
    beq @wait_for_hit
.ifdef VERSION_EU
    lda zp_nmi_mode       ; +6 cyc vs US (+3+3) offset by -5 cyc from SPLIT_LEAD_DELAY=$0C
    sta zp_pal_pause_gate
.endif
    ldx #SPLIT_LEAD_DELAY ; US=$0D (90 cyc to first STA PPUMASK), EU=$0C (91 cyc)
    jsr delay_one_pass
    lda #SPLIT_BLANK_MASK ; US keeps sprites enabled; EU sets grayscale only
    sta PPUMASK
.ifdef VERSION_EU
    nop
    stx PPUMASK           ; +6 cyc; relies on X = 0 returned by delay_one_pass
.else
    lda #$00
    sta PPUMASK           ; +6 cyc; full blank
.endif
    lda zp_split_addr_hi
    sta PPUADDR
    lda zp_split_addr_lo
    sta PPUADDR
    lda zp_split_tile
    sta PPUDATA
    jsr patch_split_marker_tile
    lda zp_frame_counter
    lsr a
    bcc @even_frame
    jsr upload_scroll_row
    lda zp_course
    cmp #COURSE_SILLY
    beq @silly_delay
    lda #<export_upload_pattern_1840
    ldy #BANK_COLLISION
    jsr bank_call
    jmp @upload_hud
@silly_delay:
    ldx #$B4
    jsr delay_one_pass
    jmp @upload_hud
@even_frame:
.ifdef VERSION_EU
    lda zp_racing
    ora zp_racing + 1
    beq @upload_marble
.endif
    lda zp_race_flag
    beq @upload_marble
    ldx #SPLIT_EVEN_DELAY
    ldy #$02
    jsr delay_xy_passes
    jmp @upload_hud
@upload_marble:
    jsr upload_marble_patterns
    ldx #SPLIT_MARBLE_DELAY
    jsr delay_one_pass
@upload_hud:
    jsr upload_hud_tile
    ldx #$24
    jsr delay_one_pass
    lda #>PPU_NT0
    sta PPUADDR
    lda #$00
    sta PPUADDR
    sta PPUSCROLL
    sta PPUSCROLL
    lda #AXROM_PAGE_BIT
    AXROM_WRITE_CONST AXROM_PAGE_BIT
    lda #(PPUMASK_BG_ENABLE | PPUMASK_SPR_LEFT | PPUMASK_BG_LEFT)
    sta PPUMASK
    jmp wait_for_nmi

; Reads zp_marble_chr_dest ($1Fxx low) and zp_marble_aux_dest ($18xx low; region-shifted on EU).
; In: zp_marble_chr_dest, zp_marble_aux_dest
; Out: A, X, Y, C, Z, N, V
; Clobbers: none
upload_marble_patterns:
    lda #$1F
    sta PPUADDR
    lda zp_marble_chr_dest
    sta PPUADDR
    ldx #$00
    ldy #$08
@write_marble_strip:
    lda ram_marble_chr,x
    sta PPUDATA
    lda ram_marble_chr + 1,x
    sta PPUDATA
    lda ram_marble_chr + 2,x
    sta PPUDATA
    lda ram_marble_chr + 3,x
    sta PPUDATA
    lda ram_marble_chr + 4,x
    sta PPUDATA
    lda ram_marble_chr + 5,x
    sta PPUDATA
    lda ram_marble_chr + 6,x
    sta PPUDATA
    lda ram_marble_chr + 7,x
    sta PPUDATA
    txa
    clc
    adc #$08
    tax
    dey
    bne @write_marble_strip
    lda #$18
    sta PPUADDR
    lda zp_marble_aux_dest
    sta PPUADDR
    ldx #$00
    ldy #$04
@write_aux_strip:
    lda ram_marble_aux_chr,x
    sta PPUDATA
    lda ram_marble_aux_chr + 1,x
    sta PPUDATA
    lda ram_marble_aux_chr + 2,x
    sta PPUDATA
    lda ram_marble_aux_chr + 3,x
    sta PPUDATA
    lda ram_marble_aux_chr + 4,x
    sta PPUDATA
    lda ram_marble_aux_chr + 5,x
    sta PPUDATA
    lda ram_marble_aux_chr + 6,x
    sta PPUDATA
    lda ram_marble_aux_chr + 7,x
    sta PPUDATA
    txa
    clc
    adc #$08
    tax
    dey
    bne @write_aux_strip
    rts

; Uploads 32 reversed nametable tiles from ram_scroll_row and 8 attribute bytes to PPU.
; In: zp_attr_dest, zp_row_dest_lo, zp_row_dest_hi
; Out: A, X, Y, C, Z, N, V
; Clobbers: none
upload_scroll_row:
    lda zp_row_dest_hi
    sta PPUADDR
    lda zp_row_dest_lo
    sta PPUADDR
    ldx #$18
@write_row_chunk:
    lda ram_scroll_row + 7,x
    sta PPUDATA
    lda ram_scroll_row + 6,x
    sta PPUDATA
    lda ram_scroll_row + 5,x
    sta PPUDATA
    lda ram_scroll_row + 4,x
    sta PPUDATA
    lda ram_scroll_row + 3,x
    sta PPUDATA
    lda ram_scroll_row + 2,x
    sta PPUDATA
    lda ram_scroll_row + 1,x
    sta PPUDATA
    lda ram_scroll_row,x
    sta PPUDATA
    txa
    sec
    sbc #$08
    tax
    bpl @write_row_chunk
    lda #>PPU_ATTR0
    sta PPUADDR
    lda zp_attr_dest
    sta PPUADDR
    ldy #$00
@write_attr_byte:
    lda ram_scroll_attributes,y
    sta PPUDATA
    iny
    cpy #$08
    bne @write_attr_byte
    rts
; Multi-pass busy-wait: X0 sets first inner trip count (0 = 256), p = Y sets outer passes (0 = 256).
; Total DEX executions: n = X0 + 256 * (p - 1) (not X0 * p).
; Returns X=Y=0, Z=1, N=0, A/C preserved; body costs 5n + 4p + 5 cycles (with RTS).
.ifdef VERSION_EU
; Entry setting Y = 6 and branching to delay_xy_passes (EU only).
delay_six_passes:
    ldy #$06
    bne delay_xy_passes
.endif

; Entry setting Y = 1 (n = X0) and falling through into delay_xy_passes (see contract below).
; In: X
; Out: X, Y, Z, N
; Clobbers: none
delay_one_pass:
    ldy #$01

; Busy-waits n = X0 + 256*(p-1) DEX iterations (0 encodes 256), preserving A and C.
; In: X, Y
; Out: X, Y, Z, N
; Clobbers: none
delay_xy_passes:
    dex
    bne delay_xy_passes
    dey
    bne delay_xy_passes
    rts

; NMI_MODE_SCROLL entry: runs animated upload, overlay step, or steady overlay raster split before input.
race_frame:
    ldy zp_overlay
    bmi @normal_race_upload
    lda zp_overlay_step
    bmi @steady_overlay_split
    jsr advance_overlay_step
    lda #$00
    sta bank_bus_table
.ifdef VERSION_EU
    jsr restore_scroll_and_mask
    ldx #$C8
    ldy #$06
    jsr delay_xy_passes
    jmp poll_race_input
.else
    jmp finish_race_upload
.endif
@normal_race_upload:
    jmp upload_animated_planes
@steady_overlay_split:
    jsr dispatch_overlay_split
    jmp poll_race_input

; Dispatches steady-state overlay raster split via raster_handlers[zp_overlay].
; In: zp_overlay
; Out: none
; Clobbers: A, Y, C, Z, N, zp_dispatch_lo, zp_dispatch_hi
dispatch_overlay_split:
    lda zp_overlay
    asl a
    tay
    lda raster_handlers,y
    sta zp_dispatch_lo
    lda raster_handlers + 1,y
    sta zp_dispatch_hi
    jmp (zp_dispatch_lo)
.ifdef VERSION_US
; RTS after indirect jump
    rts
.endif
raster_handlers:  .word run_intro_pattern_splits, run_intro_pattern_splits, run_intro_pattern_splits, run_intro_pattern_splits
    .word run_intro_pattern_splits, run_intro_pattern_splits, restore_scroll_and_select_page
    .word restore_scroll_and_select_page, restore_scroll_and_select_page, 0, restore_scroll_and_select_page
    .word restore_scroll_and_select_page, cycle_first_player_color, cycle_second_player_color
    .word cycle_both_player_colors, restore_scroll_and_select_page, restore_scroll_and_select_page
    .word restore_scroll_and_select_page
    .assert * - raster_handlers = (OVERLAY_EXTRA_TIME_R + 1) * 2, error, "raster_handlers table size"

; Performs 26 timed PPUCTRL BG-table ($1000/$0000) raster splits for intro banner (plus Silly band).
; Cycle-exact loop: PAL dummy loads and conditional NOP/branch pads below align scanline rate; keep intact.
run_intro_pattern_splits:
    jsr restore_scroll_and_select_page
    lda #$1A
    sta zp_arg0
.ifdef VERSION_EU
    lda zp_ppuctrl_shadow ; timing pad (3 cyc) before initial PAL banner delay
    ldx #$56
    ldy #$05
    jsr delay_xy_passes
.else
    lda zp_bank_shadow    ; timing pad (3 cyc) before initial NTSC banner delay
    ldx #$54
    ldy #$07
.endif
@split_band:
.ifdef VERSION_EU
    lda #$3F              ; PAL scanline timing pad (2 + 4 = 6 cyc); value discarded
    lda ram_page_one
.else
    jsr delay_xy_passes
.endif
    lda #(PPUCTRL_NMI_ENABLE | PPUCTRL_BG_1000 | PPUCTRL_SPR_1000)
    sta PPUCTRL
    ldx #$07
    jsr delay_one_pass
    lda #(PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_1000)
    sta PPUCTRL
.ifdef VERSION_EU
    lda #$1E              ; PAL scanline timing pad (2 + 4 = 6 cyc); value discarded
    lda ram_page_one
.endif
    lda zp_arg0        ; fractional scanline phase compensation (coarse/fine cycle pads)
.ifdef VERSION_EU
    and #$07
.else
    and #$03
.endif
    bne @pad_coarse_phase
.ifdef VERSION_EU
    nop                   ; +2 cyc every 8th PAL band
.endif
@pad_coarse_phase:
    lda zp_arg0
.ifdef VERSION_EU
    and #$01
.else
    and #$07
.endif
    bne @pad_fine_phase
.ifdef VERSION_EU
    nop                   ; +2 cyc on even PAL bands
.endif
@pad_fine_phase:
    ldy #$01
    ldx #$01
    dec zp_arg0
    bne @split_band
    lda zp_overlay
    cmp #COURSE_SILLY
    bne @splits_done
    ldx #$64
    ldy #$04
    jsr delay_xy_passes
    lda #(PPUCTRL_NMI_ENABLE | PPUCTRL_BG_1000 | PPUCTRL_SPR_1000)
    sta PPUCTRL
    ldx #$64
    ldy #$02
    jsr delay_xy_passes
    lda #(PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_1000)
    sta PPUCTRL
@splits_done:
    rts

; Restores PPU scroll/mask, selects AxROM NT1 (AXROM_PAGE_BIT), and adds PAL delay on EU.
restore_scroll_and_select_page:
    jsr restore_scroll_and_mask
    lda #AXROM_PAGE_BIT
    sta zp_bank_shadow
    AXROM_WRITE_CONST AXROM_PAGE_BIT
.ifdef VERSION_EU
    ldx #$C8
    ldy #$06
    jmp delay_xy_passes
.else
    rts
.endif

; Cycles P1 bonus sprite color at $3F1A and falls through into cycle_second_player_color.
cycle_both_player_colors:
    lda #$00
    ldy #$1A
    jsr write_cycling_palette_color

; Cycles P2 bonus sprite color at $3F1E and tail-calls restore_scroll_and_select_page.
cycle_second_player_color:
    lda #$08
    ldy #$1E
    jsr write_cycling_palette_color
    jmp restore_scroll_and_select_page

; Cycles P1 bonus sprite color at $3F1A and tail-calls restore_scroll_and_select_page.
cycle_first_player_color:
    lda #$00
    ldy #$1A
    jsr write_cycling_palette_color
    jmp restore_scroll_and_select_page

; Loads control-layout screen resources/CHR for zp_actor_index and enters NMI_MODE_LAYOUT.
setup_name_screen_resources:
    jsr prepare_name_screen
    lda #$01
    jsr upload_screen_sequence
    jsr upload_player_name_prompt
.ifdef VERSION_EU
    jsr upload_menu_font_chr
.else
    ldx #CHR_DESC_MENU_FONT_P0
    jsr call_chr_mode_zero
.endif
    ldx #SCREEN_CONTROL_PROMPT
    jsr call_screen_resource
    ldx #CHR_DESC_DEGREE_GLYPH
    jsr call_chr_mode_zero
    lda #NMI_MODE_LAYOUT
    jmp enable_rendering_and_wait

; Uploads one 16-byte 2-plane HUD digit tile from ram_hud_tile to PPU $1C00+zp_hud_tile_dest.
; In: zp_hud_tile_dest
; Out: A, X, Z, N
; Clobbers: none
upload_hud_tile:
    lda #$1C
    sta PPUADDR
    lda zp_hud_tile_dest
    sta PPUADDR
    ldx #$00
@write_tile_plane:
    lda ram_hud_tile,x
    sta PPUDATA
    lda ram_hud_tile + 1,x
    sta PPUDATA
    lda ram_hud_tile + 2,x
    sta PPUDATA
    lda ram_hud_tile + 3,x
    sta PPUDATA
    lda ram_hud_tile + 4,x
    sta PPUDATA
    lda ram_hud_tile + 5,x
    sta PPUDATA
    lda ram_hud_tile + 6,x
    sta PPUDATA
    lda ram_hud_tile + 7,x
    sta PPUDATA
    txa
    bne @tile_uploaded
    ldx #$08
    bne @write_tile_plane
@tile_uploaded:
    rts

; Clears all 8 KiB of CHR RAM ($0000..$1FFF) to zero via PPUDATA.
; In: none
; Out: A, X, Y, Z, N
; Clobbers: none
clear_chr_ram:
    lda PPUSTATUS
    lda #$00
    sta PPUADDR
    sta PPUADDR
    tay
    ldx #$20
@zero_chr_byte:
    sta PPUDATA
    dey
    bne @zero_chr_byte
    dex
    bne @zero_chr_byte
    rts

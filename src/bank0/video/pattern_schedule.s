; Bank 0: nmi_pattern_step, nine schedules, five parallel CHR columns.

; Uploads one scheduled CHR quad batch from ram_pattern_buffer or finalizes group palettes/wave state.
nmi_pattern_step:
    lda zp_pattern_step
    bmi @finish_group_stream
    ldy zp_pattern_group
    clc
    adc pattern_group_bases,y
    tax
    lda pattern_dest_hi,x
    sta PPUADDR
    lda pattern_dest_lo,x
    sta PPUADDR
    lda pattern_sizes,x
    tax
    ldy #$00
@upload_quad_loop:
    lda ram_pattern_buffer,y
    sta PPUDATA
    iny
    lda ram_pattern_buffer,y
    sta PPUDATA
    iny
    lda ram_pattern_buffer,y
    sta PPUDATA
    iny
    lda ram_pattern_buffer,y
    sta PPUDATA
    iny
    dex
    bne @upload_quad_loop
    jmp @restore_and_advance
@finish_group_stream:
    ldy zp_pattern_group
    beq @patch_group0_palette
    dey
    beq @patch_group1_palette
    dey
    beq @reset_wave_phase
    jmp @return_to_scroll_nmi
@reset_wave_phase:
    lda #$00
    sta zp_surface_phase
    sta zp_second_wave_enabled
    jmp @return_to_scroll_nmi
@patch_group1_palette:
    lda #>PPU_PALETTE
    sta PPUADDR
    lda #$0D
    sta PPUADDR
    lda #$19
    sta PPUDATA
    lda #$27
    sta PPUDATA
    lda #$00
    sta PPUDATA
    lda #>PPU_PALETTE
    sta PPUADDR
    lda #$15
    sta PPUADDR
    lda #$19
    sta PPUDATA
    lda #$2A
    sta PPUDATA
    lda #$0F
    sta PPUDATA
    jmp @return_to_scroll_nmi
@patch_group0_palette:
    lda #>PPU_PALETTE
    sta PPUADDR
    lda #$15
    sta PPUADDR
    lda #$00
    sta PPUDATA
    lda #$1C
    sta PPUDATA
    lda #$21
    sta PPUDATA
    lda #>PPU_PALETTE
    sta PPUADDR
    lda #$0D
    sta PPUADDR
    lda #$1C
    sta PPUDATA
    lda #$2C
    sta PPUDATA
    lda #$21
    sta PPUDATA
@return_to_scroll_nmi:
    lda #NMI_MODE_SCROLL
    sta zp_nmi_mode
@restore_and_advance:
    jsr restore_scroll_and_mask
    dec zp_pattern_step
.ifdef VERSION_EU
    jmp pal_delay_after_upload
.else
    jmp poll_race_input
.endif

; Nine upload groups emitted as five parallel 211-byte columns (PPU hi/lo, quad count, source lo/hi).
PATTERN_STEP_COUNT = 211

.macro pattern_step col, ppu_addr, quads, src
    .if col = 0
        .byte >ppu_addr
    .elseif col = 1
        .byte <ppu_addr
    .elseif col = 2
        .byte quads
    .elseif col = 3
        .byte <src
    .else
        .byte >src
    .endif
.endmacro

.macro PATTERN_SCHEDULE col
    ; Group 0 (34 steps, descending from 33 to 0)
    pattern_step col, $0040, $10, pattern_run_00
    pattern_step col, $0180, $10, pattern_run_01
    pattern_step col, $01C0, $10, pattern_run_02
    pattern_step col, $0250, $10, pattern_run_03
    pattern_step col, $02B0, $10, pattern_run_04
    pattern_step col, $02F0, $10, pattern_run_05
    pattern_step col, $0330, $10, pattern_run_06
    pattern_step col, $0370, $10, pattern_run_07
    pattern_step col, $03B0, $10, pattern_run_08
    pattern_step col, $0440, $10, pattern_run_09
    pattern_step col, $0480, $10, pattern_run_10
    pattern_step col, $0B00, $10, pattern_run_11
    pattern_step col, $0B40, $10, pattern_run_12
    pattern_step col, $0B80, $10, pattern_run_13
    pattern_step col, $0C00, $10, pattern_run_14
    pattern_step col, $0D30, $10, pattern_run_15
    pattern_step col, $0D70, $10, pattern_run_16
    pattern_step col, $0DB0, $10, pattern_run_17
    pattern_step col, $0E30, $10, pattern_run_18
    pattern_step col, $0F00, $10, pattern_run_19
    pattern_step col, $0F40, $10, pattern_run_20
    pattern_step col, $0F80, $10, pattern_run_21
    pattern_step col, $0210, $0C, pattern_run_22
    pattern_step col, $04C0, $0C, pattern_run_23
    pattern_step col, $0120, $08, pattern_run_24
    pattern_step col, $0010, $08, pattern_run_25
    pattern_step col, $0400, $08, pattern_run_26
    pattern_step col, $0150, $04, pattern_run_27
    pattern_step col, $0620, $08, pattern_run_28
    pattern_step col, $0700, $08, pattern_run_29
    pattern_step col, $0290, $04, pattern_run_30
    pattern_step col, $0760, $08, pattern_run_31
    pattern_step col, $07A0, $04, pattern_run_32
    pattern_step col, $0500, $08, pattern_run_33
    ; Group 1 (24 steps, descending from 23 to 0)
    pattern_step col, $0010, $10, pattern_run_34
    pattern_step col, $0440, $04, pattern_run_35
    pattern_step col, $0460, $04, pattern_run_36
    pattern_step col, $04E0, $04, pattern_run_37
    pattern_step col, $0660, $04, pattern_run_38
    pattern_step col, $0810, $08, pattern_run_39
    pattern_step col, $0980, $0C, pattern_run_40
    pattern_step col, $0A60, $04, pattern_run_41
    pattern_step col, $0A90, $04, pattern_run_42
    pattern_step col, $0AB0, $08, pattern_run_43
    pattern_step col, $0AE0, $08, pattern_run_44
    pattern_step col, $0C90, $08, pattern_run_45
    pattern_step col, $0CE0, $08, pattern_run_46
    pattern_step col, $0E20, $04, pattern_run_47
    pattern_step col, $0E50, $08, pattern_run_48
    pattern_step col, $0EA0, $08, pattern_run_49
    pattern_step col, $0F00, $04, pattern_run_50
    pattern_step col, $0700, $04, pattern_run_51
    pattern_step col, $0FB0, $04, pattern_run_52
    pattern_step col, $0060, $10, pattern_run_53
    pattern_step col, $0690, $10, pattern_run_54
    pattern_step col, $06D0, $0C, pattern_run_55
    pattern_step col, $00A0, $10, pattern_run_56
    pattern_step col, $00E0, $08, pattern_run_57
    ; Group 2 (37 steps, descending from 36 to 0)
    pattern_step col, $0100, $04, pattern_run_58
    pattern_step col, $0120, $10, pattern_run_59
    pattern_step col, $0180, $08, pattern_run_60
    pattern_step col, $01B0, $10, pattern_run_61
    pattern_step col, $01F0, $04, pattern_run_62
    pattern_step col, $0210, $0C, pattern_run_63
    pattern_step col, $0250, $0C, pattern_run_64
    pattern_step col, $02A0, $04, pattern_run_65
    pattern_step col, $0380, $04, pattern_run_66
    pattern_step col, $0470, $0C, pattern_run_67
    pattern_step col, $04B0, $0C, pattern_run_68
    pattern_step col, $0510, $0C, pattern_run_69
    pattern_step col, $0600, $10, pattern_run_70
    pattern_step col, $0640, $08, pattern_run_71
    pattern_step col, $0670, $08, pattern_run_72
    pattern_step col, $0710, $10, pattern_run_73
    pattern_step col, $0750, $08, pattern_run_74
    pattern_step col, $0790, $10, pattern_run_75
    pattern_step col, $07D0, $0C, pattern_run_76
    pattern_step col, $0840, $10, pattern_run_77
    pattern_step col, $0880, $10, pattern_run_78
    pattern_step col, $08C0, $08, pattern_run_79
    pattern_step col, $08F0, $10, pattern_run_80
    pattern_step col, $0930, $10, pattern_run_81
    pattern_step col, $09F0, $10, pattern_run_82
    pattern_step col, $0A30, $04, pattern_run_83
    pattern_step col, $0B00, $08, pattern_run_84
    pattern_step col, $0B30, $10, pattern_run_85
    pattern_step col, $0B70, $10, pattern_run_86
    pattern_step col, $0BB0, $10, pattern_run_87
    pattern_step col, $04F0, $08, pattern_run_88
    pattern_step col, $0C00, $10, pattern_run_89
    pattern_step col, $0C40, $04, pattern_run_90
    pattern_step col, $0D10, $10, pattern_run_91
    pattern_step col, $0D50, $10, pattern_run_92
    pattern_step col, $0D90, $10, pattern_run_93
    pattern_step col, $0DD0, $0C, pattern_run_94
    ; Group 3 (31 steps, descending from 30 to 0)
    pattern_step col, $05B0, $10, pattern_run_95
    pattern_step col, $05F0, $0C, pattern_run_96
    pattern_step col, $0660, $10, pattern_run_97
    pattern_step col, $06A0, $10, pattern_run_98
    pattern_step col, $06E0, $08, pattern_run_99
    pattern_step col, $0860, $10, pattern_run_100
    pattern_step col, $08A0, $0C, pattern_run_101
    pattern_step col, $0E00, $0C, pattern_run_102
    pattern_step col, $0940, $08, pattern_run_103
    pattern_step col, $0530, $10, pattern_run_104
    pattern_step col, $0570, $04, pattern_run_105
    pattern_step col, $07B0, $10, pattern_run_106
    pattern_step col, $03F0, $04, pattern_run_107
    pattern_step col, $0420, $08, pattern_run_108
    pattern_step col, $04F0, $04, pattern_run_109
    pattern_step col, $0590, $08, pattern_run_110
    pattern_step col, $0640, $04, pattern_run_111
    pattern_step col, $0810, $08, pattern_run_112
    pattern_step col, $0840, $04, pattern_run_113
    pattern_step col, $08F0, $08, pattern_run_114
    pattern_step col, $0920, $04, pattern_run_115
    pattern_step col, $09F0, $08, pattern_run_116
    pattern_step col, $0A20, $04, pattern_run_117
    pattern_step col, $0A90, $08, pattern_run_118
    pattern_step col, $0AD0, $04, pattern_run_119
    pattern_step col, $0AF0, $04, pattern_run_120
    pattern_step col, $0BE0, $08, pattern_run_121
    pattern_step col, $0C40, $04, pattern_run_122
    pattern_step col, $0CE0, $08, pattern_run_123
    pattern_step col, $0D20, $04, pattern_run_124
    pattern_step col, $0720, $10, pattern_run_125
    ; Group 4 (28 steps, descending from 27 to 0)
    pattern_step col, $0010, $10, pattern_run_126
    pattern_step col, $0050, $04, pattern_run_127
    pattern_step col, $0070, $0C, pattern_run_128
    pattern_step col, $00D0, $10, pattern_run_129
    pattern_step col, $0110, $10, pattern_run_130
    pattern_step col, $0F00, $10, pattern_run_131
    pattern_step col, $0F40, $10, pattern_run_132
    pattern_step col, $0F80, $10, pattern_run_133
    pattern_step col, $0FC0, $0C, pattern_run_134
    pattern_step col, $0E00, $10, pattern_run_135
    pattern_step col, $0E40, $0C, pattern_run_136
    pattern_step col, $0310, $04, pattern_run_137
    pattern_step col, $3F14, $01, pattern_run_138
    pattern_step col, $3F04, $01, pattern_run_139
    pattern_step col, $0180, $10, pattern_run_140
    pattern_step col, $01D0, $08, pattern_run_141
    pattern_step col, $0A60, $10, pattern_run_142
    pattern_step col, $0AA0, $10, pattern_run_143
    pattern_step col, $0AE0, $10, pattern_run_144
    pattern_step col, $0B30, $10, pattern_run_145
    pattern_step col, $0B70, $10, pattern_run_146
    pattern_step col, $0BB0, $10, pattern_run_147
    pattern_step col, $0BF0, $08, pattern_run_148
    pattern_step col, $0C40, $10, pattern_run_149
    pattern_step col, $0C80, $10, pattern_run_150
    pattern_step col, $0CC0, $10, pattern_run_151
    pattern_step col, $0D00, $10, pattern_run_152
    pattern_step col, $0D40, $0C, pattern_run_153
    ; Group 5 (21 steps, descending from 20 to 0)
    pattern_step col, $0330, $10, pattern_run_154
    pattern_step col, $0370, $08, pattern_run_155
    pattern_step col, $0A60, $0C, pattern_run_156
    pattern_step col, $0AA0, $08, pattern_run_157
    pattern_step col, $0B00, $0C, pattern_run_158
    pattern_step col, $0B50, $0C, pattern_run_159
    pattern_step col, $0B90, $0C, pattern_run_160
    pattern_step col, $0BC0, $0C, pattern_run_161
    pattern_step col, $0C10, $0C, pattern_run_162
    pattern_step col, $0F00, $0C, pattern_run_163
    pattern_step col, $0D00, $10, pattern_run_164
    pattern_step col, $0D40, $0C, pattern_run_165
    pattern_step col, $0D80, $10, pattern_run_166
    pattern_step col, $0DD0, $10, pattern_run_167
    pattern_step col, $0E10, $08, pattern_run_168
    pattern_step col, $0E40, $0C, pattern_run_169
    pattern_step col, $1310, $10, pattern_run_170
    pattern_step col, $1350, $10, pattern_run_171
    pattern_step col, $1390, $10, pattern_run_172
    pattern_step col, $13D0, $08, pattern_run_173
    pattern_step col, $3F14, $01, pattern_run_174
    ; Group 6 (17 steps, descending from 16 to 0)
    pattern_step col, $0400, $10, pattern_run_175
    pattern_step col, $0450, $10, pattern_run_176
    pattern_step col, $0490, $10, pattern_run_177
    pattern_step col, $04D0, $04, pattern_run_178
    pattern_step col, $04F0, $10, pattern_run_179
    pattern_step col, $0530, $04, pattern_run_180
    pattern_step col, $0010, $10, pattern_run_181
    pattern_step col, $0050, $04, pattern_run_182
    pattern_step col, $0090, $04, pattern_run_183
    pattern_step col, $00D0, $04, pattern_run_184
    pattern_step col, $0920, $04, pattern_run_185
    pattern_step col, $0940, $08, pattern_run_186
    pattern_step col, $08D0, $0C, pattern_run_187
    pattern_step col, $06E0, $08, pattern_run_188
    pattern_step col, $07A0, $04, pattern_run_189
    pattern_step col, $0870, $08, pattern_run_190
    pattern_step col, $0550, $0C, pattern_run_191
    ; Group 7 (11 steps, descending from 10 to 0)
    pattern_step col, $1190, $10, pattern_run_192
    pattern_step col, $11D0, $10, pattern_run_193
    pattern_step col, $1210, $10, pattern_run_194
    pattern_step col, $1250, $10, pattern_run_195
    pattern_step col, $1290, $10, pattern_run_196
    pattern_step col, $12D0, $10, pattern_run_197
    pattern_step col, $1310, $10, pattern_run_198
    pattern_step col, $1350, $10, pattern_run_199
    pattern_step col, $1390, $10, pattern_run_200
    pattern_step col, $13D0, $04, pattern_run_201
    pattern_step col, $3F14, $01, pattern_run_202
    ; Group 8 (8 steps, descending from 7 to 0)
    pattern_step col, $0A60, $10, pattern_run_203
    pattern_step col, $0AA0, $10, pattern_run_204
    pattern_step col, $0AE0, $10, pattern_run_205
    pattern_step col, $0C60, $10, pattern_run_206
    pattern_step col, $0890, $10, pattern_run_207
    pattern_step col, $02C0, $10, pattern_run_208
    pattern_step col, $3F04, $01, pattern_run_209
    pattern_step col, $0320, $0C, pattern_run_210
.endmacro

; Cumulative group bases and descending initial step counts (count - 1).
pattern_group_bases:  .byte $00, $22, $3A, $5F, $7E, $9A, $AF, $C0, $CB

pattern_group_steps:  .byte 34 - 1, 24 - 1, 37 - 1, 31 - 1, 28 - 1, 21 - 1, 17 - 1, 11 - 1, 8 - 1

pattern_dest_hi:
    PATTERN_SCHEDULE 0
    .assert (* - pattern_dest_hi) = PATTERN_STEP_COUNT, error, "pattern_dest_hi size"

pattern_dest_lo:
    PATTERN_SCHEDULE 1
    .assert (* - pattern_dest_lo) = PATTERN_STEP_COUNT, error, "pattern_dest_lo size"

pattern_sizes:
    PATTERN_SCHEDULE 2
    .assert (* - pattern_sizes) = PATTERN_STEP_COUNT, error, "pattern_sizes size"

pattern_sources_lo:
    PATTERN_SCHEDULE 3
    .assert (* - pattern_sources_lo) = PATTERN_STEP_COUNT, error, "pattern_sources_lo size"

pattern_sources_hi:
    PATTERN_SCHEDULE 4
    .assert (* - pattern_sources_hi) = PATTERN_STEP_COUNT, error, "pattern_sources_hi size"

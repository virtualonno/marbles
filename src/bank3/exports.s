; Bank 3: Export jumps, bus prefix where present and copyright.

.ifdef VERSION_EU
.segment "BANK3_HEAD"
bank_bus_table_3:
    PAL_BUS_PREFIX
.segment "BANK3"
.endif

; Bank 3 export vector jumping to upload_ppu_block to upload a raw or RLE CHR descriptor to PPU.
export_upload_ppu_block:
    jmp upload_ppu_block

; Bank 3 export vector jumping to build_hud_digits to compose HUD timer tiles or score strips.
export_build_hud_digits:
    jmp build_hud_digits

; Bank 3 export vector jumping to build_overlay_graphics to emit 2-digit time-award overlay sprites.
export_build_overlay_graphics:
    jmp build_overlay_graphics

; Bank 3 export vector jumping to convert_high_score to stream a 6-digit high score to PPUDATA.
export_convert_high_score:
    jmp convert_high_score

; Bank 3 export vector jumping to upload_course_patterns to unpack course CHR tiles to PPU.
export_upload_course_patterns:
    jmp upload_course_patterns

; Bank 3 export vector jumping to audio_init_track to initialize all four voices for a song.
export_audio_init_track:
    jmp audio_init_track

; Bank 3 export vector jumping to audio_tick to poll SFX requests and step the audio sequencer.
export_audio_tick:
    jmp audio_tick

; Bank 3 export vector jumping to audio_poll_request to route one ZP SFX request slot.
export_audio_poll_request:
    jmp audio_poll_request

; Bank 3 export vector jumping to copy_page_one_runs to unpack a wave patch list into page one.
export_copy_page_one_runs:
    jmp copy_page_one_runs

; Bank 3 export vector jumping to copy_animated_pattern to stage a 96-byte animated CHR frame.
export_copy_animated_pattern:
    jmp copy_animated_pattern

; Bank 3 export vector jumping to convert_u8_digits to convert unsigned byte X into digit offsets.
export_convert_u8_digits:
    jmp convert_u8_digits

bank3_copyright:
    RARE_COPYRIGHT

; Bank 2: init_course_pointers, six 12-byte headers.

; Copies 12-byte CourseHeader[zp_course] to zp_row_lo_table..zp_row_sprite_hi_table+1
; and clears zp_event_offset, zp_event_index (region-shifted on EU), and ram_event_flags.
; In: zp_course
; Out: A, X, Y, C, Z, N, V, zp_arg0, zp_event_offset, zp_event_index
; Clobbers: none
init_course_pointers:
    lda zp_course
    asl a
    asl a
    sta zp_arg0
    asl a
    adc zp_arg0
    tax
    ldy #$00
@copy_course_header:
    lda course_headers,x
    sta a:zp_row_lo_table,y
    inx
    iny
    cpy #COURSE_HEADER_BYTES
    bne @copy_course_header
    lda #$00
    sta zp_event_offset
    sta zp_event_index
    ldx #$0F
@clear_event_flags:
    sta ram_event_flags,x
    dex
    bpl @clear_event_flags
    rts

; Six words per course (`CourseHeader`), copied straight into `zp_row_lo_table`..`zp_row_sprite_hi_table+1`.
; The last two words select parallel high-byte columns for tiles and sprites.
.macro course_header nt_lo, attr, spr_lo, evts, nt_hi, spr_hi
    .word nt_lo, attr, spr_lo, evts, nt_hi, spr_hi
.endmacro

course_headers:
    course_header practice_nt_rows_lo,     practice_attr_rows,     practice_sprite_rows_lo,     practice_events,     practice_nt_rows_hi,     practice_sprite_rows_hi
    course_header beginner_nt_rows_lo,     beginner_attr_rows,     beginner_sprite_rows_lo,     beginner_events,     beginner_nt_rows_hi,     beginner_sprite_rows_hi
    course_header intermediate_nt_rows_lo, intermediate_attr_rows, intermediate_sprite_rows_lo, intermediate_events, intermediate_nt_rows_hi, intermediate_sprite_rows_hi
    course_header aerial_nt_rows_lo,       aerial_attr_rows,       aerial_sprite_rows_lo,       aerial_events,       aerial_nt_rows_hi,       aerial_sprite_rows_hi
    course_header silly_nt_rows_lo,        silly_attr_rows,        silly_sprite_rows_lo,        silly_events,        silly_nt_rows_hi,        silly_sprite_rows_hi
    course_header ultimate_nt_rows_lo,     ultimate_attr_rows,     ultimate_sprite_rows_lo,     ultimate_events,     ultimate_nt_rows_hi,     ultimate_sprite_rows_hi
    .assert * - course_headers = COURSE_COUNT * .sizeof(CourseHeader), error, "course_headers table size"

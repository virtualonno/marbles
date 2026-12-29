; Bank 2: Export jumps, bus prefix where present and copyright.

.ifdef VERSION_EU
.segment "BANK2_HEAD"
bank_bus_table_2:
    PAL_BUS_PREFIX
.segment "BANK2"
.endif

; Bank 2 export vector jumping to init_course_pointers to load course tables and clear event flags.
export_init_course_pointers:
    jmp init_course_pointers

; Bank 2 export vector jumping to build_scroll_row to emit row sprites and decode background tiles.
export_build_scroll_row:
    jmp build_scroll_row

; Bank 2 export vector jumping to read_actor_sequence to fetch the next path-mover step command.
export_read_actor_sequence:
    jmp read_actor_sequence

; Bank 2 export vector jumping to scan_scroll_events to spawn or retire actors in the scroll window.
export_scan_scroll_events:
    jmp scan_scroll_events

; Bank 2 export vector jumping to the unused_return no-op stub.
export_unused_return:
    jmp unused_return

; Bank 2 export vector jumping to update_aerial_groups to step Aerial platform groups and compose tiles.
export_update_aerial_groups:
    jmp update_aerial_groups

; Bank 2 export vector jumping to upload_screen_resource to write a nametable/attribute screen block.
export_upload_screen_resource:
    jmp upload_screen_resource

; Bank 2 export vector jumping to upload_chr_mode_zero to upload 1bpp CHR tiles into plane 0 only.
export_upload_chr_mode_zero:
    jmp upload_chr_mode_zero

; Bank 2 export vector jumping to upload_chr_mode_ff to upload 1bpp CHR/ASCII glyphs into plane 1.
export_upload_chr_mode_ff:
    jmp upload_chr_mode_ff

; Bank 2 export vector jumping to upload_chr_mode_one to upload 1bpp CHR tiles into both planes.
export_upload_chr_mode_one:
    jmp upload_chr_mode_one

; Bank 2 export vector jumping to project_visible_actors to project, depth-sort, and emit actor OAM.
export_project_visible_actors:
    jmp project_visible_actors

; Bank 2 export vector jumping to draw_projected_actor to emit OAM for a single projected actor X.
export_draw_projected_actor:
    jmp draw_projected_actor

bank2_copyright:
    RARE_COPYRIGHT

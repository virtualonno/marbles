; Marble Madness (NES) — zero page
; See docs/memory-map.md for test keys and banked access sites.
; Decimal sizes in bytes. Names describe a use, not exclusive ownership.

; Frame and input
zp_bank_shadow              = $00   ; 1 B [B] Bank-call save/restore byte: bank in bits 0..1, CIRAM page in bit 4; not a live mapper readback.
zp_ppuctrl_shadow           = $01   ; 1 B [B] Restore value for $2000, not every temporary write.
zp_ppumask_shadow           = $02   ; 1 B [B] Restore value for $2001.
zp_nmi_mode                 = $03   ; 1 B [B] Negative selects audio-only; otherwise even byte offset into NMI handler words.
zp_rng_state                = $04   ; 3 B [RNG] Rotate chain $06->$05->$04 with increment; mixes zp_rng_mix_a..c ($07..$09) into $04.
zp_rng_mix_a                = zp_rng_state + 3 ; 1 B [RNG] First low-ZP entropy mix input ($07) read by next_random.
zp_rng_mix_b                = zp_rng_state + 4 ; 1 B [RNG] Second low-ZP entropy mix input ($08) read by next_random.
zp_rng_mix_c                = zp_rng_state + 5 ; 1 B [RNG] Third low-ZP entropy mix input ($09) read by next_random.
zp_frame_counter            = $0A   ; 1 B [B] 8-bit main NMI counter, also initialized/adjusted by game logic.
zp_p1_held                  = $0B   ; 1 B [J] Current serial sample; A B Select Start U D L R from bit 7 down.
zp_p1_pressed               = $0C   ; 1 B [J] Newly set P1 bits only.
zp_p2_held                  = $0D   ; 1 B [J] Second port, same order.
zp_p2_pressed               = $0E   ; 1 B [J] Newly set P2 bits only.
zp_bank_target_lo           = $0F   ; 1 B [B] Export CPU address low; EU also saves return Y here.
zp_bank_target_hi           = $10   ; 1 B [B] Initialized to $80 and used by indirect bank dispatcher.
zp_two_player               = $12   ; 1 B [J] Player-count selector: 0 solo, 1 two-player.
zp_attract_phase            = $13   ; 1 B [I] Incremented on menu timeout; old low bit alternates scores and credits.
zp_arg0                     = $14   ; 2 B [S] Shared argument pair; ownership changes by subsystem.
zp_local0                   = $16   ; 6 B [S] Bank-local byte pool ($16..$1B), phase-aliased below.
zp_name_key                 = $1C   ; 1 B [J] Multi-phase scratch: name-entry grid key (0..27); Bank 1 raw surface code; results bonus total & scaled units (10*(x%10)) from convert_u8_digits.
zp_kernel_count             = $1D   ; 1 B [K] Multi-phase counter: $0700 visibility kernel / Aerial composer trip count; results bonus upper base-100 limb (10*hundreds + tens) from convert_u8_digits.
zp_input_state              = $1E   ; 1 B [J] Shared input state (name cursor, pad sample, quadrant, tile index).
zp_aux_byte                 = zp_input_state + 1 ; 1 B [S] Companion byte ($1F: saved Z, grid base, orbit bank offset, digit counter).
zp_scroll_x                 = $20   ; 1 B [B] First $2005 write (zero observed).
zp_scroll_y                 = $21   ; 1 B [B] Second $2005 write, distinct from world scroll.
zp_pad_shift_p1             = $22   ; 1 B [J] ROL accumulator during P1 read; also reused as scratch pointer low.
zp_pad_shift_p2             = $23   ; 1 B [J] ROL accumulator during P2 read; also scratch high.
zp_src_lo                   = $26   ; 1 B [V] Shared indirect source pointer low, including PPU streams.
zp_src_hi                   = $27   ; 1 B [V] Shared indirect source high.
zp_dispatch_lo              = $28   ; 1 B [B] Shared JMP vector low; aliased as zp_ppu_dst_lo during PPU writes.
zp_dispatch_hi              = $29   ; 1 B [B] Shared JMP vector high; aliased as zp_ppu_dst_hi during PPU writes.
zp_ppu_dst_lo               = zp_dispatch_lo ; 1 B [V] Alias: PPU destination address low (screens/rectangle queue).
zp_ppu_dst_hi               = zp_dispatch_hi ; 1 B [V] Alias: PPU destination address high (screens/rectangle queue).
zp_oam_cursor               = $2A   ; 1 B [V] OAM byte offset, advanced by emitters; zero also terminates output.
zp_chr_mode                 = $2D   ; 1 B [V] Bank 2 1-bit CHR descriptor mode ($00/(bits,0), $FF/(0,bits), $01/(bits,bits)).
zp_oam_attr                 = zp_chr_mode ; 1 B [V] Alias: sprite/overlay/caption OAM attribute flags & palette selector.
zp_cursor_x                 = $2E   ; 1 B [J] Name screen X, also sprite X scratch.
zp_cursor_y                 = $2F   ; 1 B [J] Name screen Y, also sprite Y scratch.

; Race, display and courses
zp_camera_lo                = $30   ; 1 B [P] Vertical world scroll low; feeds row selection and projection.
zp_camera_hi                = $31   ; 1 B [P] Vertical world scroll high.
zp_camera_step              = $32   ; 1 B [P] Camera vertical scroll step magnitude.
zp_row_camera_offset        = $33   ; 1 B [V] Scroll row bias passed from scroll_forward/backward to compute_row_addresses.
zp_course                   = $34   ; 1 B [S] Zero-based index; compare with 6 after increment.
zp_attr_dest                = $35   ; 1 B [V] Low destination for attribute row in $23xx.
zp_row_index                = $36   ; 1 B [V] Tile row derived from scroll plus offset.
zp_row_dest_lo              = $37   ; 1 B [V] Nametable row PPU address low.
zp_row_dest_hi              = $38   ; 1 B [V] Nametable row PPU address high.
zp_split_addr_lo            = $39   ; 1 B [V] Mid-frame $2006 low.
zp_split_addr_hi            = $3A   ; 1 B [V] Mid-frame $2006 high.
zp_split_tile               = $3B   ; 1 B [V] Mid-frame $2007 byte at that address.
zp_actor_index              = $3C   ; 1 B [P] Saved X for slot dispatch; player index on name screen.
zp_pattern_ptr_a            = $3D   ; 2 B [V] First little-endian indirect pattern source used by bank 1.
zp_pattern_ptr_b            = $3F   ; 2 B [V] Second little-endian pattern pointer in same builder.
zp_control_type             = $41   ; 2 B [J] One byte per player: 0 for 90 degrees, 1 for 45 degrees.
zp_timer_phase              = $43   ; 1 B [T] Counts active updates toward next timer tick.
zp_p1_time                  = $44   ; 1 B [T] Binary timer units for P1.
zp_p2_time                  = $45   ; 1 B [T] Binary timer units for P2.
zp_hud_tile_dest            = $47   ; 1 B [V] Low PPU address for $1Cxx digit tile.
zp_overlay                  = $48   ; 1 B [T] $FF for normal play, $0F pause, $0C solo finish, 0/1 first two intros.
zp_overlay_step             = $49   ; 1 B [T] Transition step; negative selects steady overlay processing.
zp_p1_score                 = $4A   ; 3 B [S] Three base-100 digits, most significant first.
zp_p2_score                 = $4D   ; 3 B [S] Same format at +3 (selector table 0,3).
zp_time_award               = $50   ; 1 B [T] Intro countdown transferred in steps to player time.
zp_intro_scroll             = $51   ; 1 B [P] Nonzero requests initial scrolling, cleared at $00F8.
zp_overlay_ptr              = $53   ; 2 B [V] Indirect pointer to current overlay text/layout descriptor.
zp_star_dx                  = $55   ; 2 B [V] Dizzy-star pair horizontal X offsets (two animated stars, indexed X=1..0).
zp_star_rise                = $57   ; 2 B [V] Dizzy-star pair vertical rise offsets (two animated stars, indexed X=1..0).
zp_star_tile                = $59   ; 2 B [V] Dizzy-star pair OAM tile IDs (two animated stars, indexed X=1..0).
zp_player_flags             = $5B   ; 2 B [P] Per-player hazard stun / dizzy-star lockout countdown.
zp_orbit_phase              = $5D   ; 2 B [P] Per-player orbit/airborne phase flag.
zp_bonus_banner_id          = $5F   ; 2 B [P] Per-player active floating bonus banner draw ID ($FF = none).
zp_bonus_banner_ticks       = $61   ; 2 B [P] Per-player floating bonus banner countdown ticks.
zp_upload_gate              = $63   ; 1 B [V] Zero enables indirect PPU copy; nonzero skips it.
zp_upload_dest_lo           = $64   ; 1 B [V] $2006 low for indirect copy.
zp_upload_dest_hi           = $65   ; 1 B [V] $2006 high for indirect copy.
zp_upload_src_lo            = $66   ; 1 B [V] CPU upload pointer low; <ram_pattern_buffer ($10) in static setup.
zp_upload_src_hi            = $67   ; 1 B [V] CPU upload pointer high; >ram_pattern_buffer ($01) in static setup.
zp_upload_length            = $68   ; 1 B [V] End offset for unrolled four-byte copy; $50 in static setup.
zp_row_lo_table             = $69   ; 2 B [V] Pointer to table of row pointer low bytes.
zp_attr_table               = $6B   ; 2 B [V] Pointer to interleaved attribute pointers.
zp_row_sprite_lo_table      = $6D   ; 2 B [V] Low-byte table pointer used by row sprite pass.
zp_scroll_events            = $6F   ; 2 B [V] Pointer to scroll-event stream indexed by event offset.
zp_row_hi_table             = $71   ; 2 B [V] High-byte counterpart to $69.
zp_row_sprite_hi_table      = $73   ; 2 B [V] High-byte counterpart to $6D.
zp_visible_last             = $75   ; 1 B [P] Last visible-list index; $FF empty.
zp_camera_bias              = $76   ; 2 B [P] Little-endian camera minus $C0 used for Y projection.
zp_menu_delay               = $78   ; 1 B [I] Title/menu delay decremented on masked frame boundaries.
zp_spawn_z_lo               = $79   ; 1 B [F] Scroll-event spawn Z low byte.
zp_path_contact             = $7A   ; 1 B [F] Path-mover contact flag and scroll-event spawn Z high byte.
zp_surface_result           = $7B   ; 1 B [F] Primary surface handler ID returned by Bank 1 probe.
zp_draw_last                = $7C   ; 1 B [P] Last queued slot index; $FF empty.
zp_draw_cursor              = $7D   ; 1 B [V] Saved OAM cursor across overlay/pause rendering.
zp_player_grounded              = $80   ; 2 B [P] Per-player grounded flag (nonzero = grounded; 0 = airborne; can take state 9 on mask abort).
zp_airborne_ticks           = $82   ; 2 B [F] Per-player airborne duration counter (impact check at 8, shatter threshold at 24).
zp_mask_cursor              = $85   ; 3 B [V] Bank 1 visibility-mask column/pointer scratch.
zp_checkpoint               = $88   ; 2 B [F] Saved surface/checkpoint selector per player.
zp_deferred_draw_slot             = $8A   ; 1 B [S] Deferred STATE_DEFERRED_ANIM draw slot queued by projection for race_loop ($FF = none).
zp_racing                   = $8B   ; 2 B [S] Per-player race-active flag, decremented at finish and cleared on timeout.
zp_in_game                  = $8D   ; 2 B [T] Player participation; unlike $8B retained across finish, cleared on timeout.
zp_saved_stack              = $8F   ; 1 B [K] Saved CPU stack pointer SP during Bank 1 $0700 RAM kernel execution.
zp_rollback_snapshot        = zp_saved_stack ; 6 B [P] Alias: 6-byte actor X/Y rollback snapshot ($8F..$94) for collision rollback.
zp_draw_anchor_x2           = zp_saved_stack ; 1 B [V] Alias: doubled metasprite X anchor offset in projection.s.
zp_rollback_x_lo            = $90   ; 1 B [P] Rollback snapshot X integer low ($90).
zp_rollback_x_hi            = $91   ; 1 B [P] Rollback snapshot X integer high ($91).
zp_rollback_y_frac          = $92   ; 1 B [P] Rollback snapshot Y fraction ($92); aliased as zp_view_top_row in ranking_frame/rectangle_queue.
zp_view_top_row             = zp_rollback_y_frac ; 1 B [V] Alias: top visible nametable row index ($92) for rectangle clipping.
zp_rollback_y_lo            = $93   ; 1 B [P] Rollback snapshot Y integer low ($93).
zp_rollback_y_hi            = $94   ; 1 B [P] Rollback snapshot Y integer high ($94).
zp_course_phase             = $95   ; 1 B [P] Course-wide animation/finish phase flags.
zp_pattern_step             = $96   ; 1 B [V] Countdown for NMI mode 8 upload, negative ends the stream.
zp_pattern_group            = $97   ; 1 B [V] Group selector for mode 8 pattern source/destination tables.
zp_stack_upload_vector      = $98   ; 2 B [V] Alternate indirect JMP to unrolled PLA to $2007 sequence.
zp_stack_upload_count       = $9A   ; 1 B [V] Accumulated transfer count tested before stack upload.
; Moving terrain cursors, delays, repeat counters and loop-back cursors
; (stepped by aerial_groups / terrain_response / pattern_schedule).
zp_surface_phase            = $9B   ; 1 B [P] Moving-surface phase counter.
zp_rect_queue_end           = $9C   ; 1 B [V] Rectangle-queue end byte cursor in page one ($0110+).
zp_aerial_phase             = $9D   ; 1 B [P] Aerial moving-platform cycle phase.
zp_group_cursor             = $9E   ; 3 B [P] Per-group bytecode cursor for the 3 Aerial platform groups.
zp_group_delay              = $A1   ; 3 B [P] Per-group delay countdown between Aerial program steps.
zp_group_repeat             = $A4   ; 3 B [P] Per-group loop repeat counter for Aerial programs.
zp_group_loop_cursor        = $A7   ; 3 B [P] Per-group saved loop-start cursor for Aerial programs.
zp_animated_upload_gate     = $AA   ; 1 B [V] Zero triggers animated plane upload from copy_animated_pattern -> upload_animated_planes.
; Surface probe abs(X-Y) step countdown and 16-bit surface height Z.
zp_surface_distance         = $AB   ; 1 B [F] Countdown steps along abs(X-Y) diagonal during surface probe.
zp_surface_height_lo        = $AC   ; 1 B [F] Probed 16-bit terrain surface height Z low.
zp_surface_height_hi        = $AD   ; 1 B [F] Probed 16-bit terrain surface height Z high.
zp_wall_response_gate       = $AE   ; 1 B [F] Wall-response enable gate written by Bank 1 surface probe ($AE).
zp_course_surface_ptr       = $AF   ; 2 B [F] Little-endian bank 1 surface directory pointer.

; Audio and other shared state
zp_track_index              = $B1   ; 1 B [A] Track selection on entry; advances to 8*ID+8 during setup ($28 = Silly course 4).
zp_audio_phase              = $B2   ; 1 B [A] Tick phase, compared with $B3 on ordinary path.
zp_audio_period             = $B3   ; 1 B [A] Period selected from track table.
zp_audio_stream             = $B4   ; 2 B [A] Little-endian temporary stream pointer in bank 3.
zp_audio_param              = $B6   ; 1 B [A] Audio mailbox parameter, packed SFX byte, or saved stream cursor Y during SFX phase.
zp_audio_vector             = $B7   ; 2 B [A] Little-endian audio handler vector, setup pointer, or modulator sign/period scratch.
zp_tempo_fraction           = $B9   ; 1 B [A] Fractional tempo accumulator for Silly course track ($B1 = $28).
zp_tempo_increment          = $BA   ; 1 B [A] Tempo increment raised by SEQ_ACCELERATE (+10, wraps to $66).
zp_second_wave_enabled      = $BB   ; 1 B [P] Nonzero enables second Intermediate wave (+22 mod 46); cleared after group 2.
zp_surface_step             = $BC   ; 2 B [P] Per-player surface step/friction flag.
zp_surface_secondary        = $BE   ; 1 B [F] Secondary surface code passed from bank 1 probe to bank 0.
zp_mask_cell_x              = $BF   ; 1 B [V] Bank 1 visibility mask world X cell (world X >> 3).
zp_mask_cell_y              = $C0   ; 1 B [V] Bank 1 visibility mask world Y cell (world Y >> 3).
zp_mask_record              = $C1   ; 1 B [V] Saved Y byte offset into Bank 1 visibility-record stream.
zp_finish_award_delay       = $C2   ; 1 B [S] Post-finish delay countdown (armed to 6, decrements on frame&15=0 before time bonus).

; Region-shifted zero page block (EUROPE sits two bytes lower than USA).
.ifdef VERSION_EU
ZP_REGION_SHIFT = -2
.else
ZP_REGION_SHIFT = 0
.endif
zp_score_delta              = zp_sound_requests - 14 ; 3 B [S] Pending score award bytes before addition ($C5 US / $C3 EU).
zp_overlay_phase            = zp_sound_requests - 9  ; 1 B [V] Overlay animation phase counter.
zp_overlay_line             = zp_sound_requests - 8  ; 1 B [V] Current overlay nametable row index.
zp_overlay_cursor           = zp_sound_requests - 7  ; 1 B [V] Overlay text stream byte offset.
zp_overlay_row_copy         = zp_sound_requests - 6  ; 1 B [V] Saved copy of even wrapped overlay row written by overlay_text.s.
zp_overlay_attr             = zp_sound_requests - 5  ; 1 B [V] Overlay attribute / palette work byte.
zp_surface_control          = zp_sound_requests - 4  ; 2 B [P] Per-player surface traction/ice mode selector.
zp_probe_slot               = zp_sound_requests - 2  ; 1 B [F] Saved actor index during Bank 1 surface probe.
zp_overlay_delay            = zp_sound_requests - 1  ; 1 B [V] Frame delay countdown for overlay transitions.
zp_sound_requests           = $D3 + ZP_REGION_SHIFT  ; 4 B [A] Four request bytes polled by frame low bits.
zp_event_offset             = $D7 + ZP_REGION_SHIFT  ; 1 B [P] Offset into scroll-event stream.
zp_event_index              = $D8 + ZP_REGION_SHIFT  ; 1 B [P] Index into event flags.
zp_marble_chr_dest          = $D9 + ZP_REGION_SHIFT  ; 1 B [V] PPU low address for 64-byte $1Fxx marble upload.
zp_marble_aux_dest          = $DA + ZP_REGION_SHIFT  ; 1 B [V] PPU low address for 32-byte $18xx companion upload.
zp_axis_accel               = zp_sound_requests + 8  ; 1 B [P] Current axis acceleration magnitude.
zp_contact_mode             = zp_sound_requests + 9  ; 1 B [P] Active actor-contact/collision impulse mode.
zp_floor_gap_min            = zp_sound_requests + 10 ; 1 B [P] Signed negative floor-gap tolerance ($FD/$F8) checked in Bank 1 probe.
zp_transfer_delay            = zp_sound_requests + 11 ; 2 B [P] Per-player transfer-tube delay countdown.
zp_transfer_offset          = zp_sound_requests + 13 ; 2 B [P] Per-player saved byte offset into transfer_records table.
zp_player_phase             = zp_sound_requests + 15 ; 2 B [P] Per-player control enable / movement phase.
zp_player_offset            = zp_sound_requests + 17 ; 2 B [P] Per-player ice/air traction gate (0 = ice/air path).
zp_pending_player_phase     = zp_sound_requests + 19 ; 1 B [F] Pending player phase computed by Bank 1 surface probe (default 1).
zp_player_contact           = zp_sound_requests + 20 ; 2 B [P] Per-player recent contact/action-zone status flags.
zp_probe_mode           = zp_sound_requests + 22 ; 1 B [F] Bank 1 surface-probe mode ($00 = height-only, $FF = full contact).
zp_checkpoint_remap         = $EA + ZP_REGION_SHIFT  ; 2 B [F] Bank 1 pointer for checkpoint selector remapping.
zp_surface_bonus_latched    = zp_sound_requests + 25 ; 2 B [S] Per-player surface-bonus awarded latch.
zp_score_mode               = zp_sound_requests + 27 ; 1 B [S] Rotating score-glyph OAM draw offset (+3 mod 14 per frame).
zp_caption_position         = zp_sound_requests + 28 ; 1 B [V] Active overlay caption row/tile cursor.
zp_reentry_tries            = zp_sound_requests + 29 ; 2 B [F] Per-player reentry checkpoint scan retry count.
zp_reentry_best_y           = zp_sound_requests + 31 ; 2 B [F] Per-player best candidate screen Y during reentry scan.
zp_reentry_best_id          = zp_sound_requests + 33 ; 2 B [F] Per-player best candidate checkpoint ID ($FF = none).
zp_marble_phase             = zp_sound_requests + 35 ; 2 B [P] Per-player marble rolling animation phase.
zp_marble_position          = zp_sound_requests + 37 ; 3 B [V] Marble CHR pattern selector (+0) & cached rolling frame index (+1,x).
zp_player_animation         = zp_sound_requests + 40 ; 2 B [P] Per-player bounce/drop visual Y offset.
zp_player_timer             = zp_sound_requests + 42 ; 2 B [P] Per-player secondary visual Y offset / timer.
zp_race_flag                = zp_sound_requests + 44 ; 1 B [T] Race-active / split-upload gate flag.
.ifdef VERSION_EU
zp_pal_pause_gate           = $FE   ; 1 B [B] EU only: NMI mode snapshot tested before honoring pause input.
.endif

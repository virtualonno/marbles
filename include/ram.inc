; Marble Madness (NES) — internal WRAM
; See docs/memory-map.md for test keys and banked access sites.
; Decimal sizes in bytes. Names describe a use, not exclusive ownership.

; Hardware stack page ($0100..$01FF): stack grows down from $01FF; lower bytes
; hold RLE pattern decode staging ($0110+), crush metasprites, rectangle queue,
; wave patches, and results/rankings staging across disjoint phases.
ram_page_one                = $0100 ; 256 B [V] Hardware stack ($01FF down) and phase-shared staging buffers.
ram_crush_p1                = ram_page_one + $08 ; 32 B [P] Dynamic crushed-marble metasprite buffer for P1 ($0108..$0127).
ram_crush_p2                = ram_crush_p1 + $20 ; 32 B [P] Dynamic crushed-marble metasprite buffer for P2 ($0128..$0147).
ram_pattern_buffer          = ram_page_one + $10 ; 16+ B [V] RLE pattern decode staging ($0110+; up to 96 B animated copy).

; OAM DMA page ($0200..$02FF): 64 four-byte OamEntry records (Y, tile, attr, X).
ram_oam                     = $0200 ; 256 B [V] OAM DMA shadow page (64 x OamEntry).
ram_oam_tile                = ram_oam + OamEntry::tile ; 256 B [V] OAM entry tile index field (+1).
ram_oam_attr                = ram_oam + OamEntry::attr ; 256 B [V] OAM entry attribute/palette field (+2).
ram_oam_x                   = ram_oam + OamEntry::x_pos ; 256 B [V] OAM entry X coordinate field (+3).

; Scroll, attribute, split-tile, and results-particle staging ($0300..$047F).
ram_hud_tile                = $0300 ; 16 B [V] Digit pattern staging, two 8-byte planes.
ram_scroll_row              = $0310 ; 32 B [V] Reverse-order nametable row; USA also uses it for overlay readback.
.ifndef VERSION_EU
overlay_readback_row         = ram_scroll_row ; USA overlay readback buffer selected by timing.inc.
.endif
ram_scroll_attributes       = $0330 ; 8 B [V] Eight output attribute bytes for the current scroll row.
ram_attr_shadow             = $0338 ; 64 B [V] 8x8 nametable attribute shadow grid ($0338..$0377), indexed by (row>>2)*8; overlaps results state.
ram_split_chr               = $0378 ; 16 B [V] Full 16-byte 2-plane CHR tile captured for sprite-0 raster split marker ($0378..$0387).
ram_split_plane1            = ram_split_chr + 8 ; 8 B [V] Plane 1 rows of ram_split_chr where bit 7 marks the split scanline ($0380..$0387).

; Results screen bouncing-particle arrays (32 particles, two axes at +$A0 stride;
; reuses $0300..$047F while race actors and scroll shadows are inactive).
ram_result_x_frac           = $0300 ; 32 B [P] Results particle X fractional coordinate (alias over $0300..$031F).
ram_result_x                = $0320 ; 32 B [P] Results particle X pixel coordinate (alias over $0320..$033F).
ram_result_x_dir            = $0340 ; 32 B [P] Results particle X bounce direction (0 = decreasing, 1 = increasing; $0340..$035F).
ram_result_x_vfrac          = $0360 ; 32 B [P] Results particle X fractional speed; nonzero also enables draw ($0360..$037F).
ram_result_x_vint           = $0380 ; 32 B [P] Results particle X integer speed ($0380..$039F).
ram_result_y_frac           = ram_result_x_frac  + RESULT_AXIS_STRIDE ; 32 B [P] Results particle Y fractional coordinate ($03A0..$03BF).
ram_result_y                = ram_result_x       + RESULT_AXIS_STRIDE ; 32 B [P] Results particle Y pixel coordinate ($03C0..$03DF).
ram_result_y_dir            = ram_result_x_dir   + RESULT_AXIS_STRIDE ; 32 B [P] Results particle Y bounce direction ($03E0..$03FF).
ram_result_y_vfrac          = ram_result_x_vfrac + RESULT_AXIS_STRIDE ; 32 B [P] Results particle Y fractional speed ($0400..$041F).
ram_result_y_vint           = ram_result_x_vint  + RESULT_AXIS_STRIDE ; 32 B [P] Results particle Y integer speed ($0420..$043F).
ram_result_attr             = $0440 ; 32 B [P] Results particle OAM attribute byte ($0440..$045F).
ram_result_tile             = $0460 ; 32 B [P] Results particle OAM base tile ID ($0460..$047F).

; Actor structure of arrays (eight slots; names refer to race use)
ram_x_frac                  = $0388 ; 8 B [P] World X fractional byte.
ram_x_lo                    = $0390 ; 8 B [P] World X integer low.
ram_x_hi                    = $0398 ; 8 B [P] World X integer high.
ram_y_frac                  = $03A0 ; 8 B [P] World Y fractional byte.
ram_y_lo                    = $03A8 ; 8 B [P] World Y integer low.
ram_y_hi                    = $03B0 ; 8 B [P] World Y integer high.
ram_z_frac                  = $03B8 ; 8 B [P] Vertical position fraction.
ram_z_lo                    = $03C0 ; 8 B [P] Vertical position integer low, added to screen Y.
ram_z_hi                    = $03C8 ; 8 B [P] Vertical position high; projected visibility uses $80 bias.
ram_vx_frac                 = $03D0 ; 8 B [P] X speed fraction.
ram_vx_int                  = $03D8 ; 8 B [P] X speed integer magnitude.
ram_vy_frac                 = $03E0 ; 8 B [P] Y speed fraction.
ram_vy_int                  = $03E8 ; 8 B [P] Y speed integer magnitude.
ram_vz_frac                 = $03F0 ; 8 B [P] Z speed fraction.
ram_vz_int                  = $03F8 ; 8 B [P] Z speed integer magnitude.
ram_actor_phase             = $0400 ; 8 B [F] State-specific phase/counter, e.g. states 7 and 8.
ram_actor_state             = $0408 ; 8 B [F] Nonzero dispatch ID. Players 0/1 normally state 1.
ram_x_subtract              = $0410 ; 8 B [P] Nonzero subtracts X speed; aliased for respawn/crush/name timers in other states.
ram_y_subtract              = $0418 ; 8 B [P] Nonzero subtracts Y speed; aliased for respawn countdown / name Y delta in other states.
ram_z_subtract              = $0420 ; 8 B [P] Nonzero subtracts Z speed; aliased as ram_captured_player in STATE_CAPTOR_HOLDING.
ram_respawn_timer_x         = ram_x_subtract ; 8 B [F] Alias: primary respawn/reentry countdown (states $0B/$26) or crush subframe ($2A).
ram_respawn_timer_y         = ram_y_subtract ; 8 B [F] Alias: secondary respawn/reentry countdown (states $0B/$26).
ram_captured_player         = ram_z_subtract ; 8 B [F] Alias: captured player slot index held by captor in STATE_CAPTOR_HOLDING ($1D).
ram_contact_handler         = $0428 ; 8 B [F] Contact dispatch index; negative skips.
ram_draw_id                 = $0430 ; 8 B [P] Drawing selector read by projected actor renderer.
ram_draw_param              = $0438 ; 8 B [P] State-dependent draw parameter passed to $2D.
ram_screen_x                = $0440 ; 8 B [P] Projected horizontal byte.
ram_screen_y                = $0450 ; 8 B [P] Projected vertical low byte.
ram_screen_y_hi             = $0458 ; 8 B [P] Projected high byte, $80 in visible page.
ram_depth_lo                = $0460 ; 8 B [P] Half sum of X and Y integer low.
ram_depth_hi                = $0468 ; 8 B [P] Half sum high.
ram_visible_slots           = $0470 ; 8 B [P] Visible entity indices, then reordered for drawing.
ram_draw_slots              = $0478 ; 8 B [P] Actor indices queued for projection.
ram_orbit_x                 = $0480 ; 32 B [P] Two paired 16-byte orbit point banks ($0480 P1, $0490 P2): 8 X bytes then 8 Y bytes.
ram_orbit_y                 = $0488 ; 8 B [P] P1 orbit sprite Y offsets (+8 from bank base; P2 Y bank at $0498).

; Audio sequencer & SFX engine ($04A0..$055F; 4-byte stride per voice).
; First four tables hold 8 voices (0..3 music [$00/$04/$08/$0C], 4..7 SFX [$10/$14/$18/$1C]);
; last four modulation tables hold 4 music voices only ($00/$04/$08/$0C).
ram_audio_slots             = $04A0 ; 32 B [A] VoiceSlot[8]: kind/status (+0), timer (+1), stream PC lo/hi (+2/+3).
ram_audio_timer             = ram_audio_slots + VoiceSlot::timer ; 32 B [A] VoiceSlot::timer (+1).
ram_audio_pc_lo             = ram_audio_slots + VoiceSlot::pc_lo ; 32 B [A] VoiceSlot::pc_lo (+2).
ram_audio_pc_hi             = ram_audio_slots + VoiceSlot::pc_hi ; 32 B [A] VoiceSlot::pc_hi (+3).

ram_audio_regs              = $04C0 ; 32 B [A] VoiceRegs[8]: APU control (+0), sweep (+1), period lo (+2), period hi/len (+3).
ram_apu_sweep               = ram_audio_regs + VoiceRegs::sweep ; 32 B [A] VoiceRegs::sweep (+1).
ram_apu_period_lo           = ram_audio_regs + VoiceRegs::period_lo ; 32 B [A] VoiceRegs::period_lo (+2).
ram_apu_period_hi           = ram_audio_regs + VoiceRegs::period_hi_length ; 32 B [A] VoiceRegs::period_hi_length (+3).
ram_fx_period_hi            = ram_audio_regs + AUDIO_FX_BIAS + VoiceRegs::period_hi_length ; 16 B [A] Rebased SFX VoiceRegs::period_hi_length (+19).

ram_audio_return            = $04E0 ; 32 B [A] VoiceReturn[8]: repeat return lo/hi (+0/+1), repeats (+2), phrase lo / SFX Y (+3).
ram_audio_ret_hi            = ram_audio_return + VoiceReturn::ret_hi ; 32 B [A] VoiceReturn::ret_hi (+1).
ram_audio_repeats           = ram_audio_return + VoiceReturn::repeats ; 32 B [A] VoiceReturn::repeats (+2).
ram_audio_phrase_lo         = ram_audio_return + VoiceReturn::phrase_lo ; 32 B [A] VoiceReturn::phrase_lo (+3, music phrase restart low).
ram_audio_fx_cursor         = ram_audio_return + VoiceReturn::phrase_lo ; 16 B [A] VoiceReturn::phrase_lo (+3, SFX stream Y offset).

ram_audio_cmd               = $0500 ; 32 B [A] VoiceCommand[8]: duration_mode (+0), level (+1), level_param (+2), pending_sfx (+3); page $0500 also cleared whole in clear_game_ram.
ram_audio_level             = ram_audio_cmd + VoiceCommand::level ; 32 B [A] VoiceCommand::level (+1).
ram_audio_level_param       = ram_audio_cmd + VoiceCommand::level_param ; 32 B [A] VoiceCommand::level_param (+2).
ram_audio_pending_sfx       = ram_audio_cmd + VoiceCommand::pending_sfx ; 32 B [A] VoiceCommand::pending_sfx (+3).

ram_audio_vibrato           = $0520 ; 16 B [A] VoiceVibrato[4]: extent (+0), half_left (+1), reload (+2), clock (+3).
ram_vib_half_left           = ram_audio_vibrato + VoiceVibrato::half_left ; 16 B [A] VoiceVibrato::half_left (+1).
ram_vib_reload              = ram_audio_vibrato + VoiceVibrato::reload ; 16 B [A] VoiceVibrato::reload (+2).
ram_vib_clock               = ram_audio_vibrato + VoiceVibrato::clock ; 16 B [A] VoiceVibrato::clock (+3).

ram_audio_mod               = $0530 ; 16 B [A] VoiceMod[4]: vib_delta (+0), bend_reload (+1), level_clock (+2), bend_clock (+3).
ram_bend_reload             = ram_audio_mod + VoiceMod::bend_reload ; 16 B [A] VoiceMod::bend_reload (+1).
ram_level_clock             = ram_audio_mod + VoiceMod::level_clock ; 16 B [A] VoiceMod::level_clock (+2).
ram_bend_clock              = ram_audio_mod + VoiceMod::bend_clock ; 16 B [A] VoiceMod::bend_clock (+3).

ram_audio_bend              = $0540 ; 16 B [A] VoiceBend[4]: steps_left (+0), delay (+1), delta (+2), invert_left (+3).
ram_bend_delay              = ram_audio_bend + VoiceBend::delay ; 16 B [A] VoiceBend::delay (+1).
ram_bend_delta              = ram_audio_bend + VoiceBend::delta ; 16 B [A] VoiceBend::delta (+2).
ram_bend_invert_left        = ram_audio_bend + VoiceBend::invert_left ; 16 B [A] VoiceBend::invert_left (+3).

ram_audio_envelope          = $0550 ; 16 B [A] VoiceEnvelope[4]: target_or_step (+0), tremolo_left (+1), mode (+2), reload (+3).
ram_tremolo_left            = ram_audio_envelope + VoiceEnvelope::tremolo_left ; 16 B [A] VoiceEnvelope::tremolo_left (+1).
ram_level_mode              = ram_audio_envelope + VoiceEnvelope::mode ; 16 B [A] VoiceEnvelope::mode (+2).
ram_level_reload            = ram_audio_envelope + VoiceEnvelope::reload ; 16 B [A] VoiceEnvelope::reload (+3).

.assert ram_fx_period_hi - ram_audio_regs = 19, error, "rebased SFX VoiceRegs::period_hi_length offset must be 19"

.ifdef VERSION_EU
ram_pal_audio_phase         = $0560 ; 1 B [A] EU only, add $33 each tick for extra sequencer pass on carry.
.endif

; Regional workspace and persistent data (EUROPE sits one byte higher than USA).
.ifdef VERSION_EU
RAM_REGION_SHIFT = 1
.else
RAM_REGION_SHIFT = 0
.endif
ram_pattern_select          = $059D + RAM_REGION_SHIFT ; 12 B [V] Selector bytes cleared in bank 1 for RAM code patching.
ram_event_flags             = $05A9 + RAM_REGION_SHIFT ; 16 B [P] Scroll-event flags, cleared at course initialization.
ram_pattern_1840_index      = $05C9 + RAM_REGION_SHIFT ; 1 B [V] Index into pattern source table for $1840 upload.
; Scroll-event actor map, followed by four origin coordinate columns and path ID.
ram_event_actor_slot        = ram_pattern_select - 56 ; 16 B [P] Scroll-event index -> active actor slot ID ($0565 US / $0566 EU).
ram_origin_x_lo             = ram_pattern_select - 40 ; 8 B [P] Spawn origin world X low per actor slot.
ram_origin_x_hi             = ram_pattern_select - 32 ; 8 B [P] Spawn origin world X high per actor slot.
ram_origin_y_lo             = ram_pattern_select - 24 ; 8 B [P] Spawn origin world Y low per actor slot.
ram_origin_y_hi             = ram_pattern_select - 16 ; 8 B [P] Spawn origin world Y high per actor slot.
ram_origin_path             = ram_pattern_select - 8  ; 8 B [P] Spawn path/sequence ID per actor slot.
ram_actor_event_index       = ram_event_flags + 16    ; 8 B [P] Actor slot -> scroll-event index for deactivation flag update ($05B9 US / $05BA EU).
ram_actor_delay             = ram_event_flags + 24    ; 8 B [P] Per-actor mover delay countdown ($05C1 US / $05C2 EU).
ram_race_music_gate         = ram_pattern_1840_index + 1 ; 1 B [A] Nonzero enables US music APU register writes; zero suppresses during pause ($05CA US / $05CB EU).
ram_wand_timer              = ram_race_music_gate + 1 ; 1 B [T] Magic-wand bonus countdown (1..127; wraps to add 10s to both players).
ram_wand_race_budget        = ram_race_music_gate + 2 ; 1 B [T] Remaining wand appearances across the race (initialized to 3).
ram_wand_course_budget      = ram_race_music_gate + 3 ; 1 B [T] Remaining wand appearances on current course (initialized to 1).
ram_probe_continue_fall     = ram_race_music_gate + 4 ; 1 B [F] Bank 1 surface-probe fall flag (default 1; cleared on clamp to force respawn).
.ifdef VERSION_EU
ram_pal_ppu_row             = $05D1 ; 32 B [V] EU-only overlay readback and replay via $2007.
overlay_readback_row         = ram_pal_ppu_row ; EU overlay readback buffer selected by timing.inc.
.endif
ram_player_names            = $0600 ; 12 B [J] Two six-byte names, letters 1..26, $24 during editing.
ram_high_scores             = $060C ; 90 B [I] Ten ScoreRow records: six name bytes then three base-100 score bytes ($060C..$0665).
ram_score_candidate         = $0666 ; 9 B [S] 11th bubble-sort ScoreRow slot (+0 name, +6..+8 score) immediately before $066F.
ram_marble_chr              = $066F ; 64 B [V] PPU pattern staging for $1Fxx; also name cursor.
ram_marble_aux_chr          = $06AF ; 32 B [V] Companion pattern staging for $18xx.
ram_actor_aux               = $06CF ; 8 B [F] State-specific auxiliary byte/cursor per actor (aerial group ID, press index, path cursor, silly mover ID, timed overlay timer, marble variant).
ram_aerial_cell_phase       = $06D7 ; 36 B [F] Moving-cell phases ($06D7..$06FA) shared with bank 1 terrain lookup.
ram_beginner_y_delta        = $06FB ; 2 B [P] Per-player Beginner force-field screen-Y elevation offset ($06FB..$06FC).
ram_pattern_kernel          = $0700 ; 93 B [K] Two copied, patched executable loops at $0700 and $0728 ($0700..$075C).
ram_overlay_seed            = $0760 ; 32 B [V] Copied during course upload and read when building overlay graphics ($0760..$077F).
ram_aerial_tiles            = $0760 ; 108 B [V] Aerial 3x36 tile composition grid ($0760..$07CB); shares first 32 B with ram_overlay_seed.
ram_score_glyphs            = $07CC ; 14 B [V] Two 7-tile HUD/results score glyph strips: P1 ($07CC..$07D2) and P2 ($07D3..$07D9).
ram_p2_score_glyphs         = ram_score_glyphs + SCORE_GLYPH_WIDTH ; 7 B [V] P2 score glyph strip ($07D3..$07D9; right-aligned).
ram_group_blocked           = $07DA ; 3 B [F] Nonzero blocks the matching aerial group program from advancing ($07DA..$07DC).
ram_hazard_phase_base       = $07DD ; 1 B [F] Global contact-hazard cycle offset (+4 mod 16 every 256 frames).
ram_group_x_lo              = $07DE ; 3 B [P] Aerial group world X low (compared during projected draw order).
ram_group_x_hi              = $07E1 ; 3 B [P] Aerial group world X high.
ram_group_y_lo              = $07E4 ; 3 B [P] Aerial group world Y low.
ram_group_y_hi              = $07E7 ; 3 B [P] Aerial group world Y high.
ram_group_draw_id           = $07EA ; 3 B [P] Aerial group drawing selector ($07EA..$07EC, e.g. DRAW_AERIAL_GRID).
ram_action_step_timer       = $07ED ; 2 B [P] Per-player action-zone speed-boost countdown ($07ED..$07EE).
ram_aerial_z_offset         = $07EF ; 2 B [P] Per-player aerial platform height offset.
ram_ultimate_mask_phase     = $07F1 ; 1 B [V] Ultimate moving-mask phase tested during bank 1 visibility.
ram_respawn_count           = $07F2 ; 2 B [F] Per-player counter incremented in state 9 up to $14.
ram_pattern_actor           = $07F4 ; 1 B [V] Nonzero slot selects actor patterns for upload.
ram_capture_target_x_lo     = $07F6 ; 2 B [F] Per-player saved captor target X low ($07F6..$07F7).
ram_capture_target_x_hi     = $07F8 ; 2 B [F] Per-player saved captor target X high ($07F8..$07F9).
ram_capture_target_y_lo     = $07FA ; 2 B [F] Per-player saved captor target Y low ($07FA..$07FB).
ram_capture_target_y_hi     = $07FC ; 2 B [F] Per-player saved captor target Y high ($07FC..$07FD).

---
schema: monograph.findings.v1
slug: unused-content-and-dead-code
title: Unused content, dead routines, and open ROM bytes
kind: unused-content
status: evidenced
basis: [source, build-diff]
builds: [USA, EUROPE]
order: 30
---

# Unused content, dead routines, and open ROM bytes

> **Abstract.** Full reachability and pointer-reference audits across all 131,072 PRG-ROM bytes identify five uncalled routines, five uninvoked audio sequencer opcodes (plus one unused song slot and 16-byte preset table), four unreachable terrain surface handlers, two unreferenced visibility shapes, 72 dead overlay geometry bytes, a 21-byte duplicate metasprite escape table, and the exact 4 bytes in `usa` (2 bytes in `europe`) that remain explicitly open rather than speculatively interpreted.

## Functional verdict

| Question | Verdict | Scope |
| --- | --- | --- |
| Are there unreachable routines in the retail cartridges? | Yes: 5 in USA (4 in Europe, which deleted `00:A3DE`), including an exported Bank 2 `rts` (`export_unused_return`). | `usa`, `europe` |
| Does the Bank 3 audio engine contain unused sequencer features? | Yes: 5 valid opcodes (`$02`, `$03`, `$09` + 16 B `apu_presets`, `$10`, `$11`), null `SONG_8`, and 4 zero words at `note_periods[$BD..$C0]`. | `usa`, `europe` |
| How many PRG bytes remain genuinely open (unassigned purpose)? | Exactly `4` bytes in USA (`00:A3D5..A3D6` = `14 2C` and `01:D0C7..D0C8` = `00 60`) and `2` bytes in Europe (`01:D0BF..D0C0` = `00 60`). | `usa`, `europe` |

## Uncalled routines and unreachable stubs

### Five dead routines survive in Bank 0 and Bank 2 (four in Europe)

Static call-graph and jump-table resolution across all four PRG banks confirms zero callers for five routines:

1. **`src/bank0/race/course_setup.s` (`00:94DB` USA):** initializes `zp_player_flags,x = $FF` and `zp_star_rise = $10/$16` (an orphaned dizzy-star helper).
2. **`src/bank0/physics/player_motion.s` (`unused_subtract_slot_height`, `00:C09B` USA):** subtracts `A` from actor `Y`'s 16-bit `ram_z_lo/hi` and clears `ram_actor_phase,y`.
3. **`src/bank0/boot/system_io.s` (`00:FC45` USA):** loads `PPUCTRL_NMI_ENABLE | PPUCTRL_SPR_1000` and branches into `enable_rendering_clipped_left`.
4. **`src/bank0/overlays/overlay_frames.s` (`00:A3DE`–`$A3E5`, USA only):** `lda zp_race_flag; bne @skip; jmp upload_marble_patterns; rts` — deleted outright in Europe when Bank 0 space was reclaimed for `count_split_delay_players`.
5. **`src/bank2/draw_helpers.s` (`unused_return: rts`, exported via `export_unused_return` in `src/bank2/exports.s`):** a 1-byte `rts` occupying a full 3-byte Bank 2 export slot with zero callers across the cartridge.

Small unreachable control-flow tails also sit at `src/bank0/video/rectangle_queue.s` (`sec; rts` after `jmp`/`beq`), `src/bank0/physics/terrain_response.s` (stray `rts` after `tilt_impulse`), and `src/bank0/race/course_setup.s` (a no-op `cmp #COURSE_AERIAL; beq @camera_ready` immediately before `cmp #COURSE_SILLY; bne @camera_ready`).

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank0/race/course_setup.s`; `src/bank0/physics/player_motion.s`, `unused_subtract_slot_height`; `src/bank0/boot/system_io.s`; `src/bank0/overlays/overlay_frames.s`; `src/bank2/draw_helpers.s`, `unused_return`; `src/bank2/exports.s`, `export_unused_return`.

## Unused audio opcodes, terrain handlers, and data tables

### Five Bank 3 audio opcodes, `SONG_8`, and `ppu_block_descriptors[23]` are never invoked

Out of 19 entries in `sequence_handlers` (`$00`–`$12` in `src/bank3/audio_engine.s`), five complete handlers are never referenced by any of the 10 retail songs in `src/bank3/music_sequences.s`: `$02` (`audio_clear_effect_low_bit`), `$03` (`audio_yield`), `$09` (`audio_write_apu_preset`, leaving the 16-byte `apu_presets` table unreached), `$10` (`audio_start_tremolo`), and `$11` (`audio_disable_level_modulation`). Alongside them sit null song row `SONG_8` (`.word 0, 0, 0, 0` in `song_channels` with `song_dividers[8] = 2`), four trailing zero words at `note_periods[$BD..$C0]`, two zero pad bytes after `sfx_mute`, and an empty null descriptor at `ppu_block_descriptors` slot `23` (`src/bank3/ppu_blocks.s`).

Basis: source
Builds: USA; EUROPE
Proof: `src/bank3/audio_engine.s`, `sequence_handlers`, `apu_presets`, `song_dividers`; `src/bank3/audio_tables.s`, `song_channels`, `note_periods`, `sfx_mute`; `src/bank3/ppu_blocks.s`, `ppu_block_descriptors`.

### Uncalled terrain handlers, visibility shapes, overlay columns, and duplicate escape tables

Four subsystems carry verified unused tables or dispatch entries:

- **Terrain & contact dispatch:** four of 74 `surface_handlers` (`$14` `surface_repeat_flat`, `$16`, `$1E`, `$1F`) never execute across all six course streams (`$14/$94` expands to `$03/$83` before dispatch); trailing `contact_handlers` entries `$4A`–`$50` (7 entries) are unreachable beyond `$49`; entry `$28` (`contact_use_flat_drag`) is shadowed because terrain only emits `$A8` (bit 7 set = Transfer Tube #0); and `extended_drop_lo/hi` (`src/bank1/terrain/practice_terrain.s`) pads unused opcode slots `$5A`, `$5B`, `$5F`, `$60` with `$9999` sentinels.
- **Visibility masks (`src/bank1/visibility/visibility_shapes.s`, `src/bank1/marble/mask_lookup.s`):** visibility shapes `$48` and `$49` are never referenced by any course mask table, and 8×8 silhouette `$0A` is never referenced by any visibility shape.
- **Overlay geometry (`src/bank0/overlays/overlay_text.s`):** `72` unreferenced bytes sit immediately behind the active 18-entry overlay tables (`18` unused row-height bytes after `overlay_positions` and `54` unused bytes behind `overlay_start_col`).
- **Bank 0 duplicate metasprite escape table (`src/bank0/chr_streams/actor_and_aerial_chr.s`):** `unused_drawing_escape_copy` (`21` bytes) is a verbatim dead copy of Bank 2's active `drawing_escape_tile`/`attr`/`x` table (`src/bank2/drawings.s`).

Basis: source
Builds: USA; EUROPE
Proof: `src/bank1/terrain/surface_probe.s`, `surface_handlers`, `surface_repeat_flat`; `src/bank0/physics/contact_dispatch.s`, `contact_handlers`; `src/bank1/visibility/visibility_shapes.s`; `src/bank1/marble/mask_lookup.s`; `src/bank0/overlays/overlay_text.s`; `src/bank0/chr_streams/actor_and_aerial_chr.s`, `unused_drawing_escape_copy`.

## The 4 USA / 2 Europe genuinely open bytes

### Two 2-byte gaps remain unreferenced by any code or pointer across the entire ROM

Rather than assigning speculative interpretations, two tiny byte gaps remain explicitly marked open in source and extent audits:

1. **`unused_overlay_frames_gap` (`00:A3D5`–`$A3D6` = `$14, $2C`, USA only, `src/bank0/overlays/overlay_frames.s`):** sits immediately between `setup_course_time_award`'s tail `jmp hide_unused_sprites` and `call_marble_patterns`, right beside the dead USA stub `00:A3DE`. Zero Bank 0 pointers target `$A3D5`–`$A3D6`, `$14` is an illegal 6502 opcode, and Europe removed both `$14 $2C` and `00:A3DE` cleanly — establishing it as an orphaned 2-byte remnant from an edited routine.
2. **`unused_checkpoint_gap` (`01:D0C7`–`$D0C8` USA / `01:D0BF`–`$D0C0` Europe = `$00, $60`, `src/bank1/terrain/checkpoints.s`):** sits immediately after `set_y_cell_center`'s `rts` (`$60`) and before `checkpoint_bases` (`$00 $2B $53 $7B $B9 $F2`), with zero incoming pointers in either build — consistent with an orphaned `brk; rts` or stray zero + extra `rts` tail stub.

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank0/overlays/overlay_frames.s`, `unused_overlay_frames_gap`; `src/bank1/terrain/checkpoints.s`, `unused_checkpoint_gap`, `set_y_cell_center`, `checkpoint_bases`.

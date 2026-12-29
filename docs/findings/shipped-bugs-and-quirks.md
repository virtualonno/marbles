---
schema: monograph.findings.v1
slug: shipped-bugs-and-quirks
title: Shipped bugs and implementation quirks
kind: mechanics
status: evidenced
basis: [source, build-diff]
builds: [USA, EUROPE]
order: 20
---

# Shipped bugs and implementation quirks

> **Abstract.** Direct inspection of the matched 6502 sources exposes six concrete defects shipped in retail *Marble Madness* cartridges: a dead Aerial Vacuum Cleaner Y-axis impulse table, an unreachable Practice finish-chute fractional speed store, an off-by-one typo in the marble rotation lookup table, dead control-flow residue in actor animation, a redundant double CHR upload in Europe, and three USA Magic Wand / transfer-tube defects patched in the 1990 European revision.

## Functional verdict

| Question | Verdict | Scope |
| --- | --- | --- |
| Does Aerial's Vacuum Cleaner apply different X and Y suction strengths? | No: `@pull_nearby_player` loads `press_impulse_y` into `$15` but mistakenly reads `$14` (`press_impulse_x`) for both axes, leaving `press_impulse_y` dead. | `usa`, `europe` |
| Does Practice's finish chute coast at `1.25` px/frame like Courses 2–6? | No: `bne @trigger_finish_sfx` right after `lda #$01` is always taken, skipping `lda #$40; sta ram_vy_frac,x` and coasting at `1.0` px/frame. | `usa`, `europe` |
| Is the 16×16 marble `rotation_lookup` table perfectly periodic? | No: offset `$4C` stores `3` instead of `4` in the otherwise 8×8-periodic lookup grid. | `usa`, `europe` |
| Did Europe introduce any benign regression when refactoring course CHR loading? | Yes: `course_chr_primary` and `course_chr_secondary` both list `PPU_BLOCK_PRACTICE_EXTRA` and `PPU_BLOCK_AERIAL_EXTRA`, uploading each block twice back-to-back. | `europe` |

## Physics and actor bugs

### Aerial Vacuum Cleaner ignores `press_impulse_y` on both builds

When a player marble enters suction range (`< $10` world units) of either Aerial Vacuum Cleaner (`STATE_MOVING_PRESS` = `$29`), `@pull_nearby_player` (`src/bank0/actors/actor_dispatch.s`) fetches the press's directional pull pair from `press_impulse_x,y` (`2, 2, 2, 2, 8, 8`) into `zp_arg0` (`$14`) and `press_impulse_y,y` (`8, 8, 8, 8, 2, 2`) into `zp_arg0 + 1` (`$15`). Immediately afterward, however, both the Y-velocity adjustment and the X-velocity adjustment load **`zp_arg0`** (`$14`), never reading `zp_arg0 + 1` (`$15`). As a result, all six entries of `press_impulse_y` have zero runtime effect and the Vacuum Cleaner pulls isotropically along both axes using only `press_impulse_x`.

Basis: source
Builds: USA; EUROPE
Proof: `src/bank0/actors/actor_dispatch.s`, `update_moving_press`, `press_impulse_x`, `press_impulse_y`.

### Practice finish chute skips its fractional coast velocity (`$40`)

When a marble crosses the finish line on Courses 2–6, `finish_player` (`src/bank0/physics/contact_dispatch.s`) sets a coast velocity of `1.25` world units/frame (`int = $01, frac = $40`). On Practice (`@set_practice_coast`), the code executes:

```text
lda #$01
sta ram_vy_int,x
bne @trigger_finish_sfx   ; always taken because A = $01 (Z = 0)
lda #$40                  ; unreachable
sta ram_vy_frac,x         ; unreachable
```

Because `lda #$01` always clears the Zero flag, the `bne` branch is unconditional and the `ram_vy_frac` assignment never executes, leaving Practice marbles coasting at `1.0` instead of `1.25` world units/frame.

Basis: source
Builds: USA; EUROPE
Proof: `src/bank0/physics/contact_dispatch.s`, `finish_player`.

### `rotation_lookup` offset `$4C` holds `3` instead of `4`

`rotation_lookup` (`src/bank1/marble/marble_patterns.s`) is a 16×16 lookup table mapping 2D roll coordinates `(u_rot, v_rot)` to marble stripe phase indices. Across every other row and column the table obeys an exact 8×8 periodic lattice, except at byte offset `$4C` (row 4, column 12), which stores `3` instead of `4` in both retail builds — causing a single-frame 1-phase stripe stutter when a marble passes through that exact orientation cell.

Basis: source
Builds: USA; EUROPE
Proof: `src/bank1/marble/marble_patterns.s`, `rotation_lookup`.

### `animate_then_advance_or_clear` retains an unreachable `txa` and vestigial state `$0E` check

In `src/bank0/physics/player_motion.s`, `animate_then_advance_or_clear` executes `lda #$03; bne @store_draw_param; txa`, where `bne` is always taken after `lda #$03`, rendering `txa` dead. The same routine also compares `Y` against `#$0E` (`cpy #$0E`), a remnant of removed actor states `$0D`–`$0F` whose slots in `actor_handlers` are zeroed (`$0000`).

Basis: source
Builds: USA; EUROPE
Proof: `src/bank0/physics/player_motion.s`, `animate_then_advance_or_clear`; `src/bank0/actors/actor_dispatch.s`, `actor_handlers`.

## Revision-specific quirks and fixes

### Europe uploads Practice and Aerial extra CHR blocks twice back-to-back

USA dispatches per-course secondary CHR uploads through a 6-entry jump table (`course_upload_handlers`). To save ROM bytes, Europe replaces that jump table with two 6-byte descriptor arrays, `course_chr_primary` and `course_chr_secondary` (`src/bank0/overlays/overlay_frames.s`), looped over unconditionally in `setup_course` (`src/bank0/race/course_setup.s`). For Practice (`index 0`) and Aerial (`index 3`), both tables list the identical block ID (`PPU_BLOCK_PRACTICE_EXTRA` and `PPU_BLOCK_AERIAL_EXTRA`), so Europe uploads each block twice consecutively to identical PPU addresses during course setup (visually harmless, costing a few extra milliseconds of blanked load time).

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank0/race/course_setup.s`, `setup_course`; `src/bank0/overlays/overlay_frames.s`, `course_chr_primary`, `course_chr_secondary`.

### USA Magic Wand freezes the camera and can fire mid-catapult; Europe patches both plus transfer-tube visibility

Three USA runtime bugs in `src/bank0/race/race_loop.s`, `src/bank0/actors/actor_dispatch.s`, and `src/bank1/marble/marble_patterns.s` were explicitly fixed in the 1990 European build:

1. **Mid-catapult Magic Wand trigger:** USA tests only `ram_actor_state == STATE_PLAYER`, allowing the Magic Wand to freeze a player mid-launch on Aerial's catapult; Europe adds `zp_player_offset,x != 0` to block activation while airborne on a launch path.
2. **Camera freeze during Magic Wand:** while `ram_wand_timer != 0`, USA branches straight to `@project_actors`, halting camera tracking until the 127-frame freeze ends; Europe branches to `@save_screen_y_coords`, keeping camera scroll active.
3. **Transfer-tube hidden frame:** during `STATE_TRANSFER_FINISH` (`$1C`), USA calls `lda #$00; jmp queue_actor_draw` instead of Europe's `queue_actor_draw_hidden`, and Europe additionally clears marble CHR tiles in `build_marble_patterns` during `STATE_TRANSFER_FINISH`.

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank0/race/race_loop.s`, `update_race_bonus_and_audio`; `src/bank0/actors/actor_dispatch.s`, `update_actor_slots`, `finish_timed_player_transfer`; `src/bank1/marble/marble_patterns.s`, `build_marble_patterns`.

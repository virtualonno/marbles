# Terrain heightmaps, isometric physics, and surface dispatch

> **Abstract.** *Marble Madness* simulates rolling marbles in 24-bit fixed-point world space `(X, Y, Z)` over compressed diagonal heightmaps in Bank 1. Every frame, `probe_course_surface` converts `(X, Y)` to integer cells `(x, y)`, indexes the diagonal strip at `max(x, y)`, walks `|x - y|` cells accumulating a 16-bit surface height `H`, and dispatches one of 74 height handlers (`surface_handlers`) followed by one of 81 physical response handlers (`contact_handlers`) in Bank 0.

## 24-bit fixed-point coordinates and controller rotation

Each of the eight actor slots stores position and velocity in Structure-of-Arrays WRAM columns (`include/ram.inc`):

- **Position (`24-bit`):** `(ram_x_hi, ram_x_lo, ram_x_frac)`, `(ram_y_hi, ram_y_lo, ram_y_frac)`, `(ram_z_hi, ram_z_lo, ram_z_frac)` at `$0388`–`$03CF` (integer `16-bit` world units plus `8-bit` fractional sub-unit; `1` terrain cell = `8` world units, so cell index is `world >> 3` and intra-cell coordinate `(u, v)` is `world & 7`).
- **Velocity (`16-bit` magnitude + explicit sign byte):** `(ram_vx_int, ram_vx_frac)` plus sign flag `ram_x_subtract` (`$0410`), and identically for `Y` and `Z`. Storing magnitude and sign separately lets drag and slope clamping avoid 16-bit two's-complement division on the 6502.
- **Screen projection (`src/bank2/projection.s`):** world `(X, Y, Z)` projects onto 256×240 NES screen coordinates with simple integer shifts and adds:

```math
v1
screen_x: sx = (X - Y) - 128
depth: d = floor((X + Y) / 2)
screen_y: sy = d - (camera - 192) + Z
```

Before integrating velocity, `apply_player_pad_axes` (`src/bank0/physics/player_motion.s`) calls Bank 1 `map_control_axes` (`src/bank1/marble/marble_masking.s`), which translates the 4-bit NES D-pad into isometric acceleration bits (`AXIS_POS_Y`, `AXIS_POS_X`, `AXIS_NEG_Y`, `AXIS_NEG_X`) according to the player's chosen control scheme (`90°` cardinal vs. `45°` diagonal).

## Diagonal heightmap traversal (`probe_course_surface`)

Isometric courses run diagonally down the `(X, Y)` grid, so storing rectangular arrays would waste half of ROM on void corners. Instead, Bank 1 (`src/bank1/terrain/{practice,beginner,intermediate,aerial,silly_and_masks,ultimate}_terrain.s`) stores diagonal slices indexed by `row = max(cell_x, cell_y)`.

```mermaid
flowchart TD
    IN["World (X, Y) -> cell_x = X >> 3, cell_y = Y >> 3, intra-cell u = X & 7, v = Y & 7"]
    DIAG["Select diagonal strip row = max(cell_x, cell_y); steps = |cell_x - cell_y|"]
    WALK["Decode TERRAIN_* stream along |x - y| steps, accumulating 16-bit base height H via x_drop / y_drop / extended_drop"]
    EVAL["Dispatch surface_handlers[code] (74 entries, $00..$49) -> exact surface Z at (u, v)"]
    MODE{"zp_probe_mode?"}
    HONLY["PROBE_MODE_HEIGHT_ONLY ($00): return surface Z in zp_arg0 (checkpoint/spawn placement)"]
    FULL["PROBE_MODE_FULL_CONTACT ($FF): Bank 0 dispatch_contact via contact_handlers (81 entries, $00..$50)"]

    IN --> DIAG --> WALK --> EVAL --> MODE
    MODE -->|"Height only"| HONLY
    MODE -->|"Full contact"| FULL
```

Each terrain cell byte carries a 7-bit surface code (`0..73`) plus bit 7 (`$80`):

- **Bit 7 clear (`$00`–`$49`):** standard surface dispatched through `surface_handlers` (Bank 1, 74 entries) and, when grounded, `contact_handlers` (Bank 0, 81 entries).
- **Bit 7 set (`$80`–`$FF`):** special control or contact-suppressed tile (`dispatch_contact` returns immediately on `bmi`). Three specific bit-7 codes trigger transfer tubes directly in `player_motion.s` (`@check_transfer_tube`): `$A8` (tube offset `+0`), `$B6` (`+8`), and `$B7` (`+16`), unpacking an 8-byte `transfer_record` (`src/bank0/actors/projection_helpers.s`) into `STATE_TRANSFER_START` (`$1B`).

> **Invariant.** Out of 74 entries in `surface_handlers`, 70 appear in retail course streams and 4 (`$14` `surface_repeat_flat`, `$16`, `$1E`, `$1F`) are never dispatched (`$14/$94` expands to `$03/$83` before table lookup). Trailing `contact_handlers` slots `$4A`–`$50` (7 entries pointing to `ignore_surface_contact`) are unreachable because `surface_handlers` caps codes at `$49`.

## Gravity, slopes, rebounds, and course gimmicks

Once `probe_course_surface` returns the exact floor height `H(u, v)`, `player_motion.s` compares the marble's `Z` against `H`:

- **Airborne vs. grounded:** when `Z < H`, gravity accelerates `+Z` downward (`$19` / `$0A` per frame depending on state); landing from a height difference exceeding the lethal impact threshold transitions the player into `STATE_SHATTER_FALL` (`$07`) -> `STATE_SHATTER_DEBRIS` (`$08`) -> `STATE_RESPAWN` (`$09`).
- **Slope acceleration & Silly inversion:** `terrain_response.s` applies shallow or steep slope impulses along `±X` and `±Y`. On `COURSE_SILLY`, all four slope acceleration signs invert so visual downhill ramps push the marble upward along the reversed course.
- **Wall rebounds (`src/bank0/physics/rebounds.s`):** vertical walls reflect velocity through the 3×3 `reflection_axes` matrix indexed by `(dx_cell + 3 * dy_cell)` (`REBOUND_SWAP`, `REBOUND_FLIP_X`, `REBOUND_FLIP_Y`, `REBOUND_BOTH`).
- **Beginner 8-octant force pit (`src/bank0/physics/beginner_forces.s`):** computes `(dx, dy)` relative to four quadrant origins `($58,$48)`, `($80,$48)`, `($58,$70)`, `($80,$70)`, classifies the angle into 8 octants (`force_distance_x/y`, `force_axis_x/y`), and applies the 40-entry `force_profile_x` elevation ramp and bell-curve `force_profile_y` impulse.
- **Intermediate wave deck (`src/bank0/physics/waves.s`):** once Pattern Group 2 finishes, a travelling 32-entry cross-section (`wave_heights`, rising `1..22`, four `WAVE_CREST = $FF` cells, falling `23..1`) modulates terrain height dynamically while queueing `wave_patches.s` tiles.
- **Aerial pop-up piston platforms (`src/bank2/aerial_groups.s`):** three 6×6 cell grids driven by `group_program_00..02` raise `ram_aerial_cell_phase[0..35]` across `0..24` pixels (`dynamic_heights`); crossing a cell at phase 1 triggers `check_aerial_catapult` with vertical launch velocity `vz = -3.25`.

## Ultimate Race vanishing-bridge spiral

Course 6's final room (`cell_x, cell_y` in `$4E..$65`) surrounds a 10×4 solid Finish Pad (`$1C` = `finish_flat` at cells `$51..$5A`, `$53..$56`, world `X = $0288..$02D7`, `Y = $0298..$02B7`, `Z = $8038`) with 21 timed vanishing-bridge slots (`$00..$14`).

For each slot `s`, `test_phase_interval` (`src/bank1/terrain/surface_probe.s`) tests whether `zp_surface_phase` (`$9B`, cycling `0..22`) lies inside the wrap-aware open window `[phase_start[s], phase_end[s])` (`src/bank1/terrain/terrain_setup.s`):

- **Carry clear (`zp_surface_phase` inside `[start, end)`):** bridge segment is **open (void)**, clamping height to the void floor (`$8054`) so the marble falls.
- **Carry set (`zp_surface_phase` outside `[start, end)`):** bridge segment is **solid**, supporting normal rolling and advancing checkpoints `0x31..0x3A` around the East (`+X`) -> North (`-Y`) -> West (`-X`) spiral onto the Finish Pad.

```math
v1
open_window: open(s, p) = (start[s] <= p < end[s]) if start[s] < end[s] else (p >= start[s] or p < end[s])
```

## Checkpoints and offscreen recovery

All 301 per-course checkpoint cells (`43` Practice, `40` Beginner, `40` Intermediate, `62` Aerial, `57` Silly, `59` Ultimate) live in split X/Y tables alongside six per-course remap vectors in `src/bank1/terrain/checkpoints.s`. `set_x_cell_center` and `set_y_cell_center` convert each 8-bit cell coordinate `c` to exact cell center `(c << 3) | 4`, then `probe_checkpoint_height` calls `probe_course_surface` in `PROBE_MODE_HEIGHT_ONLY` to drop the respawning marble cleanly onto the surface. If a checkpoint lies offscreen in 2P mode, `select_reentry_checkpoint` (`src/bank0/actors/special_actors.s`) walks up to four remapped indices through `export_remap_checkpoint` to keep the player visible.

Proof: `src/bank0/physics/player_motion.s`, `update_player_marble`, `integrate_xyz`; `src/bank0/physics/contact_dispatch.s`, `dispatch_contact`, `contact_handlers`; `src/bank0/physics/terrain_response.s`, `cycle_ultimate_surface`; `src/bank0/physics/rebounds.s`, `reflection_axes`; `src/bank0/physics/beginner_forces.s`; `src/bank0/physics/waves.s`; `src/bank1/terrain/surface_probe.s`, `probe_course_surface`, `surface_handlers`, `test_phase_interval`; `src/bank1/terrain/terrain_setup.s`, `phase_start`, `phase_end`; `src/bank1/terrain/checkpoints.s`, `place_at_checkpoint`, `remap_checkpoint`, `set_x_cell_center`.

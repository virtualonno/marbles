# Actor state machine and entity taxonomy

> **Abstract.** Every moving object in *Marble Madness* — both player marbles, checkered finish flags, Acid Pools, Slinkies, Black Marbles (Steelies), Silly Mini-Marbles and Marble Birds, Aerial Swinging Hammers, Aerial Vacuum Cleaners, and pop-up piston groups — runs inside a single 8-slot Structure-of-Arrays WRAM table (`$0388`–`$0427`) dispatched every race frame through the 45-slot `actor_handlers` jump table (`$01`–`$2D`) in `src/bank0/actors/actor_dispatch.s`.

## Eight-slot Structure-of-Arrays WRAM layout

Slots `0` and `1` are permanently reserved for Player 1 and Player 2; slots `2..7` are allocated dynamically by camera-driven spawn events in `src/bank2/scroll_events.s`. Every routine indexes the current actor through register `X` (`0..7`), keeping inner-loop addressing to single-cycle `lda abs,x` loads.

```memory-map
v1
title="8-slot Structure-of-Arrays actor tables in WRAM (include/ram.inc)"
region 0x0388..0x039F label="X position: ram_x_frac ($0388), ram_x_lo ($0390), ram_x_hi ($0398)" fill=light
region 0x03A0..0x03B7 label="Y position: ram_y_frac ($03A0), ram_y_lo ($03A8), ram_y_hi ($03B0)" fill=light
region 0x03B8..0x03CF label="Z position: ram_z_frac ($03B8), ram_z_lo ($03C0), ram_z_hi ($03C8)" fill=light
region 0x03D0..0x03FF label="Velocities: vx/vy/vz frac & int ($03D0-$03FF)" fill=light
region 0x0408..0x040F label="ram_actor_state[0..7] ($00 inactive, $01..$2D handler index)" fill=hatch
region 0x0410..0x0427 label="Velocity sign flags: ram_x/y/z_subtract ($0410-$0427)" fill=light
```

`update_actor_slots` (`src/bank0/actors/actor_dispatch.s`) iterates slots `7` down to `0`, skipping any slot with `ram_actor_state[x] == STATE_INACTIVE` (`$00`) and indexing `actor_handlers[(state - 1) * 2]`. After slot updates complete, Bank 2 `project_visible_actors` (`src/bank2/projection.s`) projects every active slot onto screen page `$80`, bubble-sorts visible slots back-to-front by isometric depth `floor((X + Y) / 2)`, and emits metasprite tiles from `src/bank2/drawings.s` into `ram_oam` (`$0200`–`$02FF`).

## Player marble lifecycle

```mermaid
stateDiagram-v2
    [*] --> STATE_PLAYER: Course start ($01)
    STATE_PLAYER --> STATE_SHATTER_FALL: Lethal fall impact ($07)
    STATE_SHATTER_FALL --> STATE_SHATTER_DEBRIS: 10 phases ($08 + broom aux)
    STATE_SHATTER_DEBRIS --> STATE_RESPAWN: Cleanup done ($09)
    STATE_PLAYER --> STATE_CAPTURED: Acid Pool contact ($0C, 40 ticks)
    STATE_CAPTURED --> STATE_RESPAWN: Dissolved ($09)
    STATE_PLAYER --> STATE_REENTRY_HIT: Silly Marble Bird hit ($26)
    STATE_REENTRY_HIT --> STATE_RESPAWN: Orbit ring expands ($09)
    STATE_PLAYER --> STATE_CRUSHED: Vacuum Cleaner center ($2A)
    STATE_CRUSHED --> STATE_RESPAWN: Crush animation done ($09)
    STATE_PLAYER --> STATE_TRANSFER_START: Terrain $A8/$B6/$B7 ($1B)
    STATE_TRANSFER_START --> STATE_TRANSFER_FINISH: Pipe travel ($1C)
    STATE_TRANSFER_FINISH --> STATE_PLAYER: Exit checkpoint + score bonus
    STATE_RESPAWN --> STATE_REENTRY_SELECT: Offscreen / overlap ($1E)
    STATE_RESPAWN --> STATE_REENTRY_WAIT: Place at checkpoint ($0B)
    STATE_REENTRY_SELECT --> STATE_REENTRY_WAIT: Remap up to 4 slots ($0B)
    STATE_REENTRY_WAIT --> STATE_PLAYER: Orbit ring contracts ($01)
```

> **Invariant.** `respawn_player` (`STATE_RESPAWN = $09`) increments `ram_respawn_count[x]` (`$07F2`), saturating at `RESULTS_BONUS_BASE` (`20`) so high death counts never underflow the post-course completion bonus `20 - deaths + time_left`.

## Complete 45-slot `actor_handlers` taxonomy (`$01`–`$2D`)

Every populated handler in `actor_handlers` is verified below from Bank 0 behavior code, Bank 2 spawn tables (`src/bank2/scroll_events.s`), and rendered 2bpp sprite tiles (`src/bank2/drawings.s`). Eight slots (`$02`, `$04`–`$06`, `$0D`–`$0F`, `$15`, `$19`) hold `$0000` (unpopulated; a vestigial `cpy #$0E` check remains in `animate_then_advance_or_clear`).

| State(s) | Constants | Entity / subsystem | Courses | Verified behavior and visual cues |
| --- | --- | --- | --- | --- |
| `$01` | `STATE_PLAYER` | P1 / P2 Player Marble | All 6 | Normal isometric physics, transfer-tube check (`$A8/$B6/$B7`), dizzy stars when `zp_player_flags != 0` |
| `$03` | `STATE_FINISH_SPRITE` | Checkered Finish Flag | All 6 (×2) | Cycles 4 waving frames (`drawing_04..07`); pins `Z = $7FFC` on Silly |
| `$07`–`$09`, `$0B`, `$1E` | `STATE_SHATTER_FALL` .. `STATE_REENTRY_SELECT` | Player shatter, sweeping broom, respawn, orbit ring | Dynamic | 10-phase break -> shards + broom (`timed_draw_ids[0..$1B]`) -> checkpoint placement -> contracting 8-point orbit ring (`emit_orbit_sprites`) |
| `$0A`, `$0C`, `$1D` | `STATE_CAPTOR`, `STATE_CAPTURED`, `STATE_CAPTOR_HOLDING` | Acid Pool | Interm (×6), Ultimate (×2) | Walks `path_programs`; pulls player in for 40 ticks while Bank 1 uploads dissolution frames (`marble_frame_38..42`); flagged instances deactivate in 2P |
| `$10`–`$13`, `$1A` | `STATE_PATH_MOVER` .. `STATE_WAIT_PATH_STOP` | Slinky | Beginner (×3), Interm (×2) | Walks `path_programs`, brakes (`$1A`), leaps (`vz = -4.0`, `$11`), stuns `$78` dizzy ticks or kills on landing smash (`$12`), hops back (`$13`); streams 80 B RLE frames into `path_frame_bases` |
| `$14` | `STATE_DEFERRED_ANIM` | Practice Finish-Chute Sign | Practice (×1) | Deferred last-draw marquee at `($3D,$4B,$18)` cycling `drawing_57..60` (tiles packed into unused `CHR_DESC_INTRO_FONT` slots) |
| `$16`, `$17` | `STATE_PRACTICE_FIXED_A/B` | Practice Start Chute Rails | Practice (×2) | Static 33×40 diagonal left (`$0A,$13,$09`) and right (`$13,$0B,$09`) raised guide guards |
| `$18`, `$2B`, `$2C` | `STATE_MARBLE_MOVER`, `STATE_FALLOUT_A/B` | Black Marble (Steelie) | Beginner (×1), Ultimate (×1) | Chases players within Manhattan `$30` and `dz in [-8, 0]`, else patrols target; double bounce (`CONTACT_MODE_BOUNCE_DOUBLE`); falling off awards +1,000 pts and runs 10-phase shatter + broom |
| `$1B`, `$1C` | `STATE_TRANSFER_START`, `STATE_TRANSFER_FINISH` | Transfer Tube travel | Beg, Interm, Silly, Ult | Unpacks 8-byte `transfer_records`, counts down `zp_transfer_delay`, updates `zp_checkpoint`, awards `+4,000` (Practice) or `+2,000` (others) |
| `$1F`–`$21` | `STATE_SILLY_FIXED/AXIS/DIR` | Silly Mini-Marbles | Silly (×6) | Stationary, axis-hopping, and 8-direction roaming mini-marbles; contact awards `+3s` (`EVENT_BONUS_3_SEC`) and sparkle animation |
| `$22`–`$26` | `STATE_ADVANCE_ANIM` .. `STATE_REENTRY_HIT` | Silly Marble Bird | Silly (×7) | Spawns in poof (`$22`), swoops left toward `reentry_x` (`$23`), flashes (`$24`), poofs out (`$25`); player contact triggers expanding orbit ring (`$26`) -> respawn |
| `$27`, `$2D` | `STATE_GROUP_DRAW`, `STATE_GROUP_ASSIGN` | Aerial Piston Platform Group | Aerial (×3) | Claims group `0..2` (`$2D`), renders dynamic 6×6 `ram_aerial_tiles` grid (`$27`) driven by `src/bank2/aerial_groups.s` |
| `$28` | `STATE_CONTACT_HAZARD` | Aerial Swinging Hammer | Aerial (×4) | 56-frame cycle (`hazard_phase_tests`, tiles loaded by Pattern Group 7); stuns player `HAZARD_DIZZY_DURATION = 30` ticks |
| `$29`, `$2A` | `STATE_MOVING_PRESS`, `STATE_CRUSHED` | Aerial Vacuum Cleaner | Aerial (×2) | Extends nozzle (`drawing_96..102`), pulls players within `< $10` (`@pull_nearby_player`), crushes centered marble into dynamic 6-tile splat (`ram_crush_p1/p2`) |

> **Remark.** In `src/bank0/actors/actor_dispatch.s`, `@pull_nearby_player` loads `press_impulse_x,y` into `$14` and `press_impulse_y,y` into `$15`, then accidentally reads `$14` for *both* the Y-axis pull and the X-axis pull — leaving the entire 6-byte `press_impulse_y` table dead at runtime (documented further in [Shipped bugs and quirks](../findings/shipped-bugs-and-quirks.md)).

## Dynamic metasprite escapes and depth sorting

Static and animated actor metasprites live in `src/bank2/drawings.s` (`drawing_00`–`drawing_108`). Most frames emit sequences of `(tile, dy, dx, attr)` tuples terminated by `METASPRITE_END` (`$00`). Slinky frames (`$17`–`$2B`, `$37`, `$38`) additionally embed escape byte `$80` to substitute dynamic palette/flip/tile overrides from `drawing_escape_tile`, `drawing_escape_attr`, and `drawing_escape_x` so one animation frame drives multiple Slinky color/orientation variants.

Proof: `src/bank0/actors/actor_dispatch.s`, `update_actor_slots`, `actor_handlers`, `update_moving_press`, `animate_crushed_player`, `start_timed_player_transfer`, `finish_timed_player_transfer`; `src/bank0/actors/path_actors.s`, `update_moving_captor`, `update_path_follower`; `src/bank0/actors/special_actors.s`, `update_finish_sprite`, `update_moving_reentry`, `animate_contact_hazard`, `select_reentry_checkpoint`; `src/bank0/physics/player_motion.s`, `update_player_marble`, `update_marble_mover`, `respawn_player`; `src/bank2/scroll_events.s`; `src/bank2/projection.s`, `project_visible_actors`; `src/bank2/drawings.s`.

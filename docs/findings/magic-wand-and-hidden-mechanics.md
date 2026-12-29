---
schema: monograph.findings.v1
slug: magic-wand-and-hidden-mechanics
title: Magic Wand probability gate and hidden mechanics
kind: mechanics
status: evidenced
basis: [source, build-diff]
builds: [USA, EUROPE]
order: 40
---

# Magic Wand probability gate and hidden mechanics

> **Abstract.** The Magic Wand — *Marble Madness*'s rare `+10`-second mid-race freeze event — is governed by a strict `1 / 8,192` per-frame coincidence between the 24-bit rotate-chain PRNG (`next_random`) and the low five bits of `zp_frame_counter`, gated to Courses 2–5 (`Beginner` through `Silly`) with explicit per-course (`1`) and per-race (`3`) budgets. This dossier also documents Transfer Tube bonus tiers, Silly Race's accelerating music loop, and the exact bounds (`9` to `32`) of the Victory screen's bouncing marbles.

## Functional verdict

| Question | Verdict | Scope |
| --- | --- | --- |
| Which courses can spawn the Magic Wand? | Courses 2–5 (`Beginner`, `Intermediate`, `Aerial`, `Silly`) only; Practice and Ultimate are explicitly excluded. | `usa`, `europe` |
| What is the exact per-frame probability of Magic Wand activation? | `1 / (256 * 32) = 1 / 8,192` per eligible frame (~2.27 min mean at 60 Hz NTSC; ~2.73 min at 50 Hz PAL), capped at 1 per course and 3 per full game. | `usa`, `europe` |
| How long does the Magic Wand freeze the race, and what does it award? | `127` active frames (`ram_wand_timer = 1..127`), wrapping to `0` on frame 128 to call `add_ten_seconds` (`+10s`, capped at `99s`) for active players. | `usa`, `europe` |
| How many bouncing marbles appear on the Course 6 Victory screen? | `((next_random() & $1F) | $08) + 1` -> strictly between `9` and `32` marbles (inclusive). | `usa`, `europe` |

## Magic Wand PRNG gate and freeze rules

### Activation requires an exact `1 / 8,192` coincidence of `next_random()` and `zp_frame_counter`

Once per active race frame while `ram_wand_timer == 0`, `update_race_bonus_and_audio` (`src/bank0/race/race_loop.s`) evaluates five conjunctive gates before activating the Magic Wand:

1. **Course gate:** `zp_course` (`$34`) must not equal `COURSE_PRACTICE` (`0`) or `COURSE_ULTIMATE` (`5`), restricting the event strictly to Beginner, Intermediate, Aerial, and Silly (`1..4`).
2. **Budget gate:** both `ram_wand_course_budget` (`$05CD` USA / `$05CE` Europe, reset to `1` in `setup_course`) and `ram_wand_race_budget` (`$05CC` USA / `$05CD` Europe, reset to `3` in `start_race`) must be non-zero.
3. **PRNG byte match (`1 / 256`):** `next_random` (`src/bank0/boot/system_io.s`) advances the 24-bit rotate-chain state `zp_rng_state[0..2]` (`$04`–`$06`), mixes in live controller bytes (`zp_p1_held`, `zp_p1_pressed`), `zp_rng_mix_a..c` (`$07`–`$09`), `zp_frame_counter`, and `+$0D`, and must equal `RACE_BONUS_RNG_TARGET`: **`$52` (USA)** or **`$4D` (Europe)**.
4. **Frame-phase match (`1 / 32`):** `(zp_frame_counter & $1F) | $40` must equal `RACE_BONUS_FRAME_TARGET`: **`$4D` (USA -> `frame & $1F == $0D`)** or **`$5A` (Europe -> `frame & $1F == $1A`)**.
5. **Active player state gate:** every active `zp_in_game` player must be in `STATE_PLAYER` (`$01`); Europe additionally requires `zp_player_offset,x != 0` so the wand cannot trigger mid-catapult on Aerial.

```math
v1
prob: P_frame = (1 / 256) * (1 / 32) = 1 / 8192
mean_ntsc: E_sec_us = 8192 / 60.0988 = 136.31
mean_pal: E_sec_eu = 8192 / 50.0070 = 163.82
```

When all five gates pass, the engine sets `ram_wand_timer = 1` (`$05CB` USA / `$05CC` Europe) and decrements both budgets. Each subsequent frame updates `ram_wand_timer = (ram_wand_timer + 1) & $7F`: during frames `1..127`, `tick_race_timer` pauses the clock, `update_player_marble` skips physics, collisions are suspended, and `projection.s` renders `timed_draw_ids[$1C + (ram_wand_timer >> 2)]` (poof `$0A/$0B` -> Magic Wand `$31/$32`). On frame `128`, wrapping to `0` invokes `add_ten_seconds` (`+10s`, clamped at `99s`).

Basis: source, build-diff
Builds: USA; EUROPE
Proof: `src/bank0/race/race_loop.s`, `update_race_bonus_and_audio`, `add_ten_seconds`; `src/bank0/boot/system_io.s`, `next_random`; `include/timing.inc`, `RACE_BONUS_RNG_TARGET`, `RACE_BONUS_FRAME_TARGET`; `src/bank2/projection.s`, `draw_timed_actor_overlay`.

## Transfer Tubes, Silly tempo ramp, and Victory particle bounds

### Transfer Tubes grant `+4,000` on Practice vs. `+2,000` on later courses

Stepping onto a bit-7 terrain trigger (`$A8`, `$B6`, or `$B7` in `src/bank0/physics/player_motion.s`) enters `STATE_TRANSFER_START` (`$1B`) -> `STATE_TRANSFER_FINISH` (`$1C`), unpacking an 8-byte `transfer_record` (`src/bank0/actors/projection_helpers.s`), playing `SFX_TRANSFER`, and restoring the marble at the exit `zp_checkpoint`. Upon exit (`finish_timed_player_transfer` in `src/bank0/actors/actor_dispatch.s`), the code explicitly branches on `COURSE_PRACTICE`: Practice awards `EVENT_SCORE_4000` (`+4,000` points), whereas Beginner, Intermediate, Silly, and Ultimate award `EVENT_SCORE_2000` (`+2,000` points).

Basis: source
Builds: USA; EUROPE
Proof: `src/bank0/physics/player_motion.s`, `update_player_marble`; `src/bank0/actors/actor_dispatch.s`, `start_timed_player_transfer`, `finish_timed_player_transfer`; `src/bank0/actors/projection_helpers.s`, `transfer_records`.

### Silly Race music accelerates by `+10` per loop until wrapping back to `$66`

Whenever `zp_track_index == SILLY_ROW_END` (`$28`), `src/bank3/audio_engine.s` paces playback by adding `zp_tempo_increment` (`$BA`) into `zp_tempo_fraction` (`$B9`). At the end of each loop of the Silly theme (`src/bank3/music_sequences.s`), opcode `SEQ_ACCELERATE` (`$12`) adds `TEMPO_STEP` (`+10`) to `zp_tempo_increment`, progressively speeding up the track until 8-bit carry wraps `zp_tempo_increment` back to `TEMPO_WRAP` (`$66`).

Basis: source
Builds: USA; EUROPE
Proof: `src/bank3/audio_engine.s`, `audio_step_slots`; `src/bank3/music_sequences.s`.

### Course 6 Victory spawns `9` to `32` bouncing marbles and caps death penalty at `20`

`initialize_results_sprites` (`src/bank0/menus/results.s`) seeds `((next_random() & $1F) | $08) + 1` active bouncing 16×16 marbles across the 32-slot `RESULT_PARTICLE_COUNT` array — guaranteeing at least `9` and at most `32` simultaneous particles. Simultaneously, `respawn_player` (`src/bank0/physics/player_motion.s`) caps `ram_respawn_count[x]` at `RESULTS_BONUS_BASE = 20`, ensuring the completion bonus `(20 - deaths + time_left) * 1,000` never drops below `time_left * 1,000`.

Basis: source
Builds: USA; EUROPE
Proof: `src/bank0/menus/results.s`, `setup_player_results`, `initialize_results_sprites`; `src/bank0/physics/player_motion.s`, `respawn_player`.

# Course completion, Victory particles, and High Rollers ranking

> **Abstract.** Crossing the Ultimate Race Finish Pad (`$1C` at cells `$51..$5A`, `$53..$56`) advances `zp_course` from `5` (`COURSE_ULTIMATE`) to `6` (`COURSE_COUNT`), launches `SONG_RESULTS`, and hands control to `setup_player_results` (`src/bank0/menus/results.s`). The Victory sequence computes a bounded death-penalty completion bonus (`20 - min(deaths, 20) + time_left` in thousands), tallies it at `+200` points/frame beneath `9` to `32` PRNG-seeded bouncing 16×16 marble sprites, and bubble-sorts the final score into the 10-entry `ram_high_scores` table.

## Finish-pad contact to Results transition

Touchdown on any course's finish pad (`finish_flat` = `$1C` in `src/bank0/physics/contact_dispatch.s`) initiates a three-stage teardown before loading the next course or entering Results:

1. **Coast and course bonus (`finish_player`):** clears `zp_racing[x]` (`$8B`/`$8C`) from `1` to `0`, assigns coast velocity (`1.25` px/frame on Courses 2–6; `1.0` px/frame on Practice due to an unreachable `ram_vy_frac = $40` store after `bne`), triggers `SFX_FINISH_P1`/`P2`, and awards `(zp_course + 1) * 1,000` points (`+6,000` on Ultimate).
2. **Remaining-time conversion (`update_race_bonus_and_audio`, `src/bank0/race/race_loop.s`):** once `zp_racing | zp_racing+1 == 0`, waits `6 * 16 = 96` frames (`zp_finish_award_delay`), adds `zp_p1_time * 100` to `zp_p1_score`, opens `OVERLAY_BONUS_LEFT`/`RIGHT`/`BOTH`, and starts `SONG_BONUS_END`.
3. **Course increment (`advance_course_countdown`, `src/bank0/overlays/overlay_frames.s`):** counts `zp_overlay_phase` down every 4th frame, then executes `inc zp_course`. When `zp_course` reaches `COURSE_COUNT` (`6`), it loads `SONG_RESULTS` via `call_audio_init`, sets `zp_actor_index = 0`, and jumps directly to `setup_player_results` (`src/bank0/menus/results.s`).

```timing
v1
unit="frames (NTSC)"
lane RaceLoop
lane Overlay
lane Results_NMI
span RaceLoop range=0..96 label="Coast + zp_finish_award_delay (96f)"
span Overlay range=96..340 label="OVERLAY_BONUS + SONG_BONUS_END"
span Results_NMI range=340..620 label="NMI_MODE_TALLY (+200 pts/f + 9..32 bouncing marbles)"
span Results_NMI range=620..760 label="insert_player_high_score -> High Rollers"
edge from="Coast + zp_finish_award_delay (96f)" to="OVERLAY_BONUS + SONG_BONUS_END" label="time * 100 pts"
edge from="OVERLAY_BONUS + SONG_BONUS_END" to="NMI_MODE_TALLY (+200 pts/f + 9..32 bouncing marbles)" label="inc zp_course (5 -> 6)"
```

## Completion bonus formula and base-100 tally

Inside `setup_player_results`, the engine computes each finishing player's completion bonus in thousands of points from their remaining seconds (`zp_p1_time` / `zp_p2_time`) and capped death counter (`ram_respawn_count[x]` at `$07F2`, saturated at `RESULTS_BONUS_BASE = 20` inside `respawn_player`):

```math
v1
bonus_thousands: B_k = 20 - min(deaths, 20) + time_left
bonus_points: B_pts = 1000 * B_k
```

Bank 3 `export_convert_u8_digits` converts `B_k` into decimal digits (`zp_kernel_count = 10 * H + T`, `zp_name_key = 10 * U`). Under `NMI_MODE_TALLY` (`$06`), `nmi_results_tally` steps every frame:

- Adds `+200` points (`add_player_score` limb 1 `+= 2` in 3-byte base-100 MSB-first `zp_p1_score` at `$4A`–`$4C`) while decrementing `zp_name_key` twice per frame until the bonus reaches `0`.
- Refreshes the nametable score row (`$22B7`) and bonus row (`$2257`), and cycles palette `$3F0D` through the 8-entry blue shimmer (`cycling_colors`) or red/magenta shimmer (`ranking_colors`).

## PRNG-seeded bouncing marble particle system

To celebrate clearing Course 6, `initialize_results_sprites` (`src/bank0/menus/results.s`) loads `PPU_BLOCK_RESULTS_SPRITES` (tiles `$F1`, `$F5`, `$F9`), clears all 32 slots (`RESULT_PARTICLE_COUNT = 32`), and draws one byte from `next_random` (`src/bank0/boot/system_io.s`) to choose the active particle count:

```math
v1
particles: N_marbles = ((next_random() & 0x1f) | 0x08) + 1
```

Because `| $08` forces bit 3 high while `& $1F` spans `0..31`, every Victory screen spawns between **`9` and `32` active 16×16 bouncing marbles** (inclusive). Each frame updates every active marble's `(X, Y)` position and reflects velocity whenever coordinates reach the screen boundaries `0` or `$F0`.

## High Rollers `ScoreRow` layout and bubble-sort insertion

After the tally window expires (`BONUS_BANNER_DURATION * 16` frames), `insert_player_high_score` packs the player's 6-character name and 3-byte base-100 score into `ram_score_candidate` (`$0666`, 9 bytes) and bubble-sorts it upward through the 10-entry `ram_high_scores` table (`$060C`–`$0665`, 90 bytes total, defined by `ScoreRow` in `include/constants.inc`):

```bytefield
v1
bytes 9 endian=big title="ScoreRow entry (include/constants.inc, 10 rows in ram_high_scores $060C-$0665)"
field name="name[0..5]" offset=0 size=6 value="6 ASCII chars (space-padded)"
field name="score_hi" offset=6 size=1 value="10,000s (0..99)"
field name="score_mid" offset=7 size=1 value="100s (0..99)"
field name="score_lo" offset=8 size=1 value="1s (0..99)"
```

> **Invariant.** Because `zp_p1_score` stores base-100 limbs (`0..99` per byte, MSB-first), maximum representable score is `999,999` and comparing two `ScoreRow` records reduces to a 3-byte unsigned lexicographical compare without binary-to-BCD division.

When both players have completed their results screens (or on Game Over / Time Over), `enter_high_scores_screen` switches to `NMI_MODE_RANKING` (`$0A`), rendering all 10 `ScoreRow` entries and highlighting any newly inserted player row via `score_highlight_offsets` (`$9F` P1 plane-both / `$67` P2 plane-1 in `src/bank0/boot/reset_scores.s`).

Proof: `src/bank0/menus/results.s`, `setup_player_results`, `initialize_results_sprites`, `nmi_results_tally`, `insert_player_high_score`, `cycling_colors`, `ranking_colors`; `src/bank0/physics/contact_dispatch.s`, `finish_flat`, `finish_player`; `src/bank0/race/race_loop.s`, `update_race_bonus_and_audio`; `src/bank0/overlays/overlay_frames.s`, `advance_course_countdown`; `src/bank0/boot/reset_scores.s`, `score_highlight_offsets`; `src/bank3/hud_digits.s`, `convert_u8_digits`.

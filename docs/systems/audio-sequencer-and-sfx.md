# Audio sequencer, 19-opcode bytecode, and PAL tempo scaling

> **Abstract.** Bank 3 houses a self-contained 4-channel Ricoh 2A03/2A07 sound engine (`src/bank3/audio_engine.s`, `audio_tables.s`, `music_sequences.s`) supporting 10 songs and 10 sound effects over four music voices and four overriding SFX slots. A 19-opcode bytecode interpreter drives musical phrasing, vibrato, pitch bends, envelope fades, and Silly Race's accelerating tempo, while Europe preserves near-exact NTSC song speed at 50 Hz through a 15-byte `PAL_AUDIO_PHASE_STEP` (`#$33`) fractional accumulator without altering a single word of `note_periods`.

## Voice architecture and SFX mailbox arbitration

`audio_tick` runs once per VBlank (either from the end of Bank 0's race frame or via `short_nmi` during loading screens). It manages eight logical voice slots (`0..3` for background music on Pulse 1, Pulse 2, Triangle, Noise; `4..7` for overriding sound effects on the same four hardware channels):

1. **Round-robin SFX mailbox (`audio_poll_request`):** Bank 0 game code requests effects by writing a non-zero `SFX_*` ID into one of four zero-page mailbox bytes `zp_sound_requests[0..3]` (`$D3`–`$D6` USA / `$D1`–`$D4` Europe). On each call, `audio_poll_request` inspects `(zp_frame_counter & 3)` — polling **one mailbox slot per frame**, clearing it, and routing it to its hardware channel (`audio_queue_sfx_ch0..ch3`).
2. **Music vs. SFX priority (`audio_step_slots`):** active SFX slots (`4..7`) suppress register writes from their matching music channel (`0..3`) while keeping the music sequencer's song cursor advancing silently underneath so melodies resume in phase once the effect completes.
3. **Pause muting divergence:** USA gates channel writes through `ram_race_music_gate` (`$05CA`) and writes `SFX_MUTE` (`$0C`) into all four mailbox slots on pause; Europe deletes `ram_race_music_gate` and writes `$00` directly to `APU_STATUS` (`$4015`) on pause, restoring `$0F` (`APU_ENABLE_ALL_MELODY`) on resume.

## 19-opcode music bytecode and note encoding

Music streams in `src/bank3/music_sequences.s` distinguish **note/rest events** (bit 7 set) from **control opcodes** (`$00`–`$12`, bit 7 clear):

```bitfield
v1
word bits=8 endian=little title="Bank 3 music stream command byte"
field name="Opcode ($00..$12) or Note index ($00=rest, $01..$3C=C2..B6, $41..$50=noise 0..15)" bits=0..6 role=count
field name="Event flag (0=control opcode, 1=note/rest)" bits=7..7 role=flag fill=light
```

| Byte range / opcode | Constant | Parameters | Semantics |
| --- | --- | --- | --- |
| `$80` | `rest` | duration (unless fixed) | Silence channel for duration ticks |
| `$81`–`$BC` | `note C_2..B_6` | duration (unless fixed) | 60-note 12-TET NTSC period lookup in `note_periods` (`$BD..$C0` are 4 unused zero words) |
| `$C1`–`$D0` | `noise 0..15` | duration (unless fixed) | Direct 4-bit APU noise period reload (`$400E`) |
| `$00`, `$01` | `SEQ_END`, `SEQ_JUMP` | none / 2 B addr | Halt voice or unconditional stream jump (loops) |
| `$04` | `SEQ_PATCH` | 3 B APU regs | Reload duty/envelope, sweep, and timer control registers |
| `$05`, `$06` | `SEQ_REPEAT`, `SEQ_RETURN` | 1 B count + 2 B addr / none | 1-level subroutine call with repeat counter (`VoiceReturn`) |
| `$07`, `$08` | `SEQ_SHORT_MODE`, `SEQ_LONG_MODE` | 1 B fixed dur / none | Switch between implicit fixed note length and explicit per-note duration bytes |
| `$0A`–`$0F` | `SEQ_VIBRATO`, bends, `SEQ_VOLUME`, `SEQ_FADE` | 1–3 B | Periodic pitch vibrato, upward/downward pitch slides, volume reload, and envelope decay |
| `$12` | `SEQ_ACCELERATE` | none | Increments `zp_tempo_increment` (`$BA`) by `TEMPO_STEP` (`+10`), wrapping to `TEMPO_WRAP` (`$66`) on carry (Silly Race tempo ramp) |
| `$02`, `$03`, `$09`, `$10`, `$11` | `SEQ_FX_EVEN`, `SEQ_YIELD`, `SEQ_APU_PRESET`, `SEQ_TREMOLO`, `SEQ_MOD_OFF` | 0–2 B | **Unused in all 10 retail songs** (valid handlers in `sequence_handlers`, leaving `apu_presets` unreached) |

### Sound effect frame format (`src/bank3/audio_tables.s`)

All 10 sound effects (`sfx_impact_light` through `sfx_transfer`, plus `sfx_mute`) begin with a 3-byte `sfx_header` configuring channel flags, sweep, and initial volume, followed by variable-length `(volume4, period11)` `sfx_frame` records terminated by `SFX_END_MARK` (`$00`).

## Silly Race accelerating tempo and PAL `#$33` phase accumulator

Two independent fractional accumulators pace playback in `src/bank3/audio_engine.s`:

1. **Silly Race tempo ramp (USA & Europe):** when `zp_track_index == SILLY_ROW_END` (`$28`), `audio_engine.s` adds `zp_tempo_increment` (`$BA`) into `zp_tempo_fraction` (`$B9`) instead of using a static integer divider from `song_dividers`. Each loop of the Silly theme executes `SEQ_ACCELERATE` (`$12`), adding `+10` to `zp_tempo_increment` so the song gradually accelerates until carry wraps `zp_tempo_increment` back to `$66`.
2. **Europe PAL 50 Hz -> 59.96 Hz tempo compensation:** rather than editing any song sequence or `song_dividers`, Europe inserts 15 bytes at the head of `audio_tick` (`$A5A9`–`$A5B7`): after calling `audio_poll_request` once and `audio_step_slots` once, it adds `PAL_AUDIO_PHASE_STEP` (`#$33` = `51`) to `ram_pal_audio_phase` (`$0560`) and branches on Carry (`bcs audio_step_slots`) for a second sequencer tick.

```math
v1
pal_rate: f_eff = 50.007 * (256 + 51) / 256 = 59.969
pitch_ratio: r_pitch = 1662607 / 1789773 = 0.92895
```

Because `gcd(51, 256) = 1`, `ram_pal_audio_phase` cycles cleanly across all 256 residues (50 double-step intervals of 5 frames plus 1 interval of 6 frames, `50 * 5 + 6 = 256`), matching NTSC's 60.0988 Hz tempo within `0.23%`. Because `note_periods` is byte-identical between USA and Europe while the PAL 2A07 CPU clock is `7.1%` slower (`1.662607` vs. `1.789773` MHz), European music plays at authentic NTSC tempo but `~1.28` semitones flatter in pitch.

> **Remark.** `song_channels` (`src/bank3/audio_tables.s`) contains 11 four-word rows: 10 populated songs plus an all-zero null row at `SONG_8` (index 8, paired with `song_dividers[8] = 2`).

Proof: `src/bank3/audio_engine.s`, `audio_init`, `audio_tick`, `audio_poll_request`, `audio_step_slots`, `sequence_handlers`, `song_dividers`, `apu_presets`; `src/bank3/audio_tables.s`, `note_periods`, `song_channels`, `sfx_mute`; `src/bank3/music_sequences.s`; `include/music_macros.inc`.

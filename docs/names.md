# Naming conventions and symbol provenance

No original symbol table, map file, or source listing survives for *Marble Madness* on NES. Every routine, label, zero-page, WRAM, and constant name in this repository is a descriptive name chosen from static disassembly and runtime execution evidence.

## Naming rules

- **Hardware registers and flags (`include/nes.inc`):** Standard Ricoh 2A03/2C02 NESdev register names and bitmasks in `UPPER_SNAKE_CASE` (`PPUCTRL`, `PPUMASK`, `PPUSTATUS`, `OAMDMA`, `APU_STATUS`, `JOY1`, `JOY2`, `PPUCTRL_*`, `PPUMASK_*`, `OAM_*`, `APU_*`, `BTN_*`, `AXROM_*`).
- **Constants (`include/constants.inc`, `include/course_macros.inc`, `include/terrain_macros.inc`):** `UPPER_SNAKE_CASE` with subsystem prefixes (`BANK_*`, `COURSE_*`, `NMI_MODE_*`, `OVERLAY_*`, `STATE_*`, `SCREEN_*`, `PPU_BLOCK_*`, `CHR_DESC_*`, `EVENT_*`, `AXIS_*`, `PATH_*`, `CONTACT_MODE_*`, `PROBE_MODE_*`, `PAL_OFFSET_*`, `AERIAL_OP_*`, `SFX_*`, `SONG_*`, `SEQ_*`, `ROW_OP_*`, `TERRAIN_*`), plus non-emitting `.struct` field layouts (`OamEntry`, `ScoreRow`, `ChrDescriptor`, `CourseHeader`, `VoiceSlot`, `VoiceRegs`, `VoiceReturn`, `VoiceCommand`, `VoiceVibrato`, `VoiceMod`, `VoiceBend`, `VoiceEnvelope`) guarded by `.assert` invariants.
- **Zero page and WRAM (`include/zp.inc`, `include/ram.inc`):** `lower_snake_case` prefixed with `zp_` or `ram_`. Where a scratch address or page-one buffer serves different roles across banks or screens, storage keeps one primary allocation and contextual view aliases name the live role at each consumer ([memory-map.md](memory-map.md)).
- **Routines (`src/`):** Verb-first or role-descriptive `lower_snake_case` names (`reset_main`, `nmi_main`, `upload_overlay_attributes`, `probe_course_surface`, `audio_tick`). Corresponding routines in `USA` and `EUROPE` share identical names across the unified source tree (515 USA / 516 Europe disjoint catalogued bodies — 510 paired, 521 distinct names, 1,031 across both builds — plus 2 overlapping `BIT`-operand entry aliases per build in `src/bank2/chr_upload.s` for 517 USA / 518 Europe declared routine entrypoints).
- **Local labels:** Scoped `@`-prefixed names describing the branch condition, iteration unit, join invariant, or observable outcome (`@first_vblank`, `@silence_apu`, `@seed_rankings`, `@emit_score_oam`, `@copy_course_header`). Generic control-flow placeholders (`@loop`, `@done`, `@skip`, `@next`, `@return`, `@check`, etc., bare or numbered) and raw hex address labels are disallowed (`0.00%` generic local labels).
- **Cross-bank exports:** Prefixed with `export_` in `src/bank1/exports.s`, `src/bank2/exports.s`, and `src/bank3/exports.s` so callers reference `<export_*` symbolically through `bank_call`.

## Evidence standard

Names reflect observed control flow, hardware writes, memory accesses, and format decoding documented in [program-map.md](program-map.md), [cartography.md](cartography.md), [memory-map.md](memory-map.md), and [subsystems-audio-gfx-levels.md](subsystems-audio-gfx-levels.md). Unproven regions remain explicitly noted as open rather than given speculative names.

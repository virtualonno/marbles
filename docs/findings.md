# Preservation findings

> **Abstract.** Five code-read and emulator-backed forensic dossiers document *Marble Madness*'s hardware overlaps, shipped retail bugs, unreached code and data assets, hidden probability mechanics, and regional engineering changes across the 1988 North American NTSC (`usa`) and 1990 European PAL (`europe`) releases.

Each dossier below traces every behavioral claim directly to matched MOS 6502 routines, data tables, and deterministic emulator runs, distinguishing proven static facts from runtime observations and keeping unverified ROM bytes explicitly open.

| Dossier | Focus | Builds |
| --- | --- | --- |
| [Code-as-graphics overlaps](findings/code-as-graphics-and-overlaps.md) | Practice `ppu_block_01` -> `audio_poll_request` RLE overrun into sprite tile `$30`; Bank 1 `marble_frame_53` -> `upload_pattern_1840` overrun into tiles `$86`–`$87` | `usa`, `europe` |
| [Shipped bugs and quirks](findings/shipped-bugs-and-quirks.md) | Dead Aerial Vacuum Cleaner Y pull, Practice coast fractional speed bug, `rotation_lookup` typo, EU double CHR upload, USA Magic Wand and transfer bugs | `usa`, `europe` |
| [Unused content, dead code, and open bytes](findings/unused-content-and-dead-code.md) | Five uncalled routines, five unused audio opcodes, null `SONG_8`, four uncalled `surface_handlers`, unused visibility shapes, 72 dead overlay bytes, and the 4 USA / 2 Europe open bytes | `usa`, `europe` |
| [Magic Wand and hidden mechanics](findings/magic-wand-and-hidden-mechanics.md) | Exact `1 / 8,192` Magic Wand PRNG gate, 127-frame freeze, Silly accelerating tempo, Transfer Tube bonus split, and Victory bouncing marble count (`9..32`) | `usa`, `europe` |
| [Regional revision deltas (1988 NTSC vs. 1990 PAL)](findings/regional-revisions-ntsc-pal.md) | Submapper 2 bus-conflict immunity, `PAL_AUDIO_PHASE_STEP` (`#$33`) cadence, 33rd export, default High Rollers overhaul, checkpoint shifts, and licensing screens | `usa`, `europe` |

# Marbles

A matching disassembly of **Marble Madness** (Rare Ltd. / Milton Bradley, 1988–1990, Nintendo Entertainment System) in MOS 6502 assembly. One unified `ca65`-compatible source tree reproduces both the 1988 North American NTSC release and the 1990 European PAL release across all four 32 KiB AxROM PRG banks, with no linked vendor libraries or extracted binary blobs.

Read the technical book and interactive progress reports at [virtualonno.github.io/marbles](https://virtualonno.github.io/marbles/) ([single-page print edition](https://virtualonno.github.io/marbles/book/complete.html)).

![Naming progress](https://github.com/virtualonno/marbles/blob/pages/assets/naming.png?raw=true)

![Matching progress](https://github.com/virtualonno/marbles/blob/pages/assets/progress.png?raw=true)

## Source composition and verification

| Measure | Result |
| --- | --- |
| Retail cartridges reproduced | 2/2 (`USA` 1988 NTSC Mapper 7 Submapper 1 and `EUROPE` 1990 PAL Mapper 7 Submapper 2; 262,144/262,144 PRG bytes exact, 0 differing bytes) |
| Catalogued routines | 1,013/1,013 across both builds (506 `USA` + 507 `EUROPE`; 52,640/52,640 routine bytes exact; 24,869/24,869 instructions identical; 0 placeholder names; 0 generic local labels) |
| Source modules and headers | 90 `.s` assembly modules and 11 `.inc` headers (0 external binary blobs, 0 vendor libraries) |
| Relocation shift check | Static `+1`-byte per-bank shift resolves 28,893 (`USA`) / 28,971 (`EUROPE`) relocation records per link with 0 page-alignment warnings and 0 bus-conflict hazards; paired cold-boot emulation matches baseline output planes across all four banks through frame 690 and on Bank 2 through frame 2,447 (`USA`) / 2,088 (`EUROPE`) ([Assembly](docs/assembly.md)) |
| Runtime parity scope | Cold-boot emulated runs exercise boot, menus, 2P mode, pause/resume, and all six courses across both NTSC and PAL builds (84.97% `USA` / 85.37% `EUROPE` merged PRG coverage; [Cartography](docs/cartography.md), [Schedules](docs/schedules.md)) |
| Independent toolchain cross-check | Both retail SHA-256 digests reproduce identically under upstream `cc65` (`ca65` + `ld65`) and an independent MOS 6502 assembler/linker ([Building](docs/building.md)) |

Matching proves byte-identical output under the assembler and linker rather than literal recovery of Rare's original source text or symbol spellings. All routine, label, zero-page, and WRAM names are descriptive names established from static and runtime analysis ([Names](docs/names.md)); four bytes in `USA` and two bytes in `EUROPE` remain explicitly marked open rather than assigned speculative interpretations ([Unused content](docs/findings/unused-content-and-dead-code.md)).

## Builds

Both retail cartridges are 131,088-byte NES 2.0 Mapper 7 (AxROM) images containing a 16-byte header, four 32 KiB switchable PRG-ROM banks (`$8000`–`$FFFF`), and 8 KiB CHR-RAM. Every tile pattern, palette, screen layout, isometric heightmap, and audio sequence resides in PRG-ROM.

| Build | Region | Year | Hardware | Routines | Size | SHA-256 |
| --- | --- | ---: | --- | ---: | ---: | --- |
| `USA` | North America | 1988 | Mapper 7, Submapper 1 (AOROM, NTSC) | 506 | 131,088 B | `1cb316770b2127666b412034a508f8209c1f1520a2bf751fea8fb300628cd91d` |
| `EUROPE` | Europe | 1990 | Mapper 7, Submapper 2 (ANROM/AMROM, bus conflicts, PAL) | 507 | 131,088 B | `745ae21fda204bf921a10e4e61a8104b12b0b72f3d989f17727694600421d06c` |

## Technical Book & Documentation

Read the compiled technical book online at [virtualonno.github.io/marbles](https://virtualonno.github.io/marbles/) ([single-page print edition](https://virtualonno.github.io/marbles/book/complete.html)), or read the Markdown chapters directly under `docs/`.

### Reference and appendices

- [Program map](docs/program-map.md)
- [Formats](docs/formats.md)
- [Regional history](docs/history.md)
- [Building and verifying](docs/building.md)
- [Assembly architecture](docs/assembly.md)
- [Naming conventions](docs/names.md)
- [Memory map](docs/memory-map.md)
- [Module map](docs/module-map.md)
- [Runtime cartography](docs/cartography.md)
- [Controller schedules](docs/schedules.md)
- [Subsystems reference](docs/subsystems-audio-gfx-levels.md)
- [USA vs. Europe alignment](docs/usa-vs-europe.md)

### Subsystem chapters

- [Boot sequence and AxROM banking](docs/systems/boot-and-axrom-banking.md)
- [NMI scheduler, VBlank drain, and Sprite-0 raster splits](docs/systems/nmi-raster-and-vblank.md)
- [Isometric scrolling, course headers, and dynamic CHR streaming](docs/systems/isometric-scroll-and-courses.md)
- [Terrain heightmaps, isometric physics, and surface dispatch](docs/systems/terrain-surface-and-physics.md)
- [Actor state machine and entity taxonomy](docs/systems/actor-state-machine.md)
- [Marble compositing and the `$0700` WRAM occlusion kernel](docs/systems/marble-compositing-and-occlusion.md)
- [PPU asset pipelines, CHR-RAM codecs, and nametable overlays](docs/systems/ppu-assets-and-overlays.md)
- [Audio sequencer, 19-opcode bytecode, and PAL tempo scaling](docs/systems/audio-sequencer-and-sfx.md)
- [Course completion, Victory particles, and High Rollers ranking](docs/systems/results-particles-and-high-rollers.md)
- [NTSC and PAL engineering: 1988 USA vs. 1990 Europe](docs/systems/ntsc-and-pal-engineering.md)

### Preservation findings

- [Preservation findings index](docs/findings.md)
  - [Code-as-graphics overlaps in CHR-RAM uploads](docs/findings/code-as-graphics-and-overlaps.md)
  - [Shipped bugs and implementation quirks](docs/findings/shipped-bugs-and-quirks.md)
  - [Unused content, dead routines, and open ROM bytes](docs/findings/unused-content-and-dead-code.md)
  - [Magic Wand probability gate and hidden mechanics](docs/findings/magic-wand-and-hidden-mechanics.md)
  - [Regional revision deltas (1988 USA NTSC vs. 1990 Europe PAL)](docs/findings/regional-revisions-ntsc-pal.md)

## The build

No retail ROM images or external assembler binaries are committed to this repository. With `cc65` (`ca65` and `ld65`) and `sha256sum` installed, run `sh build.sh` in a standalone public export (or assemble `src/marblemadness.s` directly with `link/marblemadness.cfg` using the commands in [Building and verifying](docs/building.md)) and compare both output images against the SHA-256 digests above. Public exports include `.github/workflows/verify.yml` to run `sh build.sh` on GitHub Actions and verify both retail SHA-256 digests automatically.

## Layout

| Path | Holds |
| --- | --- |
| `src/` | Unified MOS 6502 assembly modules (`marblemadness.s`, `common/`, `bank0/` through `bank3/`) |
| `include/` | Hardware registers (`nes.inc`), zero page (`zp.inc`), WRAM (`ram.inc`), game constants and structs (`constants.inc`), AxROM and raster timing macros (`axrom.inc`, `timing.inc`), and declarative domain macros |
| `link/` | `ld65` memory and segment layout (`marblemadness.cfg`) |
| `assets/` | Pixel-art cover artwork for the `USA` and `EUROPE` builds |
| `docs/` | Technical book chapters, subsystem architecture, preservation findings, and build appendices |

Conditional compilation uses `.ifdef VERSION_US` and `.ifdef VERSION_EU` (define exactly one per build); shared shiftable code is unguarded.

## Licence

Original software: **Marble Madness** is copyright Atari Games / Tengen and Rare Ltd. / Milton Bradley. No retail `.nes` ROM images or third-party toolchains are distributed in this repository; PRG-ROM graphics, course geometry, text layouts, and audio streams are represented directly as assembly source definitions in `src/` so both cartridges assemble without external binary dumps.

The material authored here (reconstructed assembly source text, names, comments, documentation, and build configuration) is dual-licensed under the Viral Public License ([LICENSE-VPL](LICENSE-VPL)) and the Source Seppuku License ([LICENSE-SSL](LICENSE-SSL)). That grant covers only what is authored here; original software rights remain their respective owners'.

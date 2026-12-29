# Building and verifying

No retail ROMs or external assembler binaries are committed to this repository. Supply your own legally dumped retail cartridge images to compare against the expected SHA-256 digests below.

## Expected outputs

| Build | Retail release | Expected SHA-256 |
| --- | --- | --- |
| `USA` | Marble Madness (USA, 1988, NTSC) | `1cb316770b2127666b412034a508f8209c1f1520a2bf751fea8fb300628cd91d` |
| `EUROPE` | Marble Madness (Europe, 1990, PAL) | `745ae21fda204bf921a10e4e61a8104b12b0b72f3d989f17727694600421d06c` |

Both cartridges are 131,088-byte NES 2.0 images (16-byte header + 4 × 32,768-byte AxROM PRG banks, 8 KiB CHR-RAM).

## Verifying with `build.sh` (public export)

The authoring repository does not commit a root `build.sh`; assemble and link it directly via `ca65` and `ld65 -C link/marblemadness.cfg` using the commands in the next section. Standalone public exports generate a self-contained `build.sh` at the repository root. With `cc65` (`ca65` and `ld65`) and `sha256sum` on `PATH` in a public export, run:

```sh
sh build.sh
```

`build.sh` assembles and links both `USA` and `EUROPE` into `build/` (override with `NES_OUT=...`, `CA65=...`, `LD65=...`) and verifies each output image against its SHA-256 digest. When exported with CI enabled, `.github/workflows/verify.yml` installs `cc65` and runs `sh build.sh` automatically on GitHub Actions to verify both retail digests without requiring external binary inputs.

## Standalone `ca65` / `ld65` recipe

The source tree assembles from `src/marblemadness.s` with include search directories `include` and `src`. Define exactly one of `VERSION_US=1` or `VERSION_EU=1` (never both, and never define the inactive region to zero). Pass `-D WITH_HEADER=1` to `ca65` for retail builds so `src/common/header.s` emits the 16-byte NES 2.0 `HEADER` segment and enables the retail fixed-address sanity assertions (`wait_sprite_zero_split = $FCA0`, `pattern_masks = $F700`, `shift_right_two = $F900`); omit `-D WITH_HEADER=1` for shiftability builds where only unconditional low-byte page alignment (`<pattern_masks = 0`, `<shift_right_two = 0`) is required.

```sh
mkdir -p build
```

**USA (NTSC, Mapper 7 Submapper 1):**

```sh
ca65 -t none --cpu 6502 -I include -I src -D VERSION_US=1 -D WITH_HEADER=1 \
  src/marblemadness.s -o build/marblemadness_usa.o
ld65 -C link/marblemadness.cfg -D VERSION_EU=0 build/marblemadness_usa.o \
  -o build/marblemadness_usa.nes
```

**Europe (PAL, Mapper 7 Submapper 2):**

```sh
ca65 -t none --cpu 6502 -I include -I src -D VERSION_EU=1 -D WITH_HEADER=1 \
  src/marblemadness.s -o build/marblemadness_eu.o
ld65 -C link/marblemadness.cfg -D VERSION_EU=1 build/marblemadness_eu.o \
  -o build/marblemadness_eu.nes
```

Verify output digests with `sha256sum`:

```sh
sha256sum -c <<'EOF'
1cb316770b2127666b412034a508f8209c1f1520a2bf751fea8fb300628cd91d  build/marblemadness_usa.nes
745ae21fda204bf921a10e4e61a8104b12b0b72f3d989f17727694600421d06c  build/marblemadness_eu.nes
EOF
```

## Layout and shiftability contract

- Synchronized AxROM bus-conflict prefix tables (`BANK0_HEAD`–`BANK3_HEAD`, optional when empty on USA banks 1–3) stay pinned at `$8000` so cross-bank mapper writes never collide with shifted outgoing ROM bytes on bus-conflict boards (PAL Submapper 2).
- Each bank body (`BANK0`–`BANK3`) links immediately after its optional head segment in exact module order without per-module `.org` pinning.
- Each synchronized bank tail (`BANK0_TAIL`–`BANK3_TAIL`) anchors at `$FF69 + $17 * VERSION_EU` (`$FF69` in USA, `$FF80` in Europe) so every AxROM bank-switch continuation executes at an identical CPU address across all four banks.
- The linker fills unused tail gaps between the end of each bank body and its synchronized tail with `$FF` (`fill = yes, fillval = $FF`); internal `$FF` runs inside tables belong to their owning modules.
- All intra-bank branches, calls, jump tables, split lo/hi pointer tables, and cross-bank export low bytes resolve through symbols (`28,893` USA / `28,971` Europe relocation records per link; `115,572` / `115,884` checks across four `+1`-byte per-bank relinks) so inserting or removing code shifts labels cleanly without silent misassembly. Page-aligned lookup tables (`pattern_masks`, `shift_right_two`..`shift_left_two`, and PAL `score_defaults`) live in a dedicated `BANK1_MASKS` segment (`align = $100`) so low-byte page alignment (`<pattern_masks = 0`, `<shift_right_two = 0`) holds unconditionally, while retail-only fixed addresses (`wait_sprite_zero_split = $FCA0`, `pattern_masks = $F700`, `shift_right_two = $F900`) are enforced via linker assertions under `ca65 -D WITH_HEADER=1`.
- Both releases are independently cross-checked byte-for-byte between upstream `cc65` (`ca65` + `ld65`) and a second MOS 6502 assembler/linker against both authenticated retail SHA-256 digests.

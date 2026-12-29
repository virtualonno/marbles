# Marble compositing and the self-modifying `$0700` WRAM occlusion kernel

> **Abstract.** The NES 2C02/2C07 PPU provides only a single binary behind-background sprite priority bit (`OAM_PRIORITY_BACK`), which cannot clip a 16×16-pixel rolling marble cleanly behind slanted isometric walls or pyramid peaks. *Marble Madness* solves arbitrary per-pixel occlusion in software by pre-compositing rolling marble bitplanes in Bank 1 against column-indexed silhouette masks using a 93-byte self-modifying 6502 kernel copied into internal WRAM at `$0700` and `$0728`, streaming the freshly masked 6-tile (96-byte) marble sprite into CHR-RAM during the next even-frame Sprite-0 split.

## Why hardware sprite priority fails on isometric ledges

On a flat 2D platformer, setting `OAM_PRIORITY_BACK` (`$20`) places an entire sprite behind non-zero background pixels. In *Marble Madness*, every isometric floor tile and wall tile uses non-zero color indices (1–3), so `OAM_PRIORITY_BACK` would hide the marble behind the floor it rolls on. Conversely, leaving `OAM_PRIORITY_BACK` clear draws the marble *in front* of towering vertical walls and pyramid spires directly south of the marble's position.

Bank 1 resolves this every even frame (`player_frame_schedule`: P1 on `frame & 3 == 0`, P2 on `frame & 3 == 2`) by software-masking the marble's 2bpp CHR tiles before uploading them to sprite VRAM (`$1F80`/`$1FC0` for the 4 main tiles and `$1800`/`$1820` for the 2 auxiliary tiles):

1. **Sphere shading and 2D roll rotation (`src/bank1/marble/marble_patterns.s`):** `build_marble_patterns` maps the marble's accumulated roll phase through the 16×16 `rotation_lookup` table onto 1-bpp stripe overlays and blends them with base sphere planes (`marble_plane_a`, `marble_plane_b`).
2. **Four-column visibility lookup (`src/bank1/visibility/`):** `mask_marble_by_course` indexes `visibility_columns_lo`/`hi[zp_course * 32 + col]` across the 4 screen tile columns straddling the marble, evaluating height conditions against the marble's `(X, Y, Z)` to produce 12 vertical band selectors in `ram_pattern_select` (`$059D` USA / `$059E` Europe). Any selector with bit 7 set means the marble has dropped completely out of sight behind a chasm wall, triggering `STATE_RESPAWN` (`$09`) and clearing all 96 CHR bytes.
3. **Self-modifying WRAM kernel execution (`src/bank1/marble/marble_masking.s`):** patches opcodes, page-aligned shift-table high bytes, and mask-row addresses directly into executable WRAM at `$0700` (2-column, 16-pixel aligned case) or `$0728` (3-column, 24-pixel straddling case), redirects the 6502 hardware stack pointer `SP` via `txs` to `$1F` or `$2F`, and runs the patched kernel so every scanline pushes its composited occlusion byte onto page one (`$0100`–`$012F`) with a single 3-cycle `pha`.
4. **Bitplane AND into staging RAM:** `resume_two_planes` / `resume_three_planes` restores `SP` and ANDs the generated page-one occlusion mask against the marble's two bitplanes into `ram_marble_chr` (`$066F`, 64 bytes) and `ram_marble_aux_chr` (`$06AF`, 32 bytes), ready for the next even-frame Sprite-0 split upload.

## Memory layout of `BANK1_MASKS` and the WRAM kernel

`link/marblemadness.cfg` places `BANK1_MASKS` on a 256-byte page boundary (`align = $100`) so `pattern_masks` (`$F700`) and the six 256-byte bit-shift lookup tables (`$F900`–`$FEFF`) always start at low byte `$00`, allowing the WRAM kernel to switch shift amounts by patching a single high-byte operand.

```memory-map
v1
title="Page-aligned BANK1_MASKS ($F700-$FEFF) and WRAM $0700/$0728 kernel buffers"
region 0x0100..0x012F label="ram_page_one mask output (SP = $1F 2-col / $2F 3-col via PHA)" fill=light
region 0x066F..0x06CE label="ram_marble_chr (64 B) + ram_marble_aux_chr (32 B) -> CHR-RAM" fill=light
region 0x0700..0x0727 label="WRAM 2-column (16 px) patched visibility loop (copied from Bank 1)" fill=hatch
region 0x0728..0x075C label="WRAM 3-column (24 px) patched visibility loop ($5D = 93 B total)" fill=hatch
region 0xF700..0xF8F7 label="pattern_masks (8x8 occlusion silhouettes, align = $100)" fill=light
region 0xF900..0xFBFF label="Right-shift tables: shift_right_two ($F9), four ($FA), six ($FB)" fill=light
region 0xFC00..0xFEFF label="Left-shift tables: shift_left_six ($FC), four ($FD), two ($FE)" fill=light
```

## Sub-tile horizontal shifting (`kernel_phase_order`)

Because the marble sprite moves at 2-pixel horizontal increments relative to 8-pixel background tiles (`p = ((screen_x - half_width) & 6) >> 1` in `0..3`), shifting an 8-bit silhouette row by `2p` pixels in software would take 12+ cycles per byte using `ASL`/`LSR` chains. Instead, the kernel pairs two page-aligned lookup tables indexed by `Y`:

```math
v1
mask_byte: M[row] = shift_left[p][L[row]] | shift_right[p][R[row]]
phase_lookup: idx = kernel_phase_order[p]
```

where `kernel_phase_order = [0, 3, 2, 1]`:

- **Phase `0` (`p = 0`, tile-aligned X):** patches `OP_LDA_ABS_X` (`$BD`) and a dummy `OP_LDY_ABS_X` (`$BC`), bypassing shift tables entirely because each silhouette aligns directly with the marble's tile boundary.
- **Phases `1..3` (`p = 1, 2, 3`, 2/4/6-pixel horizontal offset):** adds `>(shift_right_two - 256)` to `kernel_phase_order[p]` to patch the right-shift table page (`$FB`, `$FA`, or `$F9`) into `OP_ORA_ABS_Y` (`$19`), and adds `+$03` to patch the complementary left-shift table page (`$FE`, `$FD`, or `$FC`) into `OP_LDA_ABS_Y` (`$B9`).

```mermaid
flowchart LR
    INIT["init_surface_lookup copies 93 B template -> WRAM $0700/$0728"] --> SCAN["mask_marble_by_course scans 4 visibility columns -> 12 selectors"]
    SCAN --> PH{"Horizontal phase p = (sx & 6) >> 1"}
    PH -->|"p = 0 (aligned)"| P0["Patch OP_LDA_ABS_X ($BD), skip shift pages"]
    PH -->|"p = 1..3 (2/4/6 px)"| P13["Patch LDY ($BC) + LDA ($B9) left-shift ($FC-$FE) + ORA ($19) right-shift ($F9-$FB)"]
    P0 --> EXEC["TXS $1F/$2F -> jmp $0700/$0728 -> 16 scanlines PHA to $0100"]
    P13 --> EXEC
    EXEC --> AND["Restore SP -> AND marble planes -> ram_marble_chr ($066F) + aux ($06AF)"]
```

> **Invariant.** `mask_marble_by_course` depends only on `<pattern_masks == 0` and `<shift_right_two == 0` (enforced unconditionally by `BANK1_MASKS align = $100`). Only `-D WITH_HEADER=1` retail builds assert the exact retail pages `$F700` and `$F900`.

Figure: `course-1-practice`

## Secondary quirk: `marble_frame_53` overrun into `upload_pattern_1840`

Every odd frame (except Silly), `wait_sprite_zero_split` calls Bank 1 `upload_pattern_1840` (`src/bank1/marble/marble_patterns.s`), which always copies `64` bytes (`$40`) from `aux_frame_sources[ram_pattern_1840_index]` to PPU `$1840`–`$187F` (sprite tiles `$84`–`$87`). Whenever a Black Marble (Steelie, `STATE_MARBLE_MOVER`) is active on Beginner or Ultimate, `draw_mover_marble` selects index `$32` (`marble_frame_53`), which is only `32` bytes long and sits immediately before `upload_pattern_1840`'s own machine code. Bytes `32..63` of every Steelie upload therefore stream 32 executable 6502 instruction bytes directly into unused sprite tiles `$86` and `$87` (documented with exact USA/Europe bytes in [Code-as-graphics overlaps](../findings/code-as-graphics-and-overlaps.md)).

Proof: `src/bank1/terrain/terrain_setup.s`, `init_surface_lookup`; `src/bank1/marble/marble_masking.s`, `mask_pair_template`, `mask_marble_by_course`, `patch_pattern_operand`, `kernel_phase_order`, `resume_two_planes`, `resume_three_planes`; `src/bank1/marble/marble_patterns.s`, `build_marble_patterns`, `upload_pattern_1840`, `rotation_lookup`, `marble_frame_53`; `src/bank1/marble/mask_lookup.s`, `pattern_masks`, `shift_right_two`; `src/bank1/visibility/visibility_shapes.s`.

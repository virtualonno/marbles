# AxROM module map and resolution ledger

Each build assigns **131,072 PRG bytes** to 91 PRG module instances (87 bank body files plus four instantiated `BANK_TRAMPOLINE` tails), with no gaps or duplicate physical owners. Only **4 US / 2 European bytes** remain explicitly open. Byte ownership and evidence of reachability are distinct: a few short unreachable spans preserve retail instructions without speculative callers.

## Reading the map

All ranges are hexadecimal, half-open **CPU** intervals in the bank shown; sizes and counts are decimal. File offset = `16 + bank * 32768 + (PC - $8000)`. Δ = Europe minus USA. Each breakdown is **C/D/U/P/O**, in that order:

- **C** — static instructions including export veneers, the 93-byte copied kernel and the three-byte reset redirect. Includes handlers callable by table, not a claim every state was played. Instruction bytes win over simultaneous resource reads.
- **D** — physical table, asset, string, vector, bus value or other data. Includes indexed domains (not every element need be chosen), shared windows and observed reads. Not a count of individual bytes proven to affect play.
- **U** — skipped slots, isolated instruction fragments or unselected data for which there is a specific exclusion under the recovered control flow or selector domains. Preserve them. This is not a proof about arbitrary corrupted RAM.
- **P** — fill, all FF. A run of zeros alone was not taken as alignment. **O** — open, owned but not typed by inference from its neighbors.

To reproduce the totals, expand the bank runs in [cartography](cartography.md#complete-physical-extent-ledger). C/E/J/K there map to C, N to U, F to P, and the other typed classes to D, subject to the overrides below. The consumer index accounts for the formerly unknown data. See also the [resource decoders](subsystems-audio-gfx-levels.md), [RAM evidence](memory-map.md) and [regional differences](usa-vs-europe.md).

|Build|Bank 0|Bank 1|Bank 2|Bank 3|PRG C/D/U/P/O|Total|
|---|---|---|---|---|---|---:|
|USA|16482/16175/86/23/2|3422/29179/40/125/2|3914/28776/49/29/0|2488/30186/8/86/0|26306/104316/183/263/4|131072|
|Europe|16613/16054/78/23/0|3460/29246/41/19/2|3920/28779/50/19/0|2495/30163/8/102/0|26488/104242/177/163/2|131072|

|Original `?` only|C|D|U|P|O|Total|
|---|---:|---:|---:|---:|---:|---:|
|USA|60|16238|156|8|4|16466|
|Europe|60|16262|150|3|2|16477|

## Assembly and link contract

`src/common/header.s` is outside the banks: `HEADER`, file `[0000..0010)`, 16 data bytes in each build, Δ 0. Preserve the NES 2.0 mapper 7, eight 16 KiB PRG units, no CHR ROM, 8 KiB CHR RAM, and select submapper 1/NTSC or 2/PAL. Define **only** `VERSION_US=1` or `VERSION_EU=1` for `ca65` (plus `-D WITH_HEADER=1` when linking with `ld65`). At link time pass `-D VERSION_EU=0` for USA or `-D VERSION_EU=1` for PAL (`ld65 -C link/marblemadness.cfg -D VERSION_EU=...`). The linker symbol is numeric and independent of ca65's `.ifdef`. Do not define the inactive region to zero at assembly time.

All 87 bank modules and the four `BANK_TRAMPOLINE` tails assemble as one unified translation unit via `src/marblemadness.s`, ordered in exact table sequence within each bank. Each ordinary basename denotes `src/bankN/<basename>.s` in `BANKN` (with the synchronized bus-conflict prefix tables pinned in `BANKN_HEAD` at `$8000`), and `bank_trampoline.s` denotes `src/common/bank_trampoline.s` instantiated once per physical bank in `BANKN_TAIL`, not a fifth bank. The 39/21/19/12 counts include those four tail instances. Header and stack/BSS reservations do not contribute PRG bytes. Use labels and imports, not `.org` at module starts. At the end of the body the linker may supply the final FF gap; never emit it twice. Internal FF spans must instead be preserved by their owners.

- Each bank begins at `$8000` with its optional pinned bus-conflict prefix (`BANK0_HEAD`–`BANK3_HEAD`, 8 bytes in USA Bank 0 and 20 bytes in all four Europe banks), followed immediately by the shiftable bank body (`BANK0`–`BANK3`). A tail starts at `$FF69 + $17 * VERSION_EU`: $FF69 (151 bytes) or $FF80 (128). Anchor the **whole** tail, not just the JMP vector: US $FF80 is already the restoring store. Each tail includes the indirect reset redirect at $FFF7 and NMI/RESET/IRQ words at $FFFA. Assert the vector label and end size at link time, and `__HEADER_SIZE__ = 16`; filling a short segment must not disguise a missing instruction.
- US `bank_call` stores through $8000. PAL uses indexed writes over the replicated 00..13 bus prefixes; constant NMI writes include $8003. PAL export slots start at $8014 (bank 1 adds a tenth slot); US exports start at $8000. Resolve the common low-byte slots from labels, keep the target high byte $80 and preserve the nametable bit. `JMP ($000F)` executes **in the selected bank**. Full NMI and reset continue in bank 0, short NMI in 3. Emit the inactive banks' NOPs and unreachable restore bytes too.
- Keep all relative branches within their unit. Rebuild LE and split addresses, including biased bases, from symbols. A table address is not necessarily a record start. The $0700/$0728 kernel is copied from bank 1; operand offsets, patched absolute continuations and high-byte arithmetic must track labels. Preserve $F700 row alignment and $F900 page alignment (use linker assertions, not a second copy of the tables). Preserve bank 0’s $FCA0 raster entry with its preceding regional fill when reproducing retail timing.
- Some reads intentionally cross semantic boundaries. The Silly terrain/Ultimate visibility unit, marble source/uploader and bank 3 driver/CHR unit below keep these overlaps internal. Never extract the overlapping ranges as second output segments.

### Bank 0 — 39 units

|Unit|USA|Bytes|C/D/U/P/O|Europe|Bytes|C/D/U/P/O|Δ|Key ownership|
|---|---|---:|---|---|---:|---|---:|---|
|`bank_table.s`|[8000..802F)|47|0/47/0/0/0|[8000..8030)|48|0/48/0/0/0|+1|Mapper values, leading copyright|
|`overlay_upload.s`|[802F..81FC)|461|461/0/0/0/0|[8030..81FA)|458|458/0/0/0/0|-3|Attribute prefix, line writer and `advance_overlay_step`|
|`reset_scores.s`|[81FC..83B6)|442|350/92/0/0/0|[81FA..8350)|342|340/2/0/0/0|-100|`reset_main`, ranking setup and row writer; US default scores|
|`title_menus.s`|[83B6..8583)|461|441/20/0/0/0|[8350..8510)|448|428/20/0/0/0|-13|Title, credits, player/control selection, `nmi_main` and mode words|
|`chr_streams/silly_scroll_chr.s`|[8583..8A16)|1171|0/1171/0/0/0|[8510..89A3)|1171|0/1171/0/0/0|0|Pattern streams: group 5 first part and group 6|
|`rebounds.s`|[8A16..8BFA)|484|453/31/0/0/0|[89A3..8B84)|481|450/31/0/0/0|-3|Cell-edge reflection, position rollback, target quadrants, scroll participation|
|`rectangle_queue.s`|[8BFA..901A)|1056|294/760/2/0/0|[8B84..8FA4)|1056|294/760/2/0/0|0|Aerial cycle, clipping, stack dispatch and six rectangle columns|
|`name_entry.s`|[901A..925E)|580|496/84/0/0/0|[8FA4..91E9)|581|497/84/0/0/0|+1|Name screen, cursor, selection grid and cell impulses|
|`ranking_frame.s`|[925E..92CB)|109|109/0/0/0/0|[91E9..9251)|104|104/0/0/0/0|-5|Ranking palette, frame handler, palette and row phase helpers|
|`course_setup.s`|[92CB..9544)|633|601/18/14/0/0|[9251..94D6)|645|613/18/14/0/0|+12|`start_race`, `setup_course`, player defaults and setup indices|
|`overlay_text.s`|[9544..9996)|1106|47/1059/0/0/0|[94D6..9928)|1106|47/1059/0/0/0|0|`set_overlay`, NT/caption streams, placement and clip bounds|
|`race_loop.s`|[9996..9DE2)|1100|1028/72/0/0/0|[9928..9DBD)|1173|1101/72/0/0/0|+73|Row call, animated planes, stack writer, input, actor and bonus schedule, HUD OAM|
|`scrolling.s`|[9DE2..9F45)|355|165/190/0/0/0|[9DBD..9F20)|355|165/190/0/0/0|0|Row addresses, forward/backward limits and scroll steps|
|`overlay_frames.s`|[9F45..A3E6)|1185|1069/106/8/0/2|[9F20..A3C8)|1192|1086/106/0/0/0|+7|Dispatch, time awards, pause, countdown, caption OAM, timer, intro uploads|
|`course_rectangles.s`|[A3E6..A79F)|953|0/953/0/0/0|[A3C8..A781)|953|0/953/0/0/0|0|NT rectangle tiles including IDs 00–05|
|`waves.s`|[A79F..A9AC)|525|469/56/0/0/0|[A781..A98B)|522|466/56/0/0/0|-3|Beginner cycle, Intermediate phase and wave contact profiles|
|`chr_streams/aerial_scroll_chr.s`|[A9AC..AEA3)|1271|0/1271/0/0/0|[A98B..AE82)|1271|0/1271/0/0/0|0|Group 4 CHR runs and palette writes|
|`motion_math.s`|[AEA3..B221)|894|822/72/0/0/0|[AE82..B1FE)|892|820/72/0/0/0|-2|Actor overlap, pursuit, axis integrators and acceleration|
|`contact_dispatch.s`|[B221..B563)|834|664/170/0/0/0|[B1FE..B540)|834|664/170/0/0/0|0|Surface response words, bonuses, finish, action zones|
|`actor_dispatch.s`|[B563..BA32)|1231|1057/174/0/0/0|[B540..BA09)|1225|1051/174/0/0/0|-6|Slot loop, projection, state words, press/crush and transfer handlers|
|`path_actors.s`|[BA32..BFCE)|1436|1304/131/1/0/0|[BA09..BFA3)|1434|1302/131/1/0/0|-2|Fixed drawings, path follower, capture, reentry and sequence stepping|
|`player_motion.s`|[BFCE..C51A)|1356|1317/13/26/0/0|[BFA3..C4F9)|1366|1327/13/26/0/0|+10|Respawn, damage, finish, player and marble mover control, press tests|
|`pattern_schedule.s`|[C51A..CA13)|1273|200/1073/0/0/0|[C4F9..C9F2)|1273|200/1073/0/0/0|0|`nmi_pattern_step`, nine schedules, five parallel CHR columns|
|`chr_streams/beg_interm_scroll_chr.s`|[CA13..D8A8)|3733|0/3733/0/0/0|[C9F2..D887)|3733|0/3733/0/0/0|0|Group 0–2 run streams|
|`beginner_forces.s`|[D8A8..DACD)|549|229/320/0/0/0|[D887..DAAC)|549|229/320/0/0/0|0|Quadrant and phase forces, group 5 continuation|
|`actor_contacts.s`|[DACD..DD44)|631|623/8/0/0/0|[DAAC..DD23)|631|623/8/0/0/0|0|Proximity, collision impulses and axis response flags|
|`chr_streams/beginner_scroll_chr.s`|[DD44..E0FA)|950|0/950/0/0/0|[DD23..E0D9)|950|0/950/0/0/0|0|Group 3 run streams|
|`terrain_response.s`|[E0FA..E3E0)|742|631/110/1/0/0|[E0D9..E3BF)|742|631/110/1/0/0|0|Ultimate animation, contact slopes, drag, Aerial tilt and Ultimate phases|
|`ultimate_rectangles.s`|[E3E0..E7D6)|1014|0/1014/0/0/0|[E3BF..E7B5)|1014|0/1014/0/0/0|0|Paired phase rectangle tiles, including shared sources|
|`chr_streams/ultimate_scroll_chr.s`|[E7D6..E91A)|324|0/324/0/0/0|[E7B5..E8F9)|324|0/324/0/0/0|0|Group 8 run streams|
|`special_actors.s`|[E91A..EE1F)|1285|1147/138/0/0/0|[E8F9..EE0A)|1297|1159/138/0/0/0|+12|Hazard/press helpers, Aerial groups, Silly movers, checkpoint selection, draw queue|
|`chr_streams/actor_and_aerial_chr.s`|[EE1F..F457)|1592|0/1571/21/0/0|[EE0A..F442)|1592|0/1571/21/0/0|0|Actor pattern words and sources, duplicate draw columns and group 7 runs|
|`pattern_decode.s`|[F457..F4F2)|155|155/0/0/0/0|[F442..F4DD)|155|155/0/0/0/0|0|Actor and schedule selectors, `unpack_pattern_runs`|
|`results.s`|[F4F2..F893)|929|885/44/0/0/0|[F4DD..F87F)|930|886/44/0/0/0|+1|Results fields, tally, bouncing sprites, score rows and ranking insertion|
|`projection_helpers.s`|[F893..F97D)|234|156/78/0/0/0|[F87F..F969)|234|156/78/0/0/0|0|Other-player contact, transfer records, audio calls and orbit sprites|
|`score_and_palette.s`|[F97D..FB7C)|511|291/220/0/0/0|[F969..FB75)|524|304/220/0/0/0|+13|CHR calls, base-100 addition, HUD columns, split marker, palettes|
|`system_io.s`|[FB7C..FCA0)|292|285/0/4/3/0|[FB75..FCA0)|299|279/0/4/16/0|+7|Controller reads, RAM/NT clearing, RNG, render/NMI and screen calls|
|`raster.s`|[FCA0..FF69)|713|660/36/1/16/0|[FCA0..FF80)|736|699/36/0/1/0|+23|Split waits, marble/row/HUD uploads, race NMI, delays, color splits, CHR clear|
|`bank_trampoline.s`|[FF69..10000)|151|73/66/8/4/0|[FF80..10000)|128|79/34/9/6/0|-23|Bank call, dispatch, NMI/IRQ/reset slots, copyright, redirect and vectors|

### Bank 1 — 21 units

|Unit|USA|Bytes|C/D/U/P/O|Europe|Bytes|C/D/U/P/O|Δ|Key ownership|
|---|---|---:|---|---|---:|---|---:|---|
|`exports.s`|[8000..8056)|86|27/59/0/0/0|[8000..804E)|78|30/48/0/0/0|-8|Export jumps and copyright; US repeat counts and side limits|
|`surface_probe.s`|[8056..882B)|2005|1121/884/0/0/0|[804E..8823)|2005|1121/884/0/0/0|0|Terrain coordinate walk, dispatch, height grids and contact tests|
|`practice_terrain.s`|[882B..90BB)|2192|0/2192/0/0/0|[8823..90B3)|2192|0/2192/0/0/0|0|Terrain and checkpoint directories, Practice lists, height delta columns|
|`beginner_visibility.s`|[90BB..95C1)|1286|0/1286/0/0/0|[90B3..95B9)|1286|0/1286/0/0/0|0|Beginner mask columns|
|`beginner_terrain.s`|[95C1..9EAF)|2286|0/2286/0/0/0|[95B9..9EA7)|2286|0/2286/0/0/0|0|Beginner surface lists|
|`terrain_setup.s`|[9EAF..9F5B)|172|106/66/0/0/0|[9EA7..9F53)|172|106/66/0/0/0|0|Kernel copy, course roots, start coordinates and phase intervals|
|`silly_visibility.s`|[9F5B..A55B)|1536|0/1536/0/0/0|[9F53..A553)|1536|0/1536/0/0/0|0|Silly mask columns|
|`silly_and_masks.s`|[A55B..B496)|3899|0/3899/0/0/0|[A553..B48E)|3899|0/3899/0/0/0|0|Silly terrain and overlapping Ultimate visibility columns|
|`ultimate_terrain.s`|[B496..BC68)|2002|0/2002/0/0/0|[B48E..BC60)|2002|0/2002/0/0/0|0|Ultimate surface lists|
|`surface_controls.s`|[BC68..BFE7)|895|319/576/0/0/0|[BC60..BFDF)|895|319/576/0/0/0|0|Diagonal profiles, property pages and major-axis control readers|
|`intermediate_visibility.s`|[BFE7..C4C2)|1243|0/1243/0/0/0|[BFDF..C4BA)|1243|0/1243/0/0/0|0|Intermediate mask columns|
|`intermediate_terrain.s`|[C4C2..CB5F)|1693|0/1693/0/0/0|[C4BA..CB57)|1693|0/1693/0/0/0|0|Intermediate surface lists|
|`marble_masking.s`|[CB5F..D04F)|1264|1260/4/0/0/0|[CB57..D047)|1264|1260/4/0/0/0|0|Control transform, RAM kernels, visibility search, compositing, operand patcher|
|`checkpoints.s`|[D04F..D456)|1031|120/909/0/0/2|[D047..D44E)|1031|120/909/0/0/2|0|Checkpoint remap and placement, X/Y columns and six remap vectors|
|`visibility_shapes.s`|[D456..DD15)|2239|19/2204/16/0/0|[D44E..DD0D)|2239|19/2204/16/0/0|0|Record skipper, split column pointers, Practice masks, shape offsets and spans|
|`marble_patterns.s`|[DD15..EA28)|3347|383/2964/0/0/0|[DD0D..EA2D)|3360|400/2960/0/0/0|+13|Last raw source overlapping uploader, builder, plane masks, frame pointers and rotation|
|`aerial_visibility.s`|[EA28..EFD6)|1454|0/1454/0/0/0|[EA2D..EFDB)|1454|0/1454/0/0/0|0|Aerial mask columns|
|`aerial_terrain.s`|[EFD6..F700)|1834|0/1824/2/8/0|[EFDB..F700)|1829|0/1824/2/3/0|-5|Aerial surface lists and pre-mask fill|
|`mask_lookup.s`|[F700..FF00)|2048|0/2032/8/8/0|[F700..FF00)|2048|0/2038/8/2/0|0|Eight-byte mask rows, EU limits and six shift pages|
|`score_defaults.s`|[FF00..FF69)|105|0/0/0/105/0|[FF00..FF80)|128|12/108/0/8/0|+23|US slack; EU score seeder, records, repeat counts and player schedule|
|`bank_trampoline.s`|[FF69..10000)|151|67/66/14/4/0|[FF80..10000)|128|73/34/15/6/0|-23|Bank call, dispatch, NMI/IRQ/reset slots, copyright, redirect and vectors|

### Bank 2 — 19 units

|Unit|USA|Bytes|C/D/U/P/O|Europe|Bytes|C/D/U/P/O|Δ|Key ownership|
|---|---|---:|---|---|---:|---|---:|---|
|`exports.s`|[8000..804B)|75|36/39/0/0/0|[8000..8054)|84|36/48/0/0/0|+9|Export jumps, bus prefix where present and copyright|
|`course_headers.s`|[804B..80BA)|111|39/72/0/0/0|[8054..80C3)|111|39/72/0/0/0|0|`init_course_pointers`, six 12-byte headers|
|`silly_rows.s`|[80BA..91E2)|4392|0/4392/0/0/0|[80C3..91EB)|4392|0/4392/0/0/0|0|NT, attribute and row-sprite sources and pointers|
|`scroll_decoder.s`|[91E2..9459)|631|631/0/0/0/0|[91EB..9462)|631|631/0/0/0/0|0|OAM rows, reverse NT expansion and attribute merging|
|`ultimate_rows.s`|[9459..A1AB)|3410|0/3410/0/0/0|[9462..A1B4)|3410|0/3410/0/0/0|0|NT, attribute and row-sprite sources and pointers|
|`practice_rows.s`|[A1AB..AC4D)|2722|0/2722/0/0/0|[A1B4..AC56)|2722|0/2722/0/0/0|0|NT, attribute and row-sprite sources and pointers|
|`aerial_groups.s`|[AC4D..B183)|1334|581/753/0/0/0|[AC56..B18C)|1334|581/753/0/0/0|0|Group scan, cell programs, bounds, composition and tile placement tables|
|`beginner_sprites.s`|[B183..B2D7)|340|0/340/0/0/0|[B18C..B2E0)|340|0/340/0/0/0|0|Beginner row-sprite pointer halves (payload after attributes)|
|`scroll_events.s`|[B2D7..B6DE)|1031|492/539/0/0/0|[B2E0..B6E7)|1031|492/539/0/0/0|0|Event scan, allocation, six spawn lists and separate path pool|
|`screens.s`|[B6DE..BB95)|1207|202/973/32/0/0|[B6E7..BBAB)|1220|202/986/32/0/0|+13|Screen loader, six columns, text and attribute pairs|
|`chr_upload.s`|[BB95..C1C1)|1580|230/1350/0/0/0|[BBAB..C1E4)|1593|230/1363/0/0/0|+13|Overlapping mode entries, five-byte descriptors, glyph keys and planes|
|`beginner_rows.s`|[C1C1..D260)|4255|0/4255/0/0/0|[C1E4..D283)|4255|0/4255/0/0/0|0|NT and attribute directories, rows and sprite payloads|
|`actor_sequences.s`|[D260..D2F2)|146|146/0/0/0/0|[D283..D315)|146|146/0/0/0/0|0|Return to origin and path reader|
|`intermediate_rows.s`|[D2F2..E1E4)|3826|0/3826/0/0/0|[D315..E207)|3826|0/3826/0/0/0|0|NT, attribute and row-sprite sources and pointers|
|`aerial_rows.s`|[E1E4..EFD0)|3564|0/3564/0/0/0|[E207..EFF3)|3564|0/3564/0/0/0|0|NT, attribute and row-sprite sources and pointers|
|`projection.s`|[EFD0..F3BB)|1003|985/18/0/0/0|[EFF3..F3DE)|1003|985/18/0/0/0|0|Projection, depth sort, actor OAM interpreter and bonus sprites|
|`drawings.s`|[F3BB..FCB2)|2295|0/2295/0/0/0|[F3DE..FCD5)|2295|0/2295/0/0/0|0|Drawing pointers, metasprite records and special component tables|
|`draw_helpers.s`|[FCB2..FF69)|695|505/162/3/25/0|[FCD5..FF80)|683|505/162/3/13/0|-12|Timed overlay, orbit projection, group sort tests, no-op export target|
|`bank_trampoline.s`|[FF69..10000)|151|67/66/14/4/0|[FF80..10000)|128|73/34/15/6/0|-23|Bank call, dispatch, NMI/IRQ/reset slots, copyright, redirect and vectors|

### Bank 3 — 12 units

|Unit|USA|Bytes|C/D/U/P/O|Europe|Bytes|C/D/U/P/O|Δ|Key ownership|
|---|---|---:|---|---|---:|---|---:|---|
|`exports.s`|[8000..8048)|72|33/39/0/0/0|[8000..8051)|81|33/48/0/0/0|+9|Export jumps, bus prefix where present and copyright|
|`music_sequences.s`|[8048..8CA9)|3169|0/3169/0/0/0|[8051..8CB2)|3169|0/3169/0/0/0|0|Main header, note, command and repeat-body pool|
|`ppu_blocks.s`|[8CA9..9BB0)|3847|184/3663/0/0/0|[8CB2..9BB9)|3847|184/3663/0/0/0|0|Decimal conversion, block uploader, five-byte directory, streams and run reader|
|`wave_patches.s`|[9BB0..9D8D)|477|34/443/0/0/0|[9BB9..9D96)|477|34/443/0/0/0|0|Page-one patcher, biased words and patch lists|
|`animated_patterns.s`|[9D8D..A0C7)|826|42/784/0/0/0|[9D96..A0D0)|826|42/784/0/0/0|0|Eight source words, 96-byte frames and copy loop|
|`audio_engine.s`|[A0C7..A87D)|1974|1388/586/0/0/0|[A0D0..A886)|1974|1388/586/0/0/0|0|Shared CHR/driver bytes, request queue, song setup, slot tick and command handlers|
|`audio_tables.s`|[A87D..AA81)|516|0/514/2/0/0|[A886..AA8A)|516|0/514/2/0/0|0|Period words, effect pointers and streams, song rows and short music pool|
|`hud_digits.s`|[AA81..AFE0)|1375|594/781/0/0/0|[AA8A..AFE9)|1375|594/781/0/0/0|0|Ranking, score, overlay and timer conversion, digit lookup and tile art|
|`course_patterns_front.s`|[AFE0..D87F)|10399|0/10399/0/0/0|[AFE9..D888)|10399|0/10399/0/0/0|0|Aerial and Silly course streams and intervening PPU sources|
|`course_unpack.s`|[D87F..D935)|182|138/44/0/0/0|[D888..D93E)|182|138/44/0/0/0|0|Course upload, byte emitter, seed and stream directory|
|`course_patterns_back.s`|[D935..FF69)|9780|0/9698/0/82/0|[D93E..FF80)|9794|0/9698/0/96/0|+14|Ultimate, Intermediate, Beginner and empty Practice streams|
|`bank_trampoline.s`|[FF69..10000)|151|75/66/6/4/0|[FF80..10000)|128|82/34/6/6/0|-23|Bank call, dispatch, NMI/IRQ/reset slots, copyright, redirect and vectors|

## Classification overrides and exclusions

These replace the baseline at the specified bytes, including corrections to some old FF runs. A dash means no counterpart. Uncalled fragments are identified by their instructions, enclosing exits and lack of an incoming edge, not merely by zero visits. The **O** rows are the only untyped bytes: no validated direct, split, dispatch or resource pointer and no traced read justified an interpretation. The open pairs are 00:A3D5 (US only) and 01:D0C7/D0BF. The latter follows an RTS and precedes the first course base; neither the six indexed base reads nor a branch reaches it.

|Bank|USA|Europe|Class|Evidence|
|---|---|---|---|---|
|0|[8D65..8D67)|[8CEF..8CF1)|U|SEC; RTS skipped by JMP and BEQ|
|0|[94DB..94E9)|[946D..947B)|U|Set player timer and two constants, RTS|
|0|[A3D5..A3D7)|—|O|Unreferenced 14 2C before export wrapper|
|0|[A3DE..A3E6)|—|U|Conditional tail call to FD23, RTS; removed on PAL|
|0|[BA41..BA42)|[BA18..BA19)|U|RTS after tail jump|
|0|[C09B..C0B4)|[C076..C08F)|U|Subtract A from slot Y height and reset animation, RTS|
|0|[C119..C11A)|[C0F0..C0F1)|U|RTS after tail jump|
|0|[E362..E363)|[E341..E342)|U|Extra RTS after signed profile|
|0|[F23B..F250)|[F226..F23B)|U|Unreferenced duplicate of bank 2’s drawing escape columns (see below)|
|0|[FC45..FC49)|[FC38..FC3C)|U|LDX #$88; BNE to common mode writer|
|0|[FE41..FE42)|—|U|RTS after indirect jump|
|0|—|[FF7F..FF80)|P|Single FF before PAL tail|
|1|[D0C7..D0C9)|[D0BF..D0C1)|O|00 60 following cell setter, before bases|
|1|[DBE6..DBF6)|[DBDE..DBEE)|U|Two shape bodies ($48/$49) absent from all visibility programs|
|1|[F0B4..F0B6)|[F0B9..F0BB)|U|Extra shared surface word beyond side limit|
|1|[F700..F708)|[F700..F708)|D|Selector 0: all-one mask, not alignment|
|1|[F750..F758)|[F750..F758)|U|No selector $0A in shape rows|
|1|[F8F8..F900)|—|P|FF slack before right-shift pages|
|1|—|[F8FE..F900)|P|FF after relocated side limits|
|1|—|[FF77..FF78)|D|Fourth frame selector (FF), not fill|
|2|[BB73..BB85)|[BB89..BB9B)|U|Unselected count/value pairs (32 tiles)|
|2|[BB87..BB95)|[BB9D..BBAB)|U|Unselected count/value pairs (32 tiles)|
|2|[FD84..FD85)|[FDA7..FDA8)|U|Repeated final X correction, Y must be below $1C at FCE1|
|2|[FE77..FE79)|[FE9A..FE9C)|U|Trailing 00 E0 after two orbit offsets; F0C0 requires slot = frame bit 0|
|3|[A6D7..A6E6)|[A6E0..A6EF)|C|Tempo command $12|
|3|[A850..A87D)|[A859..A886)|C|Tremolo and disable commands $10–11|
|3|[A995..A997)|[A99E..A9A0)|U|Two zeros after effect $0C end, before $08 header|
|0|[FFB8..FFBD)|[FFC0..FFC6)|U|Unmapped short-NMI restore copy|
|1|[FFB8..FFBD)|[FFC0..FFC6)|U|Unmapped short-NMI restore copy|
|2|[FFB8..FFBD)|[FFC0..FFC6)|U|Unmapped short-NMI restore copy|

Bank 0 F23B/F226 is a **duplicate**, not run data. The 80-output actor pattern starting at F1ED/F1D8 ends just before it, and the next scheduled stream begins at F250/F23B. The same 21 bytes occur exactly once elsewhere per image: bank 2 FC9D/FCC0. There the 80 escape at F1B8/F1DB selects three seven-byte columns, read at F1BE/F1C4/F1D5 (PAL +23 hex) into OAM tile, attribute and X. No equivalent pointer or reader targets the bank 0 copy. Preserve the duplicate under the bank 0 owner, without making one bank read the other.

The remaining U bytes are the original NOP holes (three bytes per absent jump/call): US FFA6/FFB5/FFC9, PAL FFAE/FFBD/FFD2. Only bank 0 has the first and last transfers; only bank 3 has the middle transfer. In banks 0–2 the following short-NMI restore also executes elsewhere. Keep the original FF slack at bank ends. US 1:FF00–FF07 does register reads: in the unshifted RAM kernel the stale `$FF00,X` operand can load Y before the next LDY replaces it. This is a read of fill, not a reason to synthesize an eight-byte lookup. On PAL this area contains actual score code.

## Consumer index for formerly unknown data

This is a **read map**, not more output sections. Ranges include intervening known/read bytes so a single column or stream need not be split into dozens of trace runs. Apply the exclusions above first. Names refer to the paired TSV entries. Internal PCs and table bases in prose are USA unless paired; the Europe column gives the exact relocated storage. Numbers in prose with hex letters or leading address digits are hexadecimal; ordinary counts are decimal.

### Bank 0 data

|USA|Europe|Reader and format|
|---|---|---|
|[82C6..82C8)|[82BA..82BC)|show_high_scores: highlight addends indexed by player ($9F/$67).|
|[8AC7..8AD0)|[8A51..8A5A)|reflect_at_cell_edge: 3×3 axis/sign decision, delta cell X + 3·Y.|
|[8B64..8B74)|[8AEE..8AFE)|direction_to_course_target and measure_player_proximity: four split X/Y targets.|
|[8BF4..8BFA)|[8B7E..8B84)|8B9B: three X and three Z reset bytes indexed by aerial phase >> 3.|
|[8C20..8CA2)|[8BAA..8C2C)|cycle_aerial_rectangles: four IDs, then 126 rectangle tile bytes via 8F50/8FB5.|
|[8DBC..901A)|[8D46..8FA4)|queue_clipped_rectangle: six columns × 101 (world row, packed H:W, NT high/low, tile source low/high).|
|[920A..925E)|[9195..91E9)|name_entry_frame: 28 X + 28 Y choices, four cursor Y/X offsets each, two pairs of player offsets; C419/C42B: eight speeds and eight directions.|
|[94D5..94DB)|[9467..946D)|setup_course: course → bank 3 block byte offset.|
|[9538..9544)|[94CA..94D6)|setup_course: six palette offsets, six glyph descriptor offsets.|
|[9573..9996)|[9505..9928)|set_overlay: 18 words then attribute-prefixed NT runs and FF-delimited caption lines; 98DE onwards: row positions, OAM clip edges, setup bytes at 9992.|
|[9D8C..9DD4)|[9D67..9DAF)|emit_score_sprites: doubled 14-entry order and 14 each Y/X/attribute; 9CC7 uses last two bytes.|
|[9EE5..9F45)|[9EC0..9F20)|scroll_forward/backward: two six-byte base arrays, then high/low/pattern-group triples and reverse lists with FF FF ends (9EF1/9F1E).|
|[A0FC..A102)|[A0DF..A0E5)|ready_set_go_frame: READY, SET, GO caption words.|
|[A12F..A137)|[A112..A11A)|get_overlay_vertical_offset: signed offsets −8 through −1.|
|[A18D..A1B3)|[A170..A196)|prepare_caption_sprite_stream: biased attribute bytes then 12 caption words for IDs 06–11 (09 null).|
|[A32E..A334)|[A311..A317)|begin_course_intro: binary time grants indexed by course.|
|—|[A342..A34E)|PAL setup_course: two 6-byte CHR offset columns replace the US dispatch.|
|[A3E6..A79F)|[A3C8..A781)|queue_clipped_rectangle: row-major tile windows via 8F50/8FB5; duplicate IDs share windows.|
|[A97A..A9AC)|[A959..A98B)|update_intermediate_waves and apply_wave_phase: phase offsets (2), leading profile (16), height/edge values (32).|
|[AF5F..AFA7)|[AF3C..AF84)|test_actor_overlap: 8×8 impulse index and eight axis contributions.|
|[B359..B361)|[B336..B33E)|apply_profile_drag: Y modulo eight → vertical offset.|
|[B769..B773)|[B746..B750)|animate_pattern_1840_sequence: draw IDs by animation phase.|
|[B7ED..B819)|[B7CA..B7F6)|animate_crushed_player: two RAM offsets, 26-byte template, 16 phase adjustments; builds drawings 67/68.|
|[B885..B88B)|[B862..B868)|update_moving_press: parameter by argument (four 01 then two 41).|
|[B966..B97E)|[B943..B95B)|update_moving_press: six X and six Y impulse values, twelve frame IDs.|
|[BCBC..BCC8)|[BC91..BC9D)|select_path_animation_tile: frame base by 4·course + contact slot.|
|[BCF7..BCFD)|[BCCC..BCD2)|apply_score_or_time_event: score increments for selectors 0–5.|
|[BD77..BD7C)|[BD4C..BD51)|move_captured_player: frame >> 3 → paired drawing base.|
|[BDD4..BE34)|[BDA9..BE09)|update_moving_captor: indexed X/Y fixed-point increments; biased operand bases BDCE/BDE6/BDFE/BE16.|
|[BF25..BF31)|[BEFA..BF06)|BF11: two six-frame draw lists selected by path direction.|
|[C04B..C054)|[C026..C02F)|update_shatter_debris: animation → base drawing, zero passes through.|
|[C097..C09B)|[C072..C076)|update_shatter_fall/eight: frame & 3 → player or FF.|
|[D98D..DA05)|[D96C..D9E4)|apply_beginner_surface_forces: origins, distance indices, directions, displacement and force profiles.|
|[DD40..DD44)|[DD1F..DD23)|C3D4/C3DA: two X and two Y integer launch speeds.|
|[E322..E362)|[E301..E341)|apply_aerial_surface_tilt: 32 height multipliers and 32 lateral impulse bytes.|
|[E3B2..E3E0)|[E391..E3BF)|cycle_ultimate_surface: second rectangle enable, biased E37B + odd descriptor ID + 1 (paired slots).|
|[E3E0..E7D6)|[E3BF..E7B5)|queue_clipped_rectangle: raw NT rectangle pool, H×W from 8E21.|
|[E9CF..E9ED)|[E9AE..E9CC)|animate_contact_hazard: phase tests then 14 drawing IDs.|
|[EAA8..EABA)|[EA87..EA99)|move_left_and_trigger_reentry: six masks, six low and six high X limits.|
|[EAEF..EAF7)|[EACE..EAD6)|update_silly_directional_animation: direction/phase drawing IDs.|
|[EB1D..EB21)|[EAFC..EB00)|update_silly_axis_animation: four drawing IDs.|
|[EC25..EC31)|[EC04..EC10)|steer_to_indexed_target: 6 X and 6 Y target bytes.|
|[EC6A..EC7E)|[EC49..EC5D)|choose_random_heading: 5×4 speed, polarity and heading columns.|
|[ECF9..ED27)|[ECD8..ED06)|test_mover_grid_bit: 16 bit masks then 30 occupancy bytes (two per X column).|
|[F5F3..F609)|[F5DF..F5F5)|write_result_number and write_result_digit_by_subtraction: six high, low and prefix bytes each, then four suffix tiles.|
|[F78C..F790)|[F778..F77C)|initialize_results_sprites: randomized tile IDs.|
|[F816..F828)|[F802..F814)|convert_hud_digits_to_result_row: two start indices; write_cycling_palette_color and high_scores_frame: two eight-color cycles.|
|[F8B3..F8F9)|[F89F..F8E5)|C32C: six course offsets; start/finish_timed_player_transfer: eight 8-byte records (XYZ, speeds, delay, event, checkpoint).|
|[FAA2..FB7C)|[FA9B..FB75)|81E5: three course color columns; upload_palette: six 24-byte course palettes and 56 UI/common bytes.|

### Bank 1 data

|USA|Europe|Reader and format|
|---|---|---|
|[829D..82A5)|[8295..829D)|surface_forward_step and reversed entry: four 08 then four 00 drops.|
|[82E7..82F7)|[82DF..82EF)|surface_checkpoint_or_dynamic_height: 16 heights indexed by RAM cell phase.|
|[8316..83D6)|[830E..83CE)|830D and surface_double_profile_height: three 8×8 drop grids, second also read doubled.|
|[865B..8663)|[8653..865B)|surface_v_with_u_profile: U-indexed addition.|
|[8F4E..8F4F)|[8F46..8F47)|probe_course_surface: last Practice record, forced flat 5B.|
|[8F4F..90BB)|[8F47..90B3)|subtract_x_major_step, subtract_y_major_step and BF0C: two 74-entry split deltas and 34 extended low/high deltas biased by $40.|
|[90BB..95C1)|[90B3..95B9)|mask_marble_by_course: Beginner visibility lists.|
|[9EA8..9EAF)|[9EA0..9EA7)|probe_course_surface: Beginner final record controls and forced returns.|
|[9EF4..9F0C)|[9EEC..9F04)|set_player_start_cell: twelve X and twelve Y start cells.|
|[9F5B..A55B)|[9F53..A553)|mask_marble_by_course: Silly visibility lists.|
|[AD8D..AD90)|[AD85..AD88)|probe_course_surface: last Silly run continues into the next list.|
|[AD90..B496)|[AD88..B48E)|mask_marble_by_course: Ultimate visibility lists; first 16 bytes also terrain.|
|[BC67..BC68)|[BC5F..BC60)|probe_course_surface: last Ultimate record, forced flat 5B.|
|[BC68..BEA8)|[BC60..BEA0)|86CE: two 256-byte diagonal height/property maps plus two 32-byte extensions.|
|[BFE7..C4C2)|[BFDF..C4BA)|mask_marble_by_course: Intermediate visibility lists.|
|[CB5B..CB5F)|[CB53..CB57)|probe_course_surface: last Intermediate run and forced flat 5A.|
|[D0C9..D456)|[D0C1..D44E)|place_at_checkpoint: six bases, 301 X and 301 Y bytes (carry selects +256); remap_checkpoint: six indexed lists from D329 via 8837.|
|[D469..D5E9)|[D461..D5E1)|CCB8/CCBD: 6×32 low bytes then high bytes for visibility.|
|[D5E9..D8EC)|[D5E1..D8E4)|mask_marble_by_course: Practice visibility lists.|
|[D8EC..D9B6)|[D8E4..D9AE)|CD75/CD7A: 101 biased shape words stored as two columns.|
|[D9B6..DD15)|[D9AE..DD0D)|CD81: overlapping selector sequences, then 101 vertical spans at DCB0 (CCFA/CCD5). See unused shapes below.|
|[E388..E3A8)|[E38D..E3AD)|CF70: final two tiles of six-tile input at E348, frame index 38 decimal.|
|[E3E8..E408)|[E3ED..E40D)|CF70: same, frame 39 at E3A8.|
|[E448..E468)|[E44D..E46D)|CF70: same, frame 40 at E408.|
|[E928..EA28)|[E92D..EA2D)|DE4C: rotation lookup indexed by folded position/height and phase.|
|[EA28..EFD6)|[EA2D..EFDB)|mask_marble_by_course: Aerial visibility lists.|
|[F6F2..F6F8)|[F6F7..F6FD)|probe_course_surface: last local Aerial record, both direction runs.|
|[F700..F8F8)|[F700..F8F8)|patch_pattern_operand: 63 physical eight-byte mask rows including row zero; one inactive slot below.|
|[F900..FF00)|[F900..FF00)|Patched 0700/0728 kernels: six complete 256-byte shifts.|

### Bank 2 data

|USA|Europe|Reader and format|
|---|---|---|
|[AC4D..AC50)|[AC56..AC59)|AD9F: bases 0,12,24 into cell phase RAM.|
|[AE95..B183)|[AE9E..B18C)|find_actor_27 and draw_aerial_group_tiles: group tables, programs, 108 sprite X/Y pairs in separate columns, tile remaps (details below).|
|[B8E6..BB95)|[B901..BBAB)|upload_screen_resource: dimension-bound ASCII/raw pools and count/value pairs (unused tails below).|
|—|[B8EF..B901)|PAL upload_screen_resource: end of expanded six-column directory inside the former data envelope.|
|[F37B..F38D)|[F39E..F3B0)|F301/F307: two nine-byte score/event sprite tile columns.|
|[F489..F4E5)|[F4AC..F508)|draw_projected_actor: six additional words and four sprite streams (details below).|
|[FD24..FD85)|[FD47..FDA8)|draw_timed_actor_overlay: 50 drawing IDs, 18 Y corrections, 29 X adjustment bytes.|
|[FE75..FE79)|[FE98..FE9C)|project_orbit_points: slot-indexed staging offsets (00,10), then two spare bytes.|

### Bank 3 data

|USA|Europe|Reader and format|
|---|---|---|
|[8CD2..8CDC)|[8CDB..8CE5)|convert_u8_digits: tens from 0 to 90.|
|[9BD2..9D8D)|[9BDB..9D96)|copy_page_one_runs: 46 words, then 351 bytes of zero-ended patch lists.|
|[A2F5..A300)|[A2FE..A309)|audio_init_track: tick dividers by song ID.|
|[A6D1..A6D7)|[A6DA..A6E0)|audio_dispatch_command: last three command words, not opcode bytes.|
|[A719..A729)|[A722..A732)|audio_write_apu_preset: four sets of four APU register bytes.|
|[A87D..A91F)|[A886..A928)|audio_fetch_music_event: 81 LE periods including rest and unused entries.|
|[A91F..A9F9)|[A928..AA02)|load_effect_stream: 11 LE words (first null), ten effect streams, two spare zeros.|
|[AB9A..AB9C)|[ABA3..ABA5)|build_overlay_graphics: biased AB8A indexed by overlay $10/$11.|
|[ACD9..AD60)|[ACE2..AD69)|build_hud_digits: four phase offsets, ten tile pointers, eleven tile bases for lay_out_overlay_digit_tiles, 100 packed decimal bytes at ACFC.|

## Cross-checks and reconstruction constraints

### Code roots and entry names

Starting with each image's banked disassembly and merged CDL, follow vector words, exports, observed fetches, bank continuations, both branch outcomes, JSR plus return site, and local tail jumps. Stop on RTS/RTI, indirect dispatch and the two known constant branches identified in cartography. For the RAM jumps resume at CE36/CF5D (EU CE2E/CF55). Treat BIT skips in bank 2 as overlapping **entries**, not duplicate bytes. No new RTS-address-minus-one table was required: the stack PPU writer pops transfer bytes, and the course unpacker discards a return. Do not subtract one from the following direct words.

|Bank|Directory USA / Europe|Words|Dispatch|
|---|---|---:|---|
|0|8532 / 84BC|10|NMI modes|
|0|8DA4 / 8D2E|12|Width → unrolled PLA/PPUDATA tail, zero slot null|
|0|9F56 / 9F31|18|Overlay frames|
|0|A35F / —|6|US course uploads; PAL uses two byte arrays|
|0|B28A / B267|81|Contact property, including secondary dispatch|
|0|B6D1 / B6AE|45|Actor IDs 01–2D; operand points two bytes earlier|
|0|FE42 / FE58|18|Overlay raster split|
|1|81D5 / 81CD|74|Raw terrain type masked with 7F|
|3|A6B1 / A6BA|19|Sequence commands 00–12 via ($B7)|

Static replay covered 12,389 / 12,483 PRG instruction starts, including 597 / 608 JSRs, 590 / 581 local absolute JMP instructions (including the two RAM transfers), and 1,639 / 1,672 branches. There are also 398 absolute or indexed non-control operands per region with bases at or above $7F00 (including the biased repeat table and mapper writes). The branch scan rejected any boundary between a branch and its target; for example B26C branches back to B235, so the contact unit starts at B221, not B25C. The 26,201 / 26,383 distinct instruction bytes plus 93 copied kernel bytes and four three-byte reset redirects give C above. The extra three audio words beyond the old 16 are `$10 → A850`, `$11 → A874`, `$12 → A6D7` (all +9 PAL). The last command adds ten to the tempo increment with overflow fallback $66. `$10` installs mode 2, extent, interval and step; `$11` clears the mode. They are legal even though only `$12` of these three was found in the song walk.

The TSVs count **entry points**, including shared tails, not separate extents. The initial naming pass replaced `289` neutral placeholders (`171`/`173` descriptive + `289` neutral) with `494` / `495` descriptive names; subsequent refinement brought the current tables to **`508` (USA) / `509` (Europe) distinct routine entry PCs** (`506` / `507` routine bodies plus the two overlapping `BIT`-skip aliases in `src/bank2/chr_upload.s`; zero neutral placeholders, see [names.md](names.md)). US has five distinct course-upload handlers replaced by columns in Europe. Europe adds the seed export and body, the qualifying-player test, two fixed-offset CHR entries and the six-pass delay. `audio_step_slots` names the fall-through A5AF in USA as well as the PAL subroutine A5B8. `call_ppu_block` moves from 00:FBDC to 00:F97D among the CHR veneers; pair it by its export, not by ordinal. Other new names expose the row decoder, attribute merger, event initialization, mask compositor and major tail entries. Direction names refer to changes in the game's coordinate axes, not directions on the TV. Numbered diagonal profiles identify actual indexed pages at 86CE; they do not assign guessed hazard artwork.

### Bank 0: products of independent indices

The 101 rectangle windows cover exactly 2,093 physical bytes in three pools (126 + 953 + 1,014). Interpret the high nibble of the size as rows, low as columns. They feed the page-one queue, not the CHR run codec. The nine schedule bases at C5E2 and initial step values at C5EB precede 211 entries each of destination high/low, size, source low/high at C5F4/C6C7/C79A/C86D/C940 (EU −21 hex). F49C/F487 selects a group or the actor path. Decode literal bytes except 00/FF plus repeat count to four times the length, or 80 output bytes for the 23 actor words EE1F/EE0A. The respective unions are 8,168 and 1,006 physical bytes. Preserve shared suffixes. See the [per-ID map](subsystems-audio-gfx-levels.md#bank-0-dynamic-nt-rectangles) for exact dimensions.

### Bank 1: the large unobserved pools

- `probe_course_surface` uses the 882B/8823 roots and `2*max(x,y)`. The first byte of a row is the second direction's offset; the next word is base height. Read at +3 or +offset and walk `abs(x-y)` cells, including controls and repeats. The bounds are **not** byte lengths. The six sides are 75, 128, 106, 111, 123 and 104. Replaying all 71,511 cells per version using the [terrain decoder](subsystems-audio-gfx-levels.md#33-bank-1-terrain-decoder) explains the short tails. Intermediate and Aerial share the record at 96C1/96B9. In particular Silly (0,122) and (122,0) start at AD8A/AD82 and consume through AD9F/AD97 inclusive, ending on 5B **inside** the first Ultimate visibility column. Do not cut at AD90/AD88.
- `mask_marble_by_course` forms `(course << 5) OR column` at CCAE/CCA6. Pair D469 with D529 (EU D461/D521). For each of 192 pointers read `limit, shape, condition` with a fourth comparison byte only when shape bit 7 is clear and condition bit 5 is set. FF FF ends a list. D456/D44E supplies exactly this skip rule. Parsing each course's 32 lists ends at the next pointer, then exactly at the physical pool boundary. In course order the pools occupy **771, 1,286, 1,243, 1,454, 1,536, 1,798** bytes. These are visibility programs, not additional collision grids.
- Shape = second byte & 7F. Only IDs 48 and 49 hex are absent. Combine D8EC/D951 (−8 PAL); pointers are biased, e.g. D9B5 precedes D9B6. For a hit, subtract `limit − span[shape]` from the row, read three consecutive selectors, stage at $059D/+4/+8 (PAL $059E). Spans start DCB0. Patch via D01C: negative selects abort; otherwise the row address is `$F700 + 8*selector`. The selector scan over offsets 1 through span−1 and their two successors yields 00–3E excluding 0A, plus FF. This rules out a reader for row F750; do not compress the index space. The paired kernel initially copied from CBAD/CBA5 uses the six pages F9..FE: right shifts 2,4,6 then left shifts 6,4,2, truncated to eight bits. All 1,536 entries agree with those formulas. The CC0A/CC02 phase permutation is 0,3,2,1.
- DEFC/DF01 gives frame words. DF34/DF39 is an interior view for `upload_pattern_1840`; its last 64-byte source DD15/DD0D reads the first 32 bytes of the uploader. The E388/E3E8/E448 holes follow from the six-tile path, not a uniform 32-byte stride. The 256-byte rotation map ends immediately before Aerial visibility. PAL moves the 14 repeat counts to FF66 and the four-frame player schedule to FF74, so its final FF at FF77 is live data.

### Bank 2: streams and draw records

- The six 12-byte headers give word bases for NT low, attributes, sprite low, events, NT high and sprite high. The low/high separation is the pointer count. Expand 759 NT row pointers to 32 bytes each; attributes are interleaved words to eight-byte windows; row sprites are `(tile, attribute, X)*,0`. `scan_scroll_events` walks 56 six-byte records plus state arguments, zero ends each list. B50F–B5A2 (EU +9) is a separate cursor pool (`FF,offset` redirects), not part of the Beginner spawn list.
- AC4D and AE95 select bases 0/12/24 and 0/36/72. AE98–AEB2 stores nine triples of bounds; AEB3 is the composition lookup. AF1B/AF87 are screen X and Y offset columns. AFF3 selects cell positions, B016/B025/B034 contribute tile codes. Pair B044/B047 to obtain B04A, B0AE and B0DB (EU +9). AD19 reads cell numbers below 24 hex, 50 plus four bounds, 7E/7F loop controls, high-bit delays and repeat setup. B122 remaps the composite. `draw_aerial_group_tiles` emits at most 36 sprites for ID 5F.
- `upload_screen_resource` actually has **53 / 56**, not 53 / 53, entries per column. Source-high zero delegates; otherwise width × rows gives literal or ASCII extent, or sum count/value pairs to one width. The unions contain 655 / 650 source bytes. The two unused pair sequences each sum to 32 and begin outside every such window. CHR has a separate 36 / 37 five-byte directory (BC7B/BC91); FF-mode dictionaries are zero-ended glyph keys. Walking the five-byte directory with those dictionary exceptions covers 1,170 / 1,178 source bytes. See [screen and CHR records](subsystems-audio-gfx-levels.md#bank-2-one-bit-sources).
- F3BB/F3DE extends through ID 6C. IDs 67/68 use RAM $0108/$0128 populated by bank 0’s crush handler, **not** invalid ROM words. IDs 69–6C point backwards to F4D2, F4B7, F4A4, F495 (+23 hex PAL). Each starts with two positioning bytes `(anchor_x, anchor_y)`, then 4-byte `(tile, dy_up, dx, attr)` records terminated by a zero tile byte (verified at `src/bank2/projection.s`). The four lists abut F4E5/F508, the old first drawing. ID 03 has a null word. For IDs 17–2B, 37–38 and 3D–41, token `$80` emits the phase-indexed escape sprite and advances **four** input bytes (matching the 4-byte tuple stride). Walking all 106 ROM words, including shared starts, covers exactly 2,056 drawing bytes before the three special columns.

### Bank 3: separate stream grammars

- `copy_page_one_runs` loads at 9BC6/9BC7 with **X = 2·(6+phase)** (PAL bases +9). The first real word is 9BD2, not inside the preceding instructions. A nonzero destination offset starts a sequence of nonzero page-one writes, zero ends it and zero destination returns. All 351 bytes after the 46 words are covered. Eight descending animation pointers at 9DB7 select 96-byte frames. `upload_ppu_block` uses 26 five-byte descriptors including a null slot; high destination bit selects run decoding to count × 16. The A0C7/A0D0 block consumes 29 bytes of driver code. Keep `audio_engine.s` responsible for this prefix and code together. Taking the union of the block inputs, eight frames and six sparse tile streams gives 25,578 bytes in both images, 25,549 of them outside code.
- `audio_init_track` uses 11 rows × four words at A9F9/AA02, one null row. Follow three-byte headers, high-bit notes with explicit or latched duration, jumps, and one traversal of each repeated pattern with its saved return. The ten populated rows reach 14 command IDs and 64 calls to 42 distinct repeat targets. The union covers **all 3,217 bytes** at 8048–8CA8 and AA51–AA80 (EU +9). Effects instead use even byte offsets into A91F/A928 and header + register pairs until zero at an event boundary. The 0C header at A991 is immediately followed by end; two more zeros have no effect pointer.
- Course streams via D929/D932 expand to nonzero index plus 16 pattern bytes; zero index ends. Practice aliases the final two Beginner input bytes. Preserve the intervening HUD and ordinary CHR sources in physical order; the [block inventory](subsystems-audio-gfx-levels.md#bank-3-five-byte-directory-and-two-run-readers) gives the per-stream endpoints.

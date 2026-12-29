# Marble Madness: AxROM runtime atlas

**Both releases reached Course 6 — Ultimate Race (`zp_course = 5`, final vanishing-bridge room; reached, not cleared) — followed by Time Over and High Rollers ranking insertion** using unbroken cold-boot controller input alone (`Europe` PAL reached `ckpt 54` in the final room and inserted at `#3` on the High Rollers board with `42,030` points; `USA` NTSC reached the upper bridge overlooking the final flags with `35,540+` points). The 4-scenario union per cartridge (`campaign` + `attract` + `controls` + `2p`, `33,400` emulated frames on USA and `32,400` on Europe) observes **`111,378 / 131,072` bytes (`84.9747%`) on USA NTSC** and **`111,891 / 131,072` bytes (`85.3661%`) on Europe PAL**, including **`94.5–95.4%` across Banks 2 and 3**, with **`0` authored data bytes executed as code**. This is a byte-addressed evidence map distinguishing execution, static reachability, data reads, and unobserved bytes. See the [RAM experiments and fields](memory-map.md) for variable meanings.

## Replaying the evidence

From a local directory holding the legally dumped retail ROMs, a deterministic headless NES runner supporting Mapper 7 (Submapper 1 for USA NTSC, Submapper 2 for Europe PAL) replays the scenarios below using one-based inclusive frame intervals:

```sh
# Example input schedule for the directional, pause, and fall scenario (2,400 frames):
# 300-306:start,500-506:start,550-554:a,580-580:up,603-603:left,630-635:a,680-685:a,
# 1120-1184:right,1200-1264:down,1280-1344:left,1360-1424:up,1440-1504:right+down,
# 1520-1584:left+down,1650-1660:start,1800-1810:start,1820-2320:a+down
```

The prefixes `usa-` and `europe-` below refer to the authenticated USA (NTSC, submapper 1) and Europe (PAL, submapper 2) iNES images. Input intervals are inclusive and one-based. Each scenario is an unbroken cold-boot trace, not a splice of incompatible timelines. The longer route is `campaign`, and the independent directional/pause test is `controls`. The per-frame RAM captures and call-site logs were verified against these same runs.

### Frame landmarks

|Event and test|USA|Europe|
|---|---:|---:|
|`attract`: first menu / High Rollers / credits ($03 = 4/0/12 decimal)|1295 / 1939 / 2904|414 / 1042 / 2007|
|`campaign`: player menu / name / controls|304 / 502 / 632|414 / 502 / 632|
|Race NMI begins ($03=2), then Practice controllable ($48=$FF)|694 / 1088|693 / 1087|
|First state 9 → $0B → 1 recovery|1256 / 1257 / 1296|1255 / 1256 / 1295|
|Practice finish ($8B clears) / results ($48=$0C)|1754 / 1846|1753 / 1845|
|Course index becomes 1 / Beginner intro / active|2090 / 2117 / 2447|2089 / 2113 / 2442|
|Beginner finish / results|6138 / 6229|6133 / 6224|
|Course index becomes 2 / Intermediate intro / active|6473 / 6501 / 6766|6468 / 6493 / 6758|
|Course index becomes 3 (Aerial Race entered, `0x34=3`)|10296|8880|
|Course index becomes 4 (Silly Race entered, `0x34=4`)|13926|12748|
|Course index becomes 5 (Ultimate Race entered, `0x34=5`)|16966|15465|
|Final room (`cam = $0343`), Time Over (`0x8D=0`) → High Rollers|18715 / 19500 (end)|17874 / 18500 (end, `#3`, 42,030 pts)|
|`controls`: pause / play resumes|1650 / 1801|1650 / 1801|
|`2p`: Practice active / pause / resumes|1258 / 1600 / 1751|1257 / 1600 / 1751|
|`split`: two-player course index becomes 1|2740|2739|
|`timeout`: no-input player eliminated|5294|5293|

**Idle does not establish a gameplay demo.** Neither 9,000-frame idle trace entered race mode. The menu timeout alternates high scores and licensing screens (US 00:84E4–84F0, EU 00:846E–847A), returning to the menu. PAL reached it without relying on the early Start. Treat the observed races as player-driven, not attract mode.

### Scenarios and controls

The 4-scenario merged cold-boot CDL union consists of:

|Case|Frames (US / EU)|Observed US / EU bytes|Purpose|
|---|---|---|---|
|`attract`|9000 / 9000|3511 / 3552|No input; title, options, High Rollers, credits|
|`controls`|2400 / 2400|26362 / 26395|Six directions, pause and fall|
|`2p`|2500 / 2500|25818 / 24586|Both ports, P2 selects 45°, pause|
|`campaign`|19500 / 18500|110166 / 110650|Unbroken cold-boot run clearing Courses 1–5 into Course 6 (Ultimate Race final room; not cleared), Time Over, and High Rollers ranking|
|**Merged union**|33400 / 32400|**111378 / 111891**|**84.97% USA / 85.37% Europe PRG coverage; 0 authored data bytes executed**|

Complete reproducible cold-boot controller schedules and expected RAM state transitions for `controls`, `2p`, `practice-clear-to-beginner` (a shorter 2,600-frame regression scenario separate from the 4-run CDL union above), and the 6-course `usa-campaign-all-courses` / `europe-campaign-all-courses` runs are published in [docs/schedules.md](schedules.md). Note that automated lockstep RAM milestone checks verify course progression (`zp_course` `0` through `5`), pause/resume, and participation/ranking transitions, while final-room coordinates and visual High Rollers placement are verified from cold-boot trace captures. The earlier 8,100-frame Course 3 route is retained below for historical comparison:

To reconstruct the long run, use the Python schedule below for 8,100 frames. Each digit in `leg` specifies 20 consecutive frames holding A and the indicated direction. Consecutive identical intervals may be coalesced. Routes were found by testing ordinary controller sequences against deterministic emulator snapshots, then replayed from power-on.

```python
def campaign(eu=False):
    s = ['300-306:start,500-506:start,550-554:a,580-580:up,603-603:left,630-635:a,680-685:a']
    def leg(start, seq):
        dirs = ['down','down+left','down+right','left','right','up','up+left']
        for i, d in enumerate(seq):
            t = start + i*20
            s.append(f'{t}-{t+19}:a+{dirs[int(d)]}')
    leg(1089-int(eu), '00420000000203100004330430000001300000')
    shift = 5*int(eu)
    leg(2448-shift, '044030033011042043214')
    for a,b,key in [(2868,3130,'right+down+a'),(3131,3200,'left'),
                    (3201,3280,'a+down'),(3281,3420,'left+down'),
                    (3421,3570,'right'),(3571,3650,'up'),(3651,3900,'a+down'),
                    (3910,3916,'start'),(4020,4025,'start'),(4040,4190,'a+left'),
                    (4191,4330,'down+left'),(4331,4550,'down+right'),(4551,4800,'down')]:
        s.append(f'{a-shift}-{b-shift}:{key}')
    leg(4801-shift, '43440000420000000302040310000004000003010420000030001000060000000000')
    s.append('6500-7100:a+down,7101-7300:down+left,7301-7620:a+right+down,7621-8090:a+down')
    return ','.join(s)
```

`gameplay` stops at 4800 and does not shift intervals starting at 3131 or later. For `fall` append `900-2200:a+down` to the opening inputs through 685. `timeout` uses just the opening. The complete `2p` script is:

```text
300-306:start,450-455:select,500-506:start,550-554:a,580-580:up,603-603:left,630-635:a,680-685:a,720-724:p2/a,750-750:p2/up,773-773:p2/left,800-805:p2/a,830-834:p2/down,850-855:p2/a,1250-1530:a+down,1250-1570:p2/down+left,1580-1640:p2/right,1600-1606:start,1750-1756:start,1780-2450:down+left,1800-2420:p2/right+down
```

### Framebuffer checks

The PPMs are 256×240. Color counts and hashes are over RGB pixels, without the file header. The two idle Practice captures at 1150 were identical across regions, so the level1 examples use different frames during motion. The extra 6600 captures are `step_frame` images checked against the CLI campaign frame hash.

|PPM|Frame|Colors|SHA-256 prefix|
|---|---|---|---|
|`usa-title.ppm`|300|4|`fdca53aa9cee054a975a`|
|`usa-level1.ppm`|1200|10|`ea26922ce18386c58744`|
|`usa-level2.ppm`|2300|8|`9308feee931508d833fe`|
|`usa-paused.ppm`|1710|9|`13e38c39a6ceea0605aa`|
|`usa-win-6600.ppm`|6600|9|`39de6314d69539a06ba8`|
|`europe-title.ppm`|300|3|`6effb2da65ef22f56cee`|
|`europe-level1.ppm`|1225|10|`d3a0dacccefc5b7360bc`|
|`europe-level2.ppm`|2300|8|`9308feee931508d833fe`|
|`europe-paused.ppm`|1710|9|`129e82342dac7fc32517`|
|`europe-win-6600.ppm`|6600|9|`b07f0936f780835df97a`|

## Measured PRG coverage

Each bank denominator is 32,768 bytes. **Seen** means any CDL flag; **code** is opcode OR operand, not their sum. Counts for individual bits overlap. `hits` counts instructions, not unique bytes. These are execution measurements, not static reachability percentages.

|ROM:bank|PRG half-open|Seen|Seen %|Code|Code %|Op|Operand|Read|Indirect read|PPU|APU|Vector|Hits|
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
|USA:0|`00000..08000`|28732|87.6831%|13782|42.0593%|6396|7386|14947|11830|402|7|4|242122744|
|USA:1|`08000..10000`|20441|62.3810%|3083|9.4086%|1540|1543|17390|15334|168|0|0|22296218|
|USA:2|`10000..18000`|30956|94.4702%|3665|11.1847%|1805|1862|27290|26088|615|2|2|33330315|
|USA:3|`18000..20000`|31249|95.3644%|2227|6.7963%|1086|1141|29049|28504|14591|257|2|9326329|
|USA:all|`00000..20000`|111378|84.9747%|22757|17.3622%|10827|11932|88676|81756|15776|266|8|307075606|
|Europe:0|`00000..08000`|28830|87.9822%|13982|42.6697%|6486|7496|14845|11830|398|6|4|273598697|
|Europe:1|`08000..10000`|20794|63.4583%|3106|9.4788%|1547|1559|17728|15626|377|0|0|21637015|
|Europe:2|`10000..18000`|31005|94.6198%|3676|11.2183%|1811|1867|27327|26101|624|1|2|31097014|
|Europe:3|`18000..20000`|31262|95.4041%|2231|6.8085%|1090|1141|29058|28515|14592|267|2|10326463|
|Europe:all|`00000..20000`|111891|85.3661%|22995|17.5438%|10934|12063|88958|82072|15991|274|8|336659189|

`flags` is a 131072-element bitwise OR by physical PRG offset: 1 opcode, 2 operand, 4 data read, 8 indirect data read, 16 PPU source, 32 APU source, 64 vector. `ppu_destinations` is a parallel candidate mask (1 pattern, 2 nametable, 4 palette). The emulator matches values among recent reads, **not** full provenance: these bits can mark instructions and miss transformed assets. Do not equate PPU source counts with CHR bytes written, or APU counts with track size. Raw `observer.uploads` retains unmatched writes. `bank_hits` in the table above is summed over the 4 independent cold-boot runs (`campaign` + `attract` + `controls` + `2p`). Duplicate prefixes count again in frequencies, never in unique coverage. Cross-checking the merged 4-run traces against the assembled source confirms `0` authored data bytes executed as code; the `63` (USA) / `70` (Europe) bytes bearing both PRG code and PRG data-read flags arise from real PRG overlaps (including Bank 1's 32-byte `marble_frame_53`/`upload_pattern_1840` overlap at `$DD15`/`$DD0D`, Bank 2's `BIT`-skip entry points at `$BB97`/`$BBAD`, and Bank 3's 29-byte `ppu_block_01`/`audio_poll_request` RLE overlap at `$A2D0`/`$A2D9`; copied WRAM code at `$0700` executes in RAM, not PRG).

## Mapping method and ABI

PRG offset = `bank * $8000 + CPU - $8000`, exclusive end `$20000`; add 16 for an iNES file offset. No fixed bank or CHR ROM. Every 32 KiB bank maps to the entire CPU ROM window. The vectors at `$FFFA..FFFF` are little endian and repeated in every bank. `$FFF7` contains `JMP ($FFFC)`; that static reset redirect is not an observed indirect edge in these runs.

|Site (in every bank unless noted)|USA|Europe|
|---|---|---|
|Bank call / indirect dispatch|FF69 / FF84|FF80 / FFA1|
|Switch to callee → JSR / restore → RTS or reload Y|FF77 → FF7A / FF80 → FF83|FF8F → FF92 / FF9B → FF9E|
|NMI / IRQ / reset vector targets|FF9C / FFC3 / FFC4|FFA4 / FFCC / FFCD|
|Main NMI write → bank 0 JMP → handler|FFA3 → FFA6 → 850B|FFAB → FFAE → 8495|
|Short NMI write → bank 3 JSR → tick|FFB2 → FFB5 → A5AC|FFBA → FFBD → A5A6|
|Reset write → bank 0 JMP → initialization|FFC6 → FFC9 → 81FC|FFCF → FFD2 → 81FA|
|Copyright at end, inclusive|FFCC–FFF2|FFD5–FFF0|

On entry **A** is the export low byte and **Y** the bank. $10 was initialized to $80. Store A to $0F, push $00, preserve its bit 4, OR in Y, update $00 and write the mapper. The next instruction is fetched in the selected bank; it calls `JMP ($000F)`. A callee RTS rejoins the trampoline, which pops and restores the bank. EU uses `TAY; STA $8000,Y` and temporarily saves the returned Y in $0F. Don't assume A or the pointer survives. The EU short interrupt uses `$8003`; the USA uses `$8000`. Only EU has `$00..13` at the head of **all** banks. USA has `$00..07` only at the start of bank 0. Direct writes of $10 can change mirroring without changing bank, so a switch log is not a full mapper-write log.

### Export ABI

The expected 32 common slots exist. **Europe has a 33rd**, bank 1 `$802F` → `$FF00`, moving the boot score copy out of bank 0. Each cell gives slot → implementation within that bank. Callers are observed **transfer instruction sites**, not the shared indirect PC: the replay logged the preceding PC and the shadow bank on entering FF69/FF80 together with A and Y, and matched totals against the indirect edges. A dash means not observed. Roles summarize decoded operations, not speculative gameplay identities.



|Bank|USA slot → target|Europe slot → target|USA callers|EU callers|Target symbol / evidence|
|---|---|---|---|---|---|
|1|8000 → 806E|8014 → 8066|00:B267|00:B244|`probe_course_surface`: Use both grid coordinates / 8, index through ($AF), dispatch surface via ($28).|
|1|8003 → DD74|8017 → DD67|00:A3DB|00:A39D|`build_marble_patterns`: Choose player by frame, look up state and coordinates; clear or build $066F patterns.|
|1|8006 → 9EAF|801A → 9EA7|00:93A9|00:9335|`init_surface_lookup`: Copy $5D bytes to $0700; set $AF and $EA (EU $E8) pairs by course.|
|1|8009 → DDF3|801D → DDF8|00:9203|00:918E|`build_name_marble`: Force X and course to zero, enter coordinate-based pattern builder (name cursor).|
|1|800C → D055|8020 → D04D|00:BFE0, 00:EDFB|00:BFB5, 00:EDE4|`place_at_checkpoint`: Course plus $88,X selects coordinate tables, then recompute Z through surface probe.|
|1|800F → D04F|8023 → D047|00:EDE9|00:EDD4|`remap_checkpoint`: Replace $88,X through ($EA),Y (EU $E8); fall through into placement.|
|1|8012 → 8056|8026 → 804E|00:BADD|00:BAB4|`probe_surface_zero_z_frac`: Clear $E9 (EU $E7) and $03B8,X before surface probe.|
|1|8015 → DD35|8029 → DD2D|00:FCDA|00:FCDD|`upload_pattern_1840`: PPU $1840, pointer from table indexed by $05C9 (EU $05CA).|
|1|8018 → CB5F|802C → CB57|00:C1B3|00:C18A|`map_control_axes`: Transform $1E direction bits according to $41,X; return mask in $14.|
|2|8000 → 804B|8014 → 8054|00:93A2|00:932E|`init_course_pointers`: Copy 12-byte course row into $69..74; clear cursors and 16 flags.|
|2|8003 → 91E2|8017 → 91EB|00:999A|00:992C|`build_scroll_row`: Index by ($30:31+8)/8; decode into $0310; also handles OAM.|
|2|8006 → D2D4|801A → D2F7|00:BFA1|00:BF76|`read_actor_sequence`: Read via $06CF,X cursor; $FF escape redirects the cursor.|
|2|8009 → B2D7|801D → B2E0|00:9C48|00:9C23|`scan_scroll_events`: Compute visible row window, scan ($6F),Y with $D7 (EU $D5) and flag table.|
|2|800C → FEFA|8020 → FF1D|—|—|`unused_return`: Immediate RTS in both releases.|
|2|800F → AC50|8023 → AC59|—|—|`find_actor_27`: Scan eight $0408 slots for $27; special handling if found.|
|2|8012 → B6EC|8026 → B6F5|00:FC9A|00:FC8D|`upload_screen_resource`: Parallel tables select size, PPU destination and text/data source.|
|2|8015 → BB95|8029 → BBAB|00:F981|00:F973|`upload_chr_mode_zero`: Five-byte descriptor, $2D=0 via overlapping BIT.|
|2|8018 → BB98|802C → BBAE|00:F988|00:F97A|`upload_chr_mode_ff`: Same decoder, $2D=$FF; emits a zero plane.|
|2|801B → BB9B|802F → BBB1|00:F997|00:F990|`upload_chr_mode_one`: Same decoder, $2D=1.|
|2|801E → EFD3|8032 → EFF6|00:B6C0|00:B69D|`project_visible_actors`: Consume $0478 list; project X/Y, collect $0470, order visible slots.|
|2|8021 → F0C0|8035 → F0E3|00:9C5E|00:9C39|`draw_projected_actor`: Use $0440/0450, $0430/0438 to select drawing path and emit OAM.|
|3|8000 → 8CDC|8014 → 8CE5|00:FBE0, 02:B6E6|00:F981, 02:B6EF|`upload_ppu_block`: Descriptor pointer to $26:27; PPU writes via $2006/$2007.|
|3|8003 → AC37|8017 → AC40|00:9DDF|00:9DBA|`build_hud_digits`: Frame multiplex; convert timer and score digits into tile data.|
|3|8006 → AB9C|801A → ABA5|00:A24B|00:A22E|`build_overlay_graphics`: Select graphics using $48 and produce overlay tile data.|
|3|8009 → AA81|801D → AA8A|00:8342|00:8336|`convert_high_score`: Read $060C,X, index decimal table and build digit values.|
|3|800C → D87F|8020 → D888|00:937E|00:930A|`upload_course_patterns`: Seed $0760, select stream by $34, expand via $2006/7.|
|3|800F → A300|8023 → A309|00:F8FF|00:F8EB|`audio_init_track`: Index with $B1, set rate, loop over first four slots.|
|3|8012 → A5AC|8026 → A5A6|00:F906|00:F8F2|`audio_tick`: Service queued requests and sequence slots; also called directly in NMI.|
|3|8015 → A2D0|8029 → A2D9|—|—|`audio_poll_request`: Consume $D3 (EU $D1) + (frame & 3); dispatch to upper four slots.|
|3|8018 → 9BB0|802C → 9BB9|—|—|`copy_page_one_runs`: Read destination then nonzero bytes to $0100,X; zero terminates.|
|3|801B → 9D8D|802F → 9D96|—|—|`copy_animated_pattern`: Frame-selected 96 bytes to $0110; set $66:67.|
|3|801E → 8CA9|8032 → 8CB2|—|—|`convert_u8_digits`: Subtract hundreds, unpack decimal digits into $1C/$1D.|
|1|—|802F → FF00|—|00:8248|`seed_high_scores`: EU only: copy 90 bytes $FF0C to $060C descending.|

The indirect site in each target bank is the immediate dispatch caller. The table above instead identifies the earlier JSR/JMP in the originating bank (including nested calls from bank 2). The short NMI reaches the audio implementation directly, not through the export. For static-only examples see 00:9BEE / 9BC9 (bank 2 actor $27 search), 00:A85B / A83A (bank 3 page-one copy) and 00:F55F / F54B (digit conversion).

### Observed indirect transfers (historical 11-run Course 3 baseline)

The call-frequency, indirect-transfer, and bank-change counts below come from the earlier 11-run (50,700-frame, Course 3) baseline suite recorded alongside [memory-map.md](memory-map.md). Every cell lists **target CPU address × traversals** in the source bank. The indirect jump itself does not switch banks. No mismatched RTS edge was reported by the emulator in either union.

|Build|Source|Pointer|Targets × count|
|---|---|---|---|
|USA|00:852F|$0028|83E3×4170, 8407×1257, 840A×1280, 84B5×7080, 8546×576, 907C×1516, 926C×361, C51A×67, FE14×33791|
|USA|00:9A55|$0098|9A64×11336|
|USA|00:B286|$0028|B3A9×110, B3B4×601, B3CB×130, B3D6×35, E10A×90, E11A×109, E133×17, E13D×16, E147×262, E14F×542, E157×167, E16E×36, E176×315, E17E×193, E195×15001, E1B4×1974, E1CF×2875, E1EA×289|
|USA|00:B6CE|$0028|9F7A×96, 9FB3×352, A02E×1399, A137×297, A24E×4157, A36B×10, A370×6, A37A×1, B98F×256, B9B0×4, BA32×9565, BA36×9559, BA42×1632, BA5D×72, BA95×88, BB20×4, BB33×380, BC13×8061, BD7C×4594, BFCE×89, C012×648, C054×226, C0E9×4394, C120×22894, C172×3297, ED7C×14|
|USA|00:FE3E|$0028|FE66×4140, FEB8×739, FEC3×198, FED4×1194|
|USA|01:81D2|$0028|82C1×1035, 8306×36, 83D6×10, 83DB×56, 83E0×1, 83F4×31, 851D×35, 8522×25, 8526×33, 852E×1, 864D×10, 8668×6, 8672×72, 8678×342, 869C×66, 86A9×31, 86BA×428, 86C7×35, 8708×17, 8716×16, 8723×262, 872D×794, 8738×67, 873F×36, 8749×632, 8754×64, 875B×16898, 8761×1996, 8769×3119, 8775×380|
|USA|01:FF84|$000F|8000×26278, 8003×16928, 8006×17, 8009×1516, 800C×92, 800F×10, 8012×145, 8015×16928, 8018×17038|
|USA|02:FF84|$000F|8000×17, 8003×28772, 8006×235, 8009×13076, 8012×21163, 8015×192, 8018×225, 801B×85, 801E×26165, 8021×1632|
|USA|03:A6AE|$00B7|A685×77, A729×18, A732×31, A73C×99, A757×34, A76A×132, A796×551, A7BB×20, A817×23, A828×43|
|USA|03:FF84|$000F|8000×290, 8003×17052, 8006×4236, 8009×50, 800C×17, 800F×34, 8012×47981|
|Europe|00:84B9|$0028|837A×4400, 8390×1536, 8393×1280, 843F×6578, 84D0×576, 9004×1516, 91F7×363, C4F9×67, FE21×33826|
|Europe|00:9A1D|$0098|9A2C×11885|
|Europe|00:B263|$0028|B386×110, B391×597, B3A8×130, B3B3×35, E0E9×90, E0F9×177, E112×17, E11C×16, E126×262, E12E×399, E136×166, E14D×36, E155×278, E15D×193, E174×15086, E193×2068, E1AE×2838, E1C9×263|
|Europe|00:B6AB|$0028|9F55×96, 9F8E×352, A011×1399, A11A×297, A231×4161, B96C×256, B989×4, BA09×9567, BA0D×9561, BA19×1632, BA34×72, BA6C×88, BAF7×4, BB0A×380, BBE8×8024, BD51×4592, BFA3×90, BFE7×540, C02F×186, C0C4×4230, C0F7×23073, C149×3302, ED67×16|
|Europe|00:FE55|$0028|FE7C×4144, FEDA×739, FEEB×198, FEFC×1194|
|Europe|01:81CA|$0028|82B9×1068, 82FE×36, 83CE×10, 83D3×56, 83D8×1, 83EC×31, 8515×35, 851A×25, 851E×33, 8526×1, 8645×10, 8660×5, 866A×141, 8670×337, 8694×66, 86A1×31, 86B2×427, 86BF×35, 8700×17, 870E×16, 871B×262, 8725×548, 8730×67, 8737×36, 8741×529, 874C×64, 8753×17099, 8759×2093, 8761×3123, 876D×353|
|Europe|01:FFA1|$000F|8014×26296, 8017×16947, 801A×17, 801D×1516, 8020×94, 8023×12, 8026×145, 8029×16945, 802C×16995, 802F×11|
|Europe|02:FFA1|$000F|8014×17, 8017×28803, 801A×235, 801D×13093, 8026×16308, 8029×221, 802C×226, 802F×86, 8032×26196, 8035×1632|
|Europe|03:A6B7|$00B7|A68E×87, A732×22, A73B×35, A745×127, A760×52, A773×154, A79F×665, A7C4×20, A820×23, A831×43|
|Europe|03:FFA1|$000F|8014×302, 8017×17068, 801A×4240, 801D×50, 8020×17, 8023×34, 8026×50116|

### Observed bank changes (historical 11-run Course 3 baseline)

Addresses are store site → first instruction in the new mapping (from the 11-run, 50,700-frame baseline suite). Same-window writes do not necessarily generate edges.

|Build|Source|Destination × count|
|---|---|---|
|USA|00:FF77|01:FF7A×78952, 02:FF7A×91562, 03:FF7A×69615|
|USA|00:FFB2|03:FFB5×245|
|USA|01:FF80|00:FF83×78952|
|USA|02:FF77|03:FF7A×45|
|USA|02:FF80|00:FF83×91562|
|USA|02:FFB2|03:FFB5×123|
|USA|03:FF80|00:FF83×69615, 02:FF83×45|
|USA|03:FFBA|00:FFBD×245, 02:FFBD×123|
|Europe|00:FF8F|01:FF92×78978, 02:FF92×86817, 03:FF92×71781|
|Europe|00:FFBA|03:FFBD×268|
|Europe|01:FF9B|00:FF9E×78978|
|Europe|02:FF8F|03:FF92×46|
|Europe|02:FF9B|00:FF9E×86817|
|Europe|02:FFBA|03:FFBD×100|
|Europe|03:FF9B|00:FF9E×71781, 02:FF9E×46|
|Europe|03:FFC3|00:FFC6×268, 02:FFC6×100|

## Static reachability and extent interpretation

Recursive descent used the standard NMOS 6502 instruction matrix with banked PCs. Seeds: each vector in each bank, all export slots, duplicated call stubs, observed opcodes, JSR destinations, indirect destinations and post-switch PCs. Follow both conditional outcomes, local absolute jumps and calls plus fall-through, terminating at returns and indirect jumps. Decode additional handler words using the indexed loads before dispatch (see below). Do not follow known bank-changing stores into the source bank's NOPs. Reset and full NMI force bank 0, short NMI forces 3; for saved/dynamic bank switches consider all four copies of the continuation. Same-bank mirroring writes continue locally. Two constant-result branches end paths before inline data: USA 00:A18B and 01:8829 (EU A16E and 8821), following immediate $FF and $00 respectively. No unofficial opcode was needed. Extra static paths are candidates, not proof of playability.

`JMP $0700/$0728` in bank 1 targets code copied from PRG and patched at runtime. Resume descent at the patched returns CE36/CF5D (EU CE2E/CF55). Those RAM fetches are not PRG execution. There are intentional opcode/operand overlaps: bank 2 `$BB97/$BB9A` (EU `$BBAD/$BBB0`) use absolute BIT to skip `LDA #imm` entries. `$FFA9` can therefore show up as a data read. More significantly, real CHR descriptors extend into code: bank 1's last 64-byte `$1840` source begins at DD15 (EU DD0D), overlapping 32 bytes of the uploader. Bank 3's A0C7 (EU A0D0) compressed block spans $226 bytes, including 29 bytes of audio code. These are not disjoint masks. Preserve the bytes even if using symbolic instructions.

### Physical map by bank

- **0 — flow and simulation.** Title/menu, NMI selection by $03, input and race setup, actor movement, contacts, messages and rendering. Five parallel 211-byte arrays at C5F4/C6C7/C79A/C86D/C940 (EU −$21) specify destinations, sizes and sources. USA F4B2 loads a split pointer, takes four times the count, then F4C1 expands $00/$FF runs to $0110. Mode $08 transfers it through $2007. Another 23 pointers at EE1F (EU EE0A) use the same decoder for $50 output bytes. Palette transfer at FA83 (EU FA7C); split and scroll uploads near FCA0–FF40. No assumption that the large holes between code runs are all instructions.
- **1 — surface and procedural tiles.** The 6-word directories at 882B/8837 (EU 8823/882F) supply the indirect surface lists and checkpoint remaps. Bounds in 8050 (EU F8F8) are compared to the larger coordinate divided by eight. The $0700 copy is executable. DD35 (EU DD2D) consumes a 64-byte source selected via DF34 (EU DF39); DE58 (EU DE5D) indexes paired pattern inputs via DEFC (EU DF01). A cluster envelope below does not assert every intervening byte's token type.
- **2 — course rows, actors and graphics.** The six records at 8072 (EU 807B) are 12 bytes each, loaded into $69..74. Row and row-sprite pointer halves have distinct bases: count = high-table address minus low-table address. Attribute pointers are interleaved. The sprite payloads are tile/attribute/X triples terminated by zero (USA 9245). See also B7A8 (EU B7B1), six arrays spaced by $35 for the screen uploader; BC7B (EU BC91), five-byte CHR descriptors; F3BB (EU F3DE), indexed draw pointers. Bank 2 is not exclusively graphics.
- **3 — sound and bulk PPU streams.** The audio code is interleaved with data between A2D0 and A84F (EU A2D9–A858); its command dispatch is at A6AE / A6B7. Track setup points to A9F9 / AA02, 11 rows of four words (one zero row). Pointers into 8048–8CA8 and AA51–AA80 (EU +9) bound candidate sequence pools; they do not prove all bytes are notes. 8D23 (EU 8D2C) has 5-byte descriptors, including a zero slot. For a flagged high address the routine at 9B68 (EU 9B71) expands runs of $00/$FF to `count × 16` bytes; otherwise it copies that many raw bytes. The course stream pointer table D929 (EU D932) is separate. Its decoded units are nonzero tile index followed by 16 pattern bytes; a zero in index position returns via the stack discard at D906 (EU D90F). This gives physical input lengths below, including the terminating record marker and count. A static source may never be selected by the recorded inputs.



|Dispatch source table|USA|EU|Words inspected incl. holes|
|---|---|---|---|
|stack_ppu|00:8DA4|00:8D2E|12|
|nmi|00:8532|00:84BC|10|
|contact|00:B28A|00:B267|81|
|actor|00:B6D1|00:B6AE|45|
|overlay|00:9F56|00:9F31|18|
|split|00:FE42|00:FE58|18|
|surface|01:81D5|01:81CD|74|
|audio|03:A6B1|03:A6BA|16|
|course|00:A35F|—|6|

Nonzero PRG entries seed descent. The actor table is listed from ID 1 (the code indexes two bytes before it); the stack-PPU table includes a null word. Handler extent limits follow adjacent code/data and pointer validity, not an assertion that all selectors can occur. The USA course table's extra dispatch at 00:9310 has no corresponding observed PAL call.

|ROM/course ID|Bank 1 surface list × words|Bank 2 row low/high × count|Attr|Sprite low/high × count|Events|Bank 3 pattern start + bytes|Decoded tiles|
|---|---|---|---|---|---|---|---|
|USA/0|8843 × 75|A1AB/A1FC × 81|AA35|AAFD/AB51 × 84|B4C3|FF15 + 2|0|
|USA/1|95C1 × 128|C1C1/C267 × 166|CF0A|B183/B22D × 170|B4E2|F460 + 2743|181|
|USA/2|C4C2 × 106|D2F2/D37B × 137|DF7E|E019/E0A5 × 140|B5A3|E5CA + 3734|238|
|USA/3|EFD6 × 111|E1E4/E261 × 125|ED70|EE0E/EE8E × 128|B5F0|AFE0 + 3076|208|
|USA/4|A55B × 123|80BA/8148 × 142|8ECE|8FFC/908C × 144|B651|BC94 + 3350|233|
|USA/5|B496 × 104|9459/94C5 × 108|9EB3|9F89/9FF9 × 112|B6B9|D935 + 3221|231|
|Europe/0|883B × 75|A1B4/A205 × 81|AA3E|AB06/AB5A × 84|B4CC|FF1E + 2|0|
|Europe/1|95B9 × 128|C1E4/C28A × 166|CF2D|B18C/B236 × 170|B4EB|F469 + 2743|181|
|Europe/2|C4BA × 106|D315/D39E × 137|DFA1|E03C/E0C8 × 140|B5AC|E5D3 + 3734|238|
|Europe/3|EFDB × 111|E207/E284 × 125|ED93|EE31/EEB1 × 128|B5F9|AFE9 + 3076|208|
|Europe/4|A553 × 123|80C3/8151 × 142|8ED7|9005/9095 × 144|B65A|BC9D + 3350|233|
|Europe/5|B48E × 104|9462/94CE × 108|9EBC|9F92/A002 × 112|B6C2|D93E + 3221|231|

### Symbol index and evidence boundary

The TSVs name **entry PCs**: JSR destinations, handlers, veneers, export targets, vector stubs and selected major tail entries. They are not counts of disjoint functions. Multiple entries may share tails; shared stubs count once per physical bank. The preliminary 11-run survey below tracked `460` (USA) / `462` (Europe) entries with `289` provisional address-numbered placeholders; the current reconstructed symbol tables contain **`508` (USA) / `509` (Europe) distinct routine entry PCs** (`506` / `507` routine bodies plus the two overlapping `BIT`-skip entry aliases in `src/bank2/chr_upload.s`; see [names.md](names.md)) with **`0` neutral placeholders**.

|Historical 11-run survey|Entries|Descriptive|Neutral|Entries by bank|Unique observed JSR targets|Indirect edges|Bank edges|
|---|---|---|---|---|---|---|---|
|USA|460|171|289|281 / 92 / 34 / 53|154|124|12|
|Europe|462|173|289|280 / 94 / 34 / 54|159|122|12|

## Complete physical extent ledger

Each token is **class + inclusive hexadecimal PRG offset + `:` + decimal byte count**. Add the count for the exclusive end. Every byte appears once, including unknowns. Adjacent runs of one class are coalesced within a bank. Code takes priority over overlapping reads. This is a conservative working classification, not a claim that every table boundary or unplayed stage is proven. Read `flags` separately for observed execution or candidate device provenance at any byte.

|Class|Meaning|
|---|---|
|C / E / K / J|Reachable PRG instructions (including shared tail), export JMP, copied RAM code template, static indirect reset redirect|
|B / V / N / S / F|Bus table, hardware vector words, non-target NOP slots, inline text, apparent $FF fill. Short in-band runs of $FF are not automatically padding.|
|T / H|Typed tables including dispatch words and graphics descriptors / initial score records|
|G|Pattern inputs bounded by source descriptors, run decoding, or fixed-size indexed reads; includes glyph strings in bank 2. Not all are raw tile bytes.|
|L|Bank 1 surface pointer words and local payload envelopes (first local target through first three bytes of last local target; shared references need not be local)|
|R|Bank 2 course data envelopes between row payload, attribute and event boundaries; sprite lists traced to zero terminators. Internal sharing and unused gaps possible.|
|O|Bank 2 candidate drawing data between lowest draw pointer and next code|
|A / M|Read / remaining candidate bytes within the early music sequence pool; M also includes the short AA51/AA5A pool|
|D|Other observed PRG data reads, possibly incidental. Not proof of a stand-alone table.|
|?|No class assigned beyond the raw trace; possible data, code missed by descent or fill. Do not turn into named assets without more evidence.|

Counts are decimal. Static code below is C+E+J+K (includes the RAM template; excludes skipped NOP slots). The observed-code column above is the separate runtime measure.

|Build:bank|Static code|Static %|Unresolved ?|? %|Class counts|
|---|---|---|---|---|---|
|USA:0|16482|50.2991%|4023|12.2772%|?=4023 B=8 C=16479 D=1361 F=23 G=9174 H=90 J=3 N=3 S=99 T=1499 V=6|
|USA:1|3422|10.4431%|10684|32.6050%|?=10684 C=3299 D=3655 E=27 F=125 G=2240 J=3 K=93 L=11688 N=9 S=99 T=840 V=6|
|USA:2|3914|11.9446%|1090|3.3264%|?=1090 C=3875 D=630 E=36 F=29 G=1170 J=3 N=9 O=1997 R=19596 S=99 T=4228 V=6|
|USA:3|2428|7.4097%|669|2.0416%|?=669 A=941 C=2392 D=398 E=33 F=86 G=25549 J=3 M=2276 N=6 S=99 T=310 V=6|
|Europe:0|16613|50.6989%|4019|12.2650%|?=4019 B=20 C=16610 D=1368 F=22 G=9174 J=3 N=3 S=56 T=1487 V=6|
|Europe:1|3460|10.5591%|10685|32.6080%|?=10685 B=20 C=3334 D=3648 E=30 F=26 G=2240 H=90 J=3 K=93 L=11688 N=9 S=56 T=840 V=6|
|Europe:2|3920|11.9629%|1098|3.3508%|?=1098 B=20 C=3881 D=636 E=36 F=19 G=1178 J=3 N=9 O=1997 R=19596 S=56 T=4233 V=6|
|Europe:3|2435|7.4310%|675|2.0599%|?=675 A=1094 B=20 C=2399 D=392 E=33 F=102 G=25549 J=3 M=2123 N=6 S=56 T=310 V=6|

### USA bank 0 — 00000..08000

```text
B00000:8 S00008:39 C0002F:663 ?002C6:2 C002C8:148 H0035C:90 C003B6:380 T00532:20 C00546:61 G00583:1171
C00A16:177 ?00AC7:1 D00AC8:1 ?00AC9:1 D00ACA:1 ?00ACB:1 D00ACC:1 ?00ACD:1 D00ACE:2 C00AD0:148 D00B64:1
?00B65:3 D00B68:1 ?00B69:3 D00B6C:1 ?00B6D:3 D00B70:1 ?00B71:3 C00B74:128 ?00BF4:6 C00BFA:38 ?00C20:130
C00CA2:195 ?00D65:2 C00D67:61 T00DA4:24 D00DBC:6 ?00DC2:95 D00E21:6 ?00E27:95 D00E86:6 ?00E8C:95 D00EEB:6
?00EF1:95 D00F50:6 ?00F56:95 D00FB5:6 ?00FBB:95 C0101A:496 D0120A:29 ?01227:6 D0122D:1 ?0122E:6 D01234:1
?01235:6 D0123B:1 ?0123C:5 D01241:13 ?0124E:16 C0125E:631 D014D5:3 ?014D8:17 C014E9:79 D01538:3 ?0153B:3
D0153E:3 ?01541:3 C01544:47 D01573:6 ?01579:10 D01583:2 ?01585:6 D0158B:2 ?0158D:2 D0158F:6 ?01595:2
D01597:76 ?015E3:55 D0161A:113 ?0168B:84 D016DF:55 ?01716:85 D0176B:185 ?01824:186 D018DE:3 ?018E1:5
D018E6:1 ?018E7:3 D018EA:1 ?018EB:1 D018EC:3 ?018EF:19 D01902:3 ?01905:5 D0190A:1 ?0190B:3 D0190E:1
?0190F:1 D01910:3 ?01913:55 D0194A:3 ?0194D:5 D01952:1 ?01953:3 D01956:1 ?01957:1 D01958:3 ?0195B:1
D0195C:3 ?0195F:5 D01964:1 ?01965:3 D01968:1 ?01969:1 D0196A:3 ?0196D:1 D0196E:3 ?01971:5 D01976:1
?01977:3 D0197A:1 ?0197B:1 D0197C:3 ?0197F:1 D01980:3 ?01983:5 D01988:1 ?01989:3 D0198C:1 ?0198D:1
D0198E:3 ?01991:1 D01992:4 C01996:1014 D01D8C:27 ?01DA7:1 D01DA8:6 ?01DAE:3 D01DB1:11 ?01DBC:3 D01DBF:11
?01DCA:3 D01DCD:7 C01DD4:14 D01DE2:94 C01E40:165 D01EE5:3 ?01EE8:3 D01EEB:3 ?01EEE:3 D01EF1:2 ?01EF3:1
D01EF4:8 ?01EFC:1 D01EFD:1 ?01EFE:32 D01F1E:1 ?01F1F:1 D01F20:1 ?01F21:2 D01F23:2 ?01F25:1 D01F26:1
?01F27:1 D01F28:1 ?01F29:28 C01F45:17 T01F56:36 C01F7A:386 ?020FC:6 C02102:45 D0212F:3 ?02132:1 D02133:1
?02134:1 D02135:1 ?02136:1 C02137:86 ?0218D:2 D0218F:1 ?02190:3 D02193:1 ?02194:1 D02195:3 ?02198:7
D0219F:2 ?021A1:6 D021A7:2 ?021A9:2 D021AB:6 ?021B1:2 C021B3:379 D0232E:3 ?02331:3 C02334:43 T0235F:12
C0236B:106 ?023D5:2 C023D7:7 ?023DE:8 D023E6:240 ?024D6:713 C0279F:48 D027CF:6 C027D5:421 ?0297A:50
G029AC:1271 C02EA3:188 ?02F5F:48 D02F8F:1 ?02F90:1 D02F91:1 ?02F92:13 D02F9F:8 C02FA7:739 T0328A:162
C0332C:45 ?03359:8 C03361:880 T036D1:90 C0372B:62 ?03769:10 C03773:122 ?037ED:44 C03819:108 ?03885:6
C0388B:219 ?03966:24 C0397E:195 ?03A41:1 C03A42:634 ?03CBC:4 D03CC0:3 ?03CC3:5 C03CC8:47 D03CF7:2 ?03CF9:1
D03CFA:1 ?03CFB:2 C03CFD:122 ?03D77:5 C03D7C:88 ?03DD4:96 C03E34:241 ?03F25:12 C03F31:282 D0404B:7
?04052:2 C04054:67 D04097:4 ?0409B:25 C040B4:101 ?04119:1 C0411A:1224 T045E2:1073 G04A13:3733 C058A8:229
D0598D:8 ?05995:1 D05996:2 ?05998:2 D0599A:3 ?0599D:1 D0599E:2 ?059A0:2 D059A2:3 ?059A5:1 D059A6:2
?059A8:2 D059AA:3 ?059AD:1 D059AE:2 ?059B0:2 D059B2:42 ?059DC:1 D059DD:39 ?05A04:1 G05A05:200 C05ACD:128
D05B4D:4 C05B51:495 ?05D40:4 G05D44:950 C060FA:552 ?06322:65 C06363:79 ?063B2:1060 G067D6:324 C0691A:181
?069CF:30 C069ED:187 ?06AA8:18 C06ABA:53 ?06AEF:8 C06AF7:38 ?06B1D:4 C06B21:260 ?06C25:12 C06C31:57
?06C6A:20 C06C7E:123 ?06CF9:46 C06D27:248 T06E1F:46 G06E4D:1006 ?0723B:21 G07250:519 C07457:412 ?075F3:22
C07609:387 ?0778C:4 C07790:134 ?07816:2 D07818:16 C07828:139 ?078B3:1 D078B4:1 ?078B5:4 D078B9:16
?078C9:48 C078F9:16 D07909:8 C07911:179 D079C4:2 C079C6:220 D07AA2:3 ?07AA5:3 D07AA8:3 ?07AAB:3 D07AAE:3
?07AB1:3 D07AB4:72 ?07AFC:72 D07B44:56 C07B7C:201 ?07C45:4 C07C49:84 F07C9D:3 C07CA0:417 ?07E41:1
T07E42:36 C07E66:243 F07F59:16 C07F69:30 S07F87:21 C07F9C:25 N07FB5:3 ?07FB8:5 C07FBD:15 S07FCC:39
F07FF3:4 J07FF7:3 V07FFA:6
```

### USA bank 1 — 08000..10000

```text
E08000:27 S0801B:39 D08042:14 T08050:6 C08056:383 T081D5:148 C08269:52 ?0829D:8 C082A5:66 ?082E7:16
C082F7:31 ?08316:192 C083D6:41 T083FF:256 C084FF:78 T0854D:256 C0864D:14 ?0865B:4 D0865F:1 ?08660:3
C08663:456 T0882B:24 L08843:1803 D08F4E:13 ?08F5B:3 D08F5E:2 ?08F60:4 D08F64:1 ?08F65:1 D08F66:1 ?08F67:4
D08F6B:1 ?08F6C:3 D08F6F:1 ?08F70:2 D08F72:2 ?08F74:1 D08F75:1 ?08F76:1 D08F77:1 ?08F78:14 D08F86:1
?08F87:3 D08F8A:1 ?08F8B:14 D08F99:12 ?08FA5:3 D08FA8:2 ?08FAA:4 D08FAE:1 ?08FAF:1 D08FB0:1 ?08FB1:4
D08FB5:1 ?08FB6:3 D08FB9:1 ?08FBA:2 D08FBC:2 ?08FBE:1 D08FBF:1 ?08FC0:1 D08FC1:1 ?08FC2:14 D08FD0:1
?08FD1:3 D08FD4:1 ?08FD5:14 D08FE3:10 ?08FED:4 D08FF1:5 ?08FF6:2 D08FF8:1 ?08FF9:1 D08FFA:3 ?08FFD:1
D08FFE:3 ?09001:12 D0900D:2 ?0900F:3 D09012:3 ?09015:9 D0901E:1 ?0901F:14 D0902D:10 ?09037:4 D0903B:5
?09040:2 D09042:1 ?09043:1 D09044:3 ?09047:1 D09048:3 ?0904B:12 D09057:2 ?09059:3 D0905C:3 ?0905F:9
D09068:1 ?09069:15 D09078:21 ?0908D:3 D09090:1 ?09091:9 D0909A:21 ?090AF:3 D090B2:1 ?090B3:8 D090BB:8
?090C3:1 D090C4:2 ?090C6:1 D090C7:8 ?090CF:1 D090D0:16 ?090E0:1 D090E1:2 ?090E3:1 D090E4:5 ?090E9:1
D090EA:2 ?090EC:1 D090ED:7 ?090F4:30 D09112:8 ?0911A:1 D0911B:5 ?09120:1 D09121:2 ?09123:1 D09124:2
?09126:1 D09127:2 ?09129:1 D0912A:2 ?0912C:1 D0912D:2 ?0912F:1 D09130:2 ?09132:1 D09133:2 ?09135:1
D09136:10 ?09140:1 D09141:3 ?09144:1 D09145:2 ?09147:1 D09148:2 ?0914A:1 D0914B:2 ?0914D:1 D0914E:2
?09150:1 D09151:2 ?09153:1 D09154:2 ?09156:1 D09157:2 ?09159:1 D0915A:2 ?0915C:1 D0915D:2 ?0915F:1
D09160:10 ?0916A:1 D0916B:6 ?09171:1 D09172:2 ?09174:1 D09175:2 ?09177:1 D09178:2 ?0917A:1 D0917B:2
?0917D:1 D0917E:2 ?09180:1 D09181:2 ?09183:1 D09184:2 ?09186:1 D09187:2 ?09189:1 D0918A:13 ?09197:1
D09198:6 ?0919E:1 D0919F:2 ?091A1:1 D091A2:2 ?091A4:1 D091A5:8 ?091AD:1 D091AE:2 ?091B0:1 D091B1:2
?091B3:1 D091B4:2 ?091B6:1 D091B7:16 ?091C7:1 D091C8:2 ?091CA:1 D091CB:5 ?091D0:1 D091D1:2 ?091D3:1
D091D4:2 ?091D6:1 D091D7:2 ?091D9:1 D091DA:16 ?091EA:1 D091EB:12 ?091F7:1 D091F8:2 ?091FA:1 D091FB:2
?091FD:1 D091FE:19 ?09211:1 D09212:15 ?09221:1 D09222:2 ?09224:1 D09225:2 ?09227:1 D09228:19 ?0923B:1
D0923C:18 ?0924E:1 D0924F:2 ?09251:1 D09252:2 ?09254:1 D09255:2 ?09257:1 D09258:2 ?0925A:1 D0925B:16
?0926B:1 D0926C:7 ?09273:1 D09274:11 ?0927F:1 D09280:2 ?09282:1 D09283:2 ?09285:1 D09286:2 ?09288:1
D09289:2 ?0928B:1 D0928C:2 ?0928E:1 D0928F:16 ?0929F:1 D092A0:7 ?092A7:1 D092A8:8 ?092B0:1 D092B1:2
?092B3:1 D092B4:2 ?092B6:1 D092B7:2 ?092B9:1 D092BA:2 ?092BC:1 D092BD:17 ?092CE:1 D092CF:3 ?092D2:1
D092D3:3 ?092D6:1 D092D7:8 ?092DF:1 D092E0:2 ?092E2:1 D092E3:2 ?092E5:1 D092E6:2 ?092E8:1 D092E9:5
?092EE:1 D092EF:17 ?09300:1 D09301:3 ?09304:1 D09305:15 ?09314:1 D09315:2 ?09317:1 D09318:2 ?0931A:1
D0931B:5 ?09320:1 D09321:16 ?09331:1 D09332:3 ?09335:1 D09336:15 ?09345:1 D09346:2 ?09348:1 D09349:8
?09351:1 D09352:14 ?09360:1 D09361:3 ?09364:1 D09365:11 ?09370:1 D09371:11 ?0937C:1 D0937D:11 ?09388:1
D09389:6 ?0938F:1 D09390:2 ?09392:1 D09393:23 ?093AA:1 D093AB:16 ?093BB:1 D093BC:3 ?093BF:1 D093C0:2
?093C2:1 D093C3:17 ?093D4:1 D093D5:16 ?093E5:1 D093E6:2 ?093E8:1 D093E9:23 ?09400:1 D09401:16 ?09411:1
D09412:2 ?09414:1 D09415:14 ?09423:1 D09424:5 ?09429:1 D0942A:16 ?0943A:1 D0943B:2 ?0943D:1 D0943E:11
?09449:1 D0944A:2 ?0944C:1 D0944D:5 ?09452:1 D09453:2 ?09455:3 D09458:11 ?09463:1 D09464:14 ?09472:1
D09473:5 ?09478:1 D09479:2 ?0947B:3 D0947E:8 ?09486:1 D09487:21 ?0949C:1 D0949D:2 ?0949F:3 D094A2:8
?094AA:1 D094AB:10 ?094B5:1 D094B6:5 ?094BB:1 D094BC:12 ?094C8:1 D094C9:10 ?094D3:1 D094D4:3 ?094D7:1
D094D8:25 ?094F1:1 D094F2:8 ?094FA:1 D094FB:2 ?094FD:1 D094FE:3 ?09501:1 D09502:10 ?0950C:1 D0950D:21
?09522:1 D09523:2 ?09525:1 D09526:3 ?09529:1 D0952A:2 ?0952C:1 D0952D:3 ?09530:1 D09531:8 ?09539:1
D0953A:8 ?09542:1 D09543:5 ?09548:1 D09549:2 ?0954B:1 D0954C:5 ?09551:1 D09552:3 ?09555:1 D09556:14
?09564:1 D09565:4 ?09569:1 D0956A:8 ?09572:1 D09573:5 ?09578:1 D09579:3 ?0957C:1 D0957D:11 ?09588:1
D09589:4 ?0958D:1 D0958E:8 ?09596:1 D09597:9 ?095A0:1 D095A1:5 ?095A6:1 D095A7:4 ?095AB:1 D095AC:5
?095B1:1 D095B2:6 ?095B8:1 D095B9:5 ?095BE:1 D095BF:2 L095C1:2279 ?09EA8:7 C09EAF:69 D09EF4:6 ?09EFA:6
D09F00:6 ?09F06:6 C09F0C:37 T09F31:42 ?09F5B:1536 L0A55B:2098 ?0AD8D:1801 L0B496:2001 ?0BC67:19 D0BC7A:1
?0BC7B:1 D0BC7C:1 ?0BC7D:1 D0BC7E:3 ?0BC81:1 D0BC82:2 ?0BC84:1 D0BC85:1 ?0BC86:3 D0BC89:1 ?0BC8A:5
D0BC8F:8 ?0BC97:25 D0BCB0:1 ?0BCB1:27 D0BCCC:2 ?0BCCE:1 D0BCCF:3 ?0BCD2:36 D0BCF6:1 ?0BCF7:7 D0BCFE:7
?0BD05:1 D0BD06:1 ?0BD07:3 D0BD0A:2 ?0BD0C:110 D0BD7A:1 ?0BD7B:1 D0BD7C:1 ?0BD7D:1 D0BD7E:3 ?0BD81:1
D0BD82:2 ?0BD84:1 D0BD85:1 ?0BD86:3 D0BD89:1 ?0BD8A:5 D0BD8F:8 ?0BD97:25 D0BDB0:1 ?0BDB1:27 D0BDCC:2
?0BDCE:1 D0BDCF:3 ?0BDD2:36 D0BDF6:1 ?0BDF7:7 D0BDFE:7 ?0BE05:1 D0BE06:1 ?0BE07:3 D0BE0A:2 ?0BE0C:156
C0BEA8:319 D0BFE7:5 ?0BFEC:18 D0BFFE:10 ?0C008:19 D0C01B:10 ?0C025:25 D0C03E:10 ?0C048:21 D0C05D:10
?0C067:24 D0C07F:14 ?0C08D:26 D0C0A7:2 ?0C0A9:1 D0C0AA:2 ?0C0AC:1 D0C0AD:11 ?0C0B8:29 D0C0D5:2 ?0C0D7:1
D0C0D8:11 ?0C0E3:34 D0C105:2 ?0C107:1 D0C108:12 ?0C114:34 D0C136:2 ?0C138:1 D0C139:12 ?0C145:36 D0C169:2
?0C16B:1 D0C16C:12 ?0C178:39 D0C19F:2 ?0C1A1:1 D0C1A2:8 ?0C1AA:44 D0C1D6:2 ?0C1D8:1 D0C1D9:4 ?0C1DD:43
D0C208:2 ?0C20A:1 D0C20B:4 ?0C20F:34 D0C231:2 ?0C233:1 D0C234:4 ?0C238:31 D0C257:2 ?0C259:1 D0C25A:3
?0C25D:34 D0C27F:2 ?0C281:1 D0C282:3 ?0C285:573 L0C4C2:1689 ?0CB5B:4 C0CB5F:78 K0CBAD:93 D0CC0A:4
C0CC0E:1209 ?0D0C7:2 D0D0C9:3 ?0D0CC:3 D0D0CF:1 ?0D0D0:2 D0D0D2:2 ?0D0D4:1 D0D0D5:3 ?0D0D8:1 D0D0D9:1
?0D0DA:3 D0D0DD:6 ?0D0E3:12 D0D0EF:1 ?0D0F0:1 D0D0F1:1 ?0D0F2:5 D0D0F7:1 ?0D0F8:2 D0D0FA:1 ?0D0FB:9
D0D104:3 ?0D107:2 D0D109:1 ?0D10A:8 D0D112:1 ?0D113:1 D0D114:1 ?0D115:8 D0D11D:2 ?0D11F:3 D0D122:1
?0D123:217 D0D1FC:1 ?0D1FD:2 D0D1FF:2 ?0D201:1 D0D202:3 ?0D205:1 D0D206:1 ?0D207:3 D0D20A:6 ?0D210:12
D0D21C:1 ?0D21D:1 D0D21E:1 ?0D21F:5 D0D224:1 ?0D225:2 D0D227:1 ?0D228:9 D0D231:3 ?0D234:2 D0D236:1
?0D237:8 D0D23F:1 ?0D240:1 D0D241:1 ?0D242:8 D0D24A:2 ?0D24C:3 D0D24F:1 ?0D250:217 D0D329:1 ?0D32A:3
D0D32D:1 ?0D32E:3 D0D331:1 ?0D332:5 D0D337:5 ?0D33C:15 D0D34B:1 ?0D34C:5 D0D351:1 ?0D352:260 C0D456:19
D0D469:81 ?0D4BA:111 D0D529:81 ?0D57A:111 D0D5E9:14 ?0D5F7:1 D0D5F8:19 ?0D60B:1 D0D60C:2 ?0D60E:1 D0D60F:2
?0D611:1 D0D612:19 ?0D625:1 D0D626:2 ?0D628:1 D0D629:2 ?0D62B:1 D0D62C:19 ?0D63F:1 D0D640:2 ?0D642:1
D0D643:2 ?0D645:1 D0D646:16 ?0D656:1 D0D657:2 ?0D659:1 D0D65A:2 ?0D65C:1 D0D65D:16 ?0D66D:1 D0D66E:2
?0D670:1 D0D671:2 ?0D673:1 D0D674:19 ?0D687:1 D0D688:2 ?0D68A:1 D0D68B:2 ?0D68D:1 D0D68E:16 ?0D69E:1
D0D69F:2 ?0D6A1:1 D0D6A2:2 ?0D6A4:1 D0D6A5:2 ?0D6A7:1 D0D6A8:13 ?0D6B5:1 D0D6B6:2 ?0D6B8:1 D0D6B9:2
?0D6BB:1 D0D6BC:13 ?0D6C9:1 D0D6CA:2 ?0D6CC:1 D0D6CD:20 ?0D6E1:1 D0D6E2:2 ?0D6E4:1 D0D6E5:23 ?0D6FC:1
D0D6FD:2 ?0D6FF:1 D0D700:2 ?0D702:1 D0D703:22 ?0D719:1 D0D71A:2 ?0D71C:1 D0D71D:2 ?0D71F:1 D0D720:11
?0D72B:1 D0D72C:8 ?0D734:1 D0D735:2 ?0D737:1 D0D738:11 ?0D743:1 D0D744:3 ?0D747:1 D0D748:8 ?0D750:1
D0D751:2 ?0D753:1 D0D754:13 ?0D761:1 D0D762:2 ?0D764:1 D0D765:2 ?0D767:1 D0D768:13 ?0D775:1 D0D776:2
?0D778:1 D0D779:137 ?0D802:1 D0D803:23 ?0D81A:1 D0D81B:6 ?0D821:1 D0D822:6 ?0D828:2 D0D82A:14 ?0D838:1
D0D839:4 ?0D83D:11 D0D848:14 ?0D856:1 D0D857:2 ?0D859:1 D0D85A:2 ?0D85C:1 D0D85D:10 ?0D867:1 D0D868:2
?0D86A:1 D0D86B:2 ?0D86D:1 D0D86E:2 ?0D870:1 D0D871:2 ?0D873:1 D0D874:10 ?0D87E:1 D0D87F:2 ?0D881:1
D0D882:2 ?0D884:1 D0D885:2 ?0D887:1 D0D888:2 ?0D88A:1 D0D88B:2 ?0D88D:1 D0D88E:10 ?0D898:1 D0D899:2
?0D89B:1 D0D89C:2 ?0D89E:1 D0D89F:2 ?0D8A1:12 D0D8AD:8 ?0D8B5:1 D0D8B6:2 ?0D8B8:1 D0D8B9:2 ?0D8BB:12
D0D8C7:8 ?0D8CF:1 D0D8D0:2 ?0D8D2:1 D0D8D3:2 ?0D8D5:9 D0D8DE:8 ?0D8E6:1 D0D8E7:2 ?0D8E9:3 D0D8EC:10
?0D8F6:1 D0D8F7:1 ?0D8F8:2 D0D8FA:6 ?0D900:1 D0D901:10 ?0D90B:1 D0D90C:4 ?0D910:7 D0D917:1 ?0D918:6
D0D91E:4 ?0D922:1 D0D923:6 ?0D929:1 D0D92A:2 ?0D92C:15 D0D93B:1 ?0D93C:21 D0D951:10 ?0D95B:1 D0D95C:1
?0D95D:2 D0D95F:6 ?0D965:1 D0D966:10 ?0D970:1 D0D971:4 ?0D975:7 D0D97C:1 ?0D97D:6 D0D983:4 ?0D987:1
D0D988:6 ?0D98E:1 D0D98F:2 ?0D991:15 D0D9A0:1 ?0D9A1:21 D0D9B6:46 ?0D9E4:2 D0D9E6:14 ?0D9F4:10 D0D9FE:7
?0DA05:15 D0DA14:30 ?0DA32:2 D0DA34:5 ?0DA39:2 D0DA3B:7 ?0DA42:8 D0DA4A:5 ?0DA4F:3 D0DA52:6 ?0DA58:1
D0DA59:6 ?0DA5F:1 D0DA60:7 ?0DA67:1 D0DA68:29 ?0DA85:7 D0DA8C:3 ?0DA8F:4 D0DA93:3 ?0DA96:3 D0DA99:3
?0DA9C:4 D0DAA0:6 ?0DAA6:71 D0DAED:6 ?0DAF3:74 D0DB3D:12 ?0DB49:2 D0DB4B:5 ?0DB50:1 D0DB51:6 ?0DB57:1
D0DB58:6 ?0DB5E:6 D0DB64:6 ?0DB6A:3 D0DB6D:4 ?0DB71:2 D0DB73:6 ?0DB79:6 D0DB7F:3 ?0DB82:6 D0DB88:6
?0DB8E:13 D0DB9B:6 ?0DBA1:1 D0DBA2:6 ?0DBA8:116 D0DC1C:3 ?0DC1F:145 D0DCB0:39 ?0DCD7:3 D0DCDA:2 ?0DCDC:1
D0DCDD:3 ?0DCE0:2 D0DCE2:4 ?0DCE6:1 D0DCE7:6 ?0DCED:1 D0DCEE:2 ?0DCF0:14 D0DCFE:2 ?0DD00:20 D0DD14:1
G0DD15:32 C0DD35:54 D0DD6B:8 C0DD73:329 G0DEBC:64 T0DEFC:108 G0DF68:32 D0DF88:64 G0DFC8:32 D0DFE8:64
G0E028:32 D0E048:64 G0E088:32 D0E0A8:64 G0E0E8:576 D0E328:32 G0E348:64 ?0E388:32 G0E3A8:64 ?0E3E8:32
G0E408:64 ?0E448:32 G0E468:1248 D0E948:118 ?0E9BE:1 D0E9BF:56 ?0E9F7:1 D0E9F8:48 ?0EA28:984 D0EE00:8
?0EE08:462 L0EFD6:222 ?0F0B4:2 L0F0B6:1596 ?0F6F2:6 F0F6F8:16 D0F708:72 ?0F750:8 D0F758:48 ?0F788:1
D0F789:7 ?0F790:1 D0F791:7 ?0F798:8 D0F7A0:40 ?0F7C8:32 D0F7E8:32 ?0F808:5 D0F80D:3 ?0F810:16 D0F820:3
?0F823:13 D0F830:16 ?0F840:88 D0F898:7 ?0F89F:97 D0F900:8 ?0F908:7 D0F90F:1 ?0F910:15 D0F91F:1 ?0F920:31
D0F93F:1 ?0F940:63 D0F97F:2 ?0F981:63 D0F9C0:1 ?0F9C1:31 D0F9E0:1 ?0F9E1:15 D0F9F0:1 ?0F9F1:7 D0F9F8:1
?0F9F9:3 D0F9FC:1 ?0F9FD:1 D0F9FE:10 ?0FA08:7 D0FA0F:1 ?0FA10:15 D0FA1F:1 ?0FA20:31 D0FA3F:1 ?0FA40:63
D0FA7F:2 ?0FA81:63 D0FAC0:1 ?0FAC1:31 D0FAE0:1 ?0FAE1:15 D0FAF0:1 ?0FAF1:7 D0FAF8:1 ?0FAF9:3 D0FAFC:1
?0FAFD:1 D0FAFE:10 ?0FB08:7 D0FB0F:1 ?0FB10:15 D0FB1F:1 ?0FB20:31 D0FB3F:1 ?0FB40:63 D0FB7F:2 ?0FB81:63
D0FBC0:1 ?0FBC1:31 D0FBE0:1 ?0FBE1:15 D0FBF0:1 ?0FBF1:7 D0FBF8:1 ?0FBF9:3 D0FBFC:1 ?0FBFD:1 D0FBFE:10
?0FC08:7 D0FC0F:1 ?0FC10:15 D0FC1F:1 ?0FC20:31 D0FC3F:1 ?0FC40:63 D0FC7F:2 ?0FC81:63 D0FCC0:1 ?0FCC1:31
D0FCE0:1 ?0FCE1:15 D0FCF0:1 ?0FCF1:7 D0FCF8:1 ?0FCF9:3 D0FCFC:1 ?0FCFD:1 D0FCFE:10 ?0FD08:7 D0FD0F:1
?0FD10:15 D0FD1F:1 ?0FD20:31 D0FD3F:1 ?0FD40:63 D0FD7F:2 ?0FD81:63 D0FDC0:1 ?0FDC1:31 D0FDE0:1 ?0FDE1:15
D0FDF0:1 ?0FDF1:7 D0FDF8:1 ?0FDF9:3 D0FDFC:1 ?0FDFD:1 D0FDFE:10 ?0FE08:7 D0FE0F:1 ?0FE10:15 D0FE1F:1
?0FE20:31 D0FE3F:1 ?0FE40:63 D0FE7F:2 ?0FE81:63 D0FEC0:1 ?0FEC1:31 D0FEE0:1 ?0FEE1:15 D0FEF0:1 ?0FEF1:7
D0FEF8:1 ?0FEF9:3 D0FEFC:1 ?0FEFD:1 D0FEFE:2 F0FF00:105 C0FF69:30 S0FF87:21 C0FF9C:10 N0FFA6:3 C0FFA9:12
N0FFB5:3 ?0FFB8:5 C0FFBD:12 N0FFC9:3 S0FFCC:39 F0FFF3:4 J0FFF7:3 V0FFFA:6
```

### USA bank 2 — 10000..18000

```text
E10000:36 S10024:39 C1004B:39 T10072:356 R101D6:3320 T10ECE:70 R10F14:232 T10FFC:288 R1111C:198 C111E2:631
T11459:216 R11531:2434 T11EB3:54 R11EE9:160 T11F89:224 R12069:322 T121AB:162 R1224D:2024 T12A35:40
R12A5D:160 T12AFD:168 R12BA5:168 ?12C4D:3 C12C50:581 ?12E95:750 T13183:340 C132D7:492 R134C3:539
C136DE:202 T137A8:318 D138E6:42 ?13910:172 D139BC:110 ?13A2A:21 D13A3F:308 ?13B73:18 D13B85:2 ?13B87:14
C13B95:230 T13C7B:180 G13D2F:1170 T141C1:332 R1430D:3069 T14F0A:84 R14F5E:770 C15260:146 T152F2:274
R15404:2938 T15F7E:68 R15FC2:87 T16019:280 R16131:179 T161E4:250 R162DE:2706 T16D70:62 R16DAE:96
T16E0E:256 R16F0E:194 C16FD0:939 D1737B:2 ?1737D:1 D1737E:1 ?1737F:2 D17381:1 ?17382:2 D17384:2 ?17386:1
D17387:1 ?17388:2 D1738A:1 ?1738B:2 C1738D:46 T173BB:206 ?17489:92 O174E5:1997 C17CB2:114 D17D24:27
?17D3F:1 D17D40:67 ?17D83:2 C17D85:240 D17E75:2 ?17E77:2 C17E79:65 D17EBA:64 C17EFA:86 F17F50:25 C17F69:30
S17F87:21 C17F9C:10 N17FA6:3 C17FA9:12 N17FB5:3 ?17FB8:5 C17FBD:12 N17FC9:3 S17FCC:39 F17FF3:4 J17FF7:3
V17FFA:6
```

### USA bank 3 — 18000..20000

```text
E18000:33 S18021:39 A18048:398 M181D6:1 A181D7:176 M18287:230 A1836D:9 M18376:9 A1837F:9 M18388:1
A18389:83 M183DC:274 A184EE:13 M184FB:1 A184FC:134 M18582:207 A18651:13 M1865E:5 A18663:18 M18675:1500
A18C51:88 C18CA9:41 ?18CD2:10 C18CDC:71 T18D23:130 G18DA5:3523 C19B68:106 ?19BD2:443 C19D8D:42 T19DB7:16
G19DC7:1289 C1A2D0:37 D1A2F5:3 ?1A2F8:4 D1A2FC:1 ?1A2FD:1 D1A2FE:2 C1A300:945 T1A6B1:32 ?1A6D1:21
C1A6E6:51 ?1A719:16 C1A729:295 ?1A850:45 D1A87D:2 ?1A87F:6 D1A885:2 ?1A887:2 D1A889:2 ?1A88B:4 D1A88F:2
?1A891:2 D1A893:4 ?1A897:2 D1A899:6 ?1A89F:2 D1A8A1:42 ?1A8CB:2 D1A8CD:12 ?1A8D9:2 D1A8DB:4 ?1A8DF:2
D1A8E1:2 ?1A8E3:6 D1A8E9:2 ?1A8EB:4 D1A8EF:2 ?1A8F1:14 D1A8FF:8 ?1A907:26 D1A921:16 ?1A931:2 D1A933:42
?1A95D:18 D1A96F:38 ?1A995:2 D1A997:98 T1A9F9:88 M1AA51:48 C1AA81:93 D1AADE:4 C1AAE2:184 D1AB9A:1 ?1AB9B:1
C1AB9C:317 D1ACD9:34 ?1ACFB:1 D1ACFC:66 ?1AD3E:4 D1AD42:1 ?1AD43:9 D1AD4C:1 ?1AD4D:9 D1AD56:1 ?1AD57:9
G1AD60:11039 C1D87F:138 T1D909:44 G1D935:9698 F1FF17:82 C1FF69:30 S1FF87:21 C1FF9C:10 N1FFA6:3 C1FFA9:32
N1FFC9:3 S1FFCC:39 F1FFF3:4 J1FFF7:3 V1FFFA:6
```

### Europe bank 0 — 00000..08000

```text
B00000:20 S00014:28 C00030:650 ?002BA:2 C002BC:512 T004BC:20 C004D0:64 G00510:1171 C009A3:174 ?00A51:1
D00A52:1 ?00A53:1 D00A54:1 ?00A55:1 D00A56:1 ?00A57:1 D00A58:2 C00A5A:148 D00AEE:1 ?00AEF:3 D00AF2:1
?00AF3:3 D00AF6:1 ?00AF7:3 D00AFA:1 ?00AFB:3 C00AFE:128 ?00B7E:6 C00B84:38 ?00BAA:130 C00C2C:195 ?00CEF:2
C00CF1:61 T00D2E:24 D00D46:6 ?00D4C:95 D00DAB:6 ?00DB1:95 D00E10:6 ?00E16:95 D00E75:6 ?00E7B:95 D00EDA:6
?00EE0:95 D00F3F:6 ?00F45:95 C00FA4:497 D01195:29 ?011B2:6 D011B8:1 ?011B9:6 D011BF:1 ?011C0:6 D011C6:1
?011C7:5 D011CC:13 ?011D9:16 C011E9:638 D01467:3 ?0146A:17 C0147B:79 D014CA:3 ?014CD:3 D014D0:3 ?014D3:3
C014D6:47 D01505:6 ?0150B:10 D01515:2 ?01517:6 D0151D:2 ?0151F:2 D01521:6 ?01527:2 D01529:76 ?01575:55
D015AC:113 ?0161D:84 D01671:55 ?016A8:85 D016FD:185 ?017B6:186 D01870:3 ?01873:5 D01878:1 ?01879:3
D0187C:1 ?0187D:1 D0187E:3 ?01881:19 D01894:3 ?01897:5 D0189C:1 ?0189D:3 D018A0:1 ?018A1:1 D018A2:3
?018A5:55 D018DC:3 ?018DF:5 D018E4:1 ?018E5:3 D018E8:1 ?018E9:1 D018EA:3 ?018ED:1 D018EE:3 ?018F1:5
D018F6:1 ?018F7:3 D018FA:1 ?018FB:1 D018FC:3 ?018FF:1 D01900:3 ?01903:5 D01908:1 ?01909:3 D0190C:1
?0190D:1 D0190E:3 ?01911:1 D01912:3 ?01915:5 D0191A:1 ?0191B:3 D0191E:1 ?0191F:1 D01920:3 ?01923:1
D01924:4 C01928:1087 D01D67:27 ?01D82:1 D01D83:6 ?01D89:3 D01D8C:11 ?01D97:3 D01D9A:11 ?01DA5:3 D01DA8:7
C01DAF:14 D01DBD:94 C01E1B:165 D01EC0:3 ?01EC3:3 D01EC6:3 ?01EC9:3 D01ECC:2 ?01ECE:1 D01ECF:8 ?01ED7:1
D01ED8:1 ?01ED9:32 D01EF9:1 ?01EFA:1 D01EFB:1 ?01EFC:2 D01EFE:2 ?01F00:1 D01F01:1 ?01F02:1 D01F03:1
?01F04:28 C01F20:17 T01F31:36 C01F55:394 ?020DF:6 C020E5:45 D02112:5 ?02117:1 D02118:1 ?02119:1 C0211A:86
?02170:2 D02172:1 ?02173:3 D02176:1 ?02177:1 D02178:3 ?0217B:7 D02182:2 ?02184:6 D0218A:2 ?0218C:2
D0218E:6 ?02194:2 C02196:379 D02311:3 ?02314:3 C02317:43 D02342:3 ?02345:3 D02348:3 ?0234B:3 C0234E:122
D023C8:240 ?024B8:713 C02781:45 D027AE:6 C027B4:421 ?02959:50 G0298B:1271 C02E82:186 ?02F3C:48 D02F6C:1
?02F6D:1 D02F6E:1 ?02F6F:13 D02F7C:8 C02F84:739 T03267:162 C03309:45 ?03336:8 C0333E:880 T036AE:90
C03708:62 ?03746:10 C03750:122 ?037CA:44 C037F6:108 ?03862:6 C03868:219 ?03943:24 C0395B:189 ?03A18:1
C03A19:632 ?03C91:4 D03C95:3 ?03C98:5 C03C9D:47 D03CCC:2 ?03CCE:1 D03CCF:1 ?03CD0:2 C03CD2:122 ?03D4C:5
C03D51:88 ?03DA9:96 C03E09:241 ?03EFA:12 C03F06:288 D04026:7 ?0402D:2 C0402F:67 D04072:4 ?04076:25
C0408F:97 ?040F0:1 C040F1:1232 T045C1:1073 G049F2:3733 C05887:229 D0596C:8 ?05974:1 D05975:2 ?05977:2
D05979:3 ?0597C:1 D0597D:2 ?0597F:2 D05981:3 ?05984:1 D05985:2 ?05987:2 D05989:3 ?0598C:1 D0598D:2
?0598F:2 D05991:42 ?059BB:1 D059BC:39 ?059E3:1 G059E4:200 C05AAC:128 D05B2C:4 C05B30:495 ?05D1F:4
G05D23:950 C060D9:552 ?06301:65 C06342:79 ?06391:1060 G067B5:324 C068F9:181 ?069AE:30 C069CC:187 ?06A87:18
C06A99:53 ?06ACE:8 C06AD6:38 ?06AFC:4 C06B00:260 ?06C04:12 C06C10:57 ?06C49:20 C06C5D:123 ?06CD8:46
C06D06:260 T06E0A:46 G06E38:1006 ?07226:21 G0723B:519 C07442:413 ?075DF:22 C075F5:387 ?07778:4 C0777C:134
?07802:2 D07804:16 C07814:139 ?0789F:1 D078A0:1 ?078A1:4 D078A5:16 ?078B5:48 C078E5:16 D078F5:8 C078FD:192
D079BD:2 C079BF:220 D07A9B:3 ?07A9E:3 D07AA1:3 ?07AA4:3 D07AA7:3 ?07AAA:3 D07AAD:72 ?07AF5:72 D07B3D:56
C07B75:195 ?07C38:4 C07C3C:84 F07C90:16 C07CA0:440 T07E58:36 C07E7C:259 ?07F7F:1 C07F80:61 N07FBD:3
?07FC0:6 C07FC6:15 S07FD5:28 F07FF1:6 J07FF7:3 V07FFA:6
```

### Europe bank 1 — 08000..10000

```text
B08000:20 E08014:30 S08032:28 C0804E:383 T081CD:148 C08261:52 ?08295:8 C0829D:66 ?082DF:16 C082EF:31
?0830E:192 C083CE:41 T083F7:256 C084F7:78 T08545:256 C08645:14 ?08653:4 D08657:1 ?08658:3 C0865B:456
T08823:24 L0883B:1803 D08F46:13 ?08F53:3 D08F56:2 ?08F58:4 D08F5C:1 ?08F5D:1 D08F5E:1 ?08F5F:4 D08F63:1
?08F64:3 D08F67:1 ?08F68:2 D08F6A:2 ?08F6C:1 D08F6D:1 ?08F6E:1 D08F6F:1 ?08F70:14 D08F7E:1 ?08F7F:3
D08F82:1 ?08F83:14 D08F91:12 ?08F9D:3 D08FA0:2 ?08FA2:4 D08FA6:1 ?08FA7:1 D08FA8:1 ?08FA9:4 D08FAD:1
?08FAE:3 D08FB1:1 ?08FB2:2 D08FB4:2 ?08FB6:1 D08FB7:1 ?08FB8:1 D08FB9:1 ?08FBA:14 D08FC8:1 ?08FC9:3
D08FCC:1 ?08FCD:14 D08FDB:10 ?08FE5:4 D08FE9:5 ?08FEE:2 D08FF0:1 ?08FF1:1 D08FF2:3 ?08FF5:1 D08FF6:3
?08FF9:12 D09005:2 ?09007:3 D0900A:3 ?0900D:9 D09016:1 ?09017:14 D09025:10 ?0902F:4 D09033:5 ?09038:2
D0903A:1 ?0903B:1 D0903C:3 ?0903F:1 D09040:3 ?09043:12 D0904F:2 ?09051:3 D09054:3 ?09057:9 D09060:1
?09061:15 D09070:21 ?09085:3 D09088:1 ?09089:9 D09092:21 ?090A7:3 D090AA:1 ?090AB:8 D090B3:8 ?090BB:1
D090BC:2 ?090BE:1 D090BF:8 ?090C7:1 D090C8:16 ?090D8:1 D090D9:2 ?090DB:1 D090DC:5 ?090E1:1 D090E2:2
?090E4:1 D090E5:7 ?090EC:30 D0910A:8 ?09112:1 D09113:5 ?09118:1 D09119:2 ?0911B:1 D0911C:2 ?0911E:1
D0911F:2 ?09121:1 D09122:2 ?09124:1 D09125:2 ?09127:1 D09128:2 ?0912A:1 D0912B:2 ?0912D:1 D0912E:10
?09138:1 D09139:3 ?0913C:1 D0913D:2 ?0913F:1 D09140:2 ?09142:1 D09143:2 ?09145:1 D09146:2 ?09148:1
D09149:2 ?0914B:1 D0914C:2 ?0914E:1 D0914F:2 ?09151:1 D09152:2 ?09154:1 D09155:2 ?09157:1 D09158:10
?09162:1 D09163:6 ?09169:1 D0916A:2 ?0916C:1 D0916D:2 ?0916F:1 D09170:2 ?09172:1 D09173:2 ?09175:1
D09176:2 ?09178:1 D09179:2 ?0917B:1 D0917C:2 ?0917E:1 D0917F:2 ?09181:1 D09182:13 ?0918F:1 D09190:6
?09196:1 D09197:2 ?09199:1 D0919A:2 ?0919C:1 D0919D:8 ?091A5:1 D091A6:2 ?091A8:1 D091A9:2 ?091AB:1
D091AC:2 ?091AE:1 D091AF:16 ?091BF:1 D091C0:2 ?091C2:1 D091C3:5 ?091C8:1 D091C9:2 ?091CB:1 D091CC:2
?091CE:1 D091CF:2 ?091D1:1 D091D2:16 ?091E2:1 D091E3:12 ?091EF:1 D091F0:2 ?091F2:1 D091F3:2 ?091F5:1
D091F6:19 ?09209:1 D0920A:15 ?09219:1 D0921A:2 ?0921C:1 D0921D:2 ?0921F:1 D09220:19 ?09233:1 D09234:18
?09246:1 D09247:2 ?09249:1 D0924A:2 ?0924C:1 D0924D:2 ?0924F:1 D09250:2 ?09252:1 D09253:16 ?09263:1
D09264:7 ?0926B:1 D0926C:11 ?09277:1 D09278:2 ?0927A:1 D0927B:2 ?0927D:1 D0927E:2 ?09280:1 D09281:2
?09283:1 D09284:2 ?09286:1 D09287:16 ?09297:1 D09298:7 ?0929F:1 D092A0:8 ?092A8:1 D092A9:2 ?092AB:1
D092AC:2 ?092AE:1 D092AF:2 ?092B1:1 D092B2:2 ?092B4:1 D092B5:17 ?092C6:1 D092C7:3 ?092CA:1 D092CB:3
?092CE:1 D092CF:8 ?092D7:1 D092D8:2 ?092DA:1 D092DB:2 ?092DD:1 D092DE:2 ?092E0:1 D092E1:5 ?092E6:1
D092E7:17 ?092F8:1 D092F9:3 ?092FC:1 D092FD:3 ?09300:1 D09301:11 ?0930C:1 D0930D:2 ?0930F:1 D09310:2
?09312:1 D09313:5 ?09318:1 D09319:16 ?09329:1 D0932A:3 ?0932D:1 D0932E:3 ?09331:1 D09332:11 ?0933D:1
D0933E:2 ?09340:1 D09341:8 ?09349:1 D0934A:14 ?09358:1 D09359:3 ?0935C:1 D0935D:11 ?09368:1 D09369:11
?09374:1 D09375:11 ?09380:1 D09381:6 ?09387:1 D09388:2 ?0938A:1 D0938B:23 ?093A2:1 D093A3:16 ?093B3:1
D093B4:3 ?093B7:1 D093B8:2 ?093BA:1 D093BB:17 ?093CC:1 D093CD:16 ?093DD:1 D093DE:2 ?093E0:1 D093E1:23
?093F8:1 D093F9:16 ?09409:1 D0940A:2 ?0940C:1 D0940D:14 ?0941B:1 D0941C:5 ?09421:1 D09422:16 ?09432:1
D09433:2 ?09435:1 D09436:11 ?09441:1 D09442:2 ?09444:1 D09445:5 ?0944A:1 D0944B:2 ?0944D:3 D09450:11
?0945B:1 D0945C:14 ?0946A:1 D0946B:5 ?09470:1 D09471:2 ?09473:3 D09476:8 ?0947E:1 D0947F:21 ?09494:1
D09495:2 ?09497:3 D0949A:8 ?094A2:1 D094A3:10 ?094AD:1 D094AE:5 ?094B3:1 D094B4:12 ?094C0:1 D094C1:10
?094CB:1 D094CC:3 ?094CF:1 D094D0:25 ?094E9:1 D094EA:8 ?094F2:1 D094F3:2 ?094F5:1 D094F6:3 ?094F9:1
D094FA:10 ?09504:1 D09505:21 ?0951A:1 D0951B:2 ?0951D:1 D0951E:3 ?09521:1 D09522:2 ?09524:1 D09525:3
?09528:1 D09529:17 ?0953A:1 D0953B:5 ?09540:1 D09541:2 ?09543:1 D09544:5 ?09549:1 D0954A:3 ?0954D:1
D0954E:14 ?0955C:1 D0955D:4 ?09561:1 D09562:8 ?0956A:1 D0956B:5 ?09570:1 D09571:3 ?09574:1 D09575:11
?09580:1 D09581:4 ?09585:1 D09586:8 ?0958E:1 D0958F:9 ?09598:1 D09599:5 ?0959E:1 D0959F:4 ?095A3:1
D095A4:5 ?095A9:1 D095AA:6 ?095B0:1 D095B1:5 ?095B6:1 D095B7:2 L095B9:2279 ?09EA0:7 C09EA7:69 D09EEC:6
?09EF2:6 D09EF8:6 ?09EFE:6 C09F04:37 T09F29:42 ?09F53:1536 L0A553:2098 ?0AD85:1801 L0B48E:2001 ?0BC5F:19
D0BC72:1 ?0BC73:1 D0BC74:1 ?0BC75:1 D0BC76:3 ?0BC79:1 D0BC7A:2 ?0BC7C:1 D0BC7D:1 ?0BC7E:3 D0BC81:1
?0BC82:5 D0BC87:8 ?0BC8F:25 D0BCA8:1 ?0BCA9:27 D0BCC4:2 ?0BCC6:1 D0BCC7:3 ?0BCCA:36 D0BCEE:1 ?0BCEF:7
D0BCF6:7 ?0BCFD:1 D0BCFE:1 ?0BCFF:3 D0BD02:2 ?0BD04:110 D0BD72:1 ?0BD73:1 D0BD74:1 ?0BD75:1 D0BD76:3
?0BD79:1 D0BD7A:2 ?0BD7C:1 D0BD7D:1 ?0BD7E:3 D0BD81:1 ?0BD82:5 D0BD87:8 ?0BD8F:25 D0BDA8:1 ?0BDA9:27
D0BDC4:2 ?0BDC6:1 D0BDC7:3 ?0BDCA:36 D0BDEE:1 ?0BDEF:7 D0BDF6:7 ?0BDFD:1 D0BDFE:1 ?0BDFF:3 D0BE02:2
?0BE04:156 C0BEA0:319 D0BFDF:5 ?0BFE4:18 D0BFF6:6 ?0BFFC:23 D0C013:10 ?0C01D:25 D0C036:10 ?0C040:21
D0C055:10 ?0C05F:24 D0C077:14 ?0C085:26 D0C09F:2 ?0C0A1:1 D0C0A2:2 ?0C0A4:1 D0C0A5:11 ?0C0B0:29 D0C0CD:2
?0C0CF:1 D0C0D0:11 ?0C0DB:34 D0C0FD:2 ?0C0FF:1 D0C100:12 ?0C10C:34 D0C12E:2 ?0C130:1 D0C131:12 ?0C13D:36
D0C161:2 ?0C163:1 D0C164:8 ?0C16C:43 D0C197:2 ?0C199:1 D0C19A:8 ?0C1A2:44 D0C1CE:2 ?0C1D0:1 D0C1D1:4
?0C1D5:43 D0C200:2 ?0C202:1 D0C203:4 ?0C207:34 D0C229:2 ?0C22B:1 D0C22C:4 ?0C230:31 D0C24F:2 ?0C251:1
D0C252:3 ?0C255:34 D0C277:2 ?0C279:1 D0C27A:3 ?0C27D:573 L0C4BA:1689 ?0CB53:4 C0CB57:78 K0CBA5:93 D0CC02:4
C0CC06:1209 ?0D0BF:2 D0D0C1:3 ?0D0C4:3 D0D0C7:1 ?0D0C8:1 D0D0C9:3 ?0D0CC:1 D0D0CD:3 ?0D0D0:1 D0D0D1:1
?0D0D2:3 D0D0D5:6 ?0D0DB:12 D0D0E7:1 ?0D0E8:1 D0D0E9:1 ?0D0EA:5 D0D0EF:1 ?0D0F0:2 D0D0F2:1 ?0D0F3:9
D0D0FC:3 ?0D0FF:2 D0D101:1 ?0D102:8 D0D10A:1 ?0D10B:1 D0D10C:1 ?0D10D:8 D0D115:2 ?0D117:3 D0D11A:1
?0D11B:217 D0D1F4:1 ?0D1F5:1 D0D1F6:3 ?0D1F9:1 D0D1FA:3 ?0D1FD:1 D0D1FE:1 ?0D1FF:3 D0D202:6 ?0D208:12
D0D214:1 ?0D215:1 D0D216:1 ?0D217:5 D0D21C:1 ?0D21D:2 D0D21F:1 ?0D220:9 D0D229:3 ?0D22C:2 D0D22E:1
?0D22F:8 D0D237:1 ?0D238:1 D0D239:1 ?0D23A:8 D0D242:2 ?0D244:3 D0D247:1 ?0D248:217 D0D321:1 ?0D322:1
D0D323:1 ?0D324:1 D0D325:1 ?0D326:3 D0D329:1 ?0D32A:5 D0D32F:5 ?0D334:13 D0D341:1 ?0D342:1 D0D343:1
?0D344:5 D0D349:1 ?0D34A:260 C0D44E:19 D0D461:81 ?0D4B2:111 D0D521:81 ?0D572:111 D0D5E1:14 ?0D5EF:1
D0D5F0:19 ?0D603:1 D0D604:2 ?0D606:1 D0D607:2 ?0D609:1 D0D60A:19 ?0D61D:1 D0D61E:2 ?0D620:1 D0D621:2
?0D623:1 D0D624:19 ?0D637:1 D0D638:2 ?0D63A:1 D0D63B:2 ?0D63D:1 D0D63E:16 ?0D64E:1 D0D64F:2 ?0D651:1
D0D652:2 ?0D654:1 D0D655:16 ?0D665:1 D0D666:2 ?0D668:1 D0D669:2 ?0D66B:1 D0D66C:19 ?0D67F:1 D0D680:2
?0D682:1 D0D683:2 ?0D685:1 D0D686:16 ?0D696:1 D0D697:2 ?0D699:1 D0D69A:2 ?0D69C:1 D0D69D:2 ?0D69F:1
D0D6A0:13 ?0D6AD:1 D0D6AE:2 ?0D6B0:1 D0D6B1:2 ?0D6B3:1 D0D6B4:13 ?0D6C1:1 D0D6C2:2 ?0D6C4:1 D0D6C5:20
?0D6D9:1 D0D6DA:2 ?0D6DC:1 D0D6DD:23 ?0D6F4:1 D0D6F5:2 ?0D6F7:1 D0D6F8:2 ?0D6FA:1 D0D6FB:22 ?0D711:1
D0D712:2 ?0D714:1 D0D715:2 ?0D717:1 D0D718:11 ?0D723:1 D0D724:8 ?0D72C:1 D0D72D:2 ?0D72F:1 D0D730:11
?0D73B:1 D0D73C:3 ?0D73F:1 D0D740:8 ?0D748:1 D0D749:2 ?0D74B:1 D0D74C:13 ?0D759:1 D0D75A:2 ?0D75C:1
D0D75D:2 ?0D75F:1 D0D760:13 ?0D76D:1 D0D76E:2 ?0D770:1 D0D771:137 ?0D7FA:1 D0D7FB:23 ?0D812:1 D0D813:6
?0D819:1 D0D81A:6 ?0D820:2 D0D822:14 ?0D830:1 D0D831:4 ?0D835:11 D0D840:14 ?0D84E:1 D0D84F:2 ?0D851:1
D0D852:2 ?0D854:1 D0D855:10 ?0D85F:1 D0D860:2 ?0D862:1 D0D863:2 ?0D865:1 D0D866:2 ?0D868:1 D0D869:2
?0D86B:1 D0D86C:10 ?0D876:1 D0D877:2 ?0D879:1 D0D87A:2 ?0D87C:1 D0D87D:2 ?0D87F:1 D0D880:2 ?0D882:1
D0D883:2 ?0D885:1 D0D886:10 ?0D890:1 D0D891:2 ?0D893:1 D0D894:2 ?0D896:1 D0D897:2 ?0D899:12 D0D8A5:8
?0D8AD:1 D0D8AE:2 ?0D8B0:1 D0D8B1:2 ?0D8B3:12 D0D8BF:8 ?0D8C7:1 D0D8C8:2 ?0D8CA:1 D0D8CB:2 ?0D8CD:9
D0D8D6:8 ?0D8DE:1 D0D8DF:2 ?0D8E1:3 D0D8E4:10 ?0D8EE:1 D0D8EF:1 ?0D8F0:2 D0D8F2:6 ?0D8F8:1 D0D8F9:10
?0D903:1 D0D904:4 ?0D908:7 D0D90F:1 ?0D910:6 D0D916:4 ?0D91A:1 D0D91B:6 ?0D921:1 D0D922:2 ?0D924:15
D0D933:1 ?0D934:21 D0D949:10 ?0D953:1 D0D954:1 ?0D955:2 D0D957:6 ?0D95D:1 D0D95E:10 ?0D968:1 D0D969:4
?0D96D:7 D0D974:1 ?0D975:6 D0D97B:4 ?0D97F:1 D0D980:6 ?0D986:1 D0D987:2 ?0D989:15 D0D998:1 ?0D999:21
D0D9AE:46 ?0D9DC:2 D0D9DE:14 ?0D9EC:10 D0D9F6:7 ?0D9FD:15 D0DA0C:30 ?0DA2A:2 D0DA2C:5 ?0DA31:2 D0DA33:7
?0DA3A:8 D0DA42:5 ?0DA47:3 D0DA4A:6 ?0DA50:1 D0DA51:6 ?0DA57:1 D0DA58:7 ?0DA5F:1 D0DA60:29 ?0DA7D:7
D0DA84:3 ?0DA87:4 D0DA8B:3 ?0DA8E:3 D0DA91:3 ?0DA94:4 D0DA98:3 ?0DA9B:74 D0DAE5:6 ?0DAEB:74 D0DB35:12
?0DB41:2 D0DB43:5 ?0DB48:1 D0DB49:6 ?0DB4F:1 D0DB50:6 ?0DB56:6 D0DB5C:6 ?0DB62:3 D0DB65:4 ?0DB69:2
D0DB6B:6 ?0DB71:6 D0DB77:3 ?0DB7A:6 D0DB80:6 ?0DB86:13 D0DB93:6 ?0DB99:1 D0DB9A:6 ?0DBA0:116 D0DC14:3
?0DC17:145 D0DCA8:39 ?0DCCF:3 D0DCD2:2 ?0DCD4:1 D0DCD5:3 ?0DCD8:2 D0DCDA:4 ?0DCDE:1 D0DCDF:6 ?0DCE5:1
D0DCE6:2 ?0DCE8:14 D0DCF6:2 ?0DCF8:20 D0DD0C:1 G0DD0D:32 C0DD2D:54 D0DD63:4 C0DD67:346 G0DEC1:64
T0DF01:108 G0DF6D:32 D0DF8D:64 G0DFCD:32 D0DFED:64 G0E02D:32 D0E04D:64 G0E08D:32 D0E0AD:64 G0E0ED:576
D0E32D:32 G0E34D:64 ?0E38D:32 G0E3AD:64 ?0E3ED:32 G0E40D:64 ?0E44D:32 G0E46D:1248 D0E94D:224 ?0EA2D:979
D0EE00:8 ?0EE08:467 L0EFDB:222 ?0F0B9:2 L0F0BB:1596 ?0F6F7:6 F0F6FD:11 D0F708:72 ?0F750:8 D0F758:48
?0F788:1 D0F789:7 ?0F790:1 D0F791:7 ?0F798:8 D0F7A0:40 ?0F7C8:32 D0F7E8:32 ?0F808:5 D0F80D:3 ?0F810:16
D0F820:3 ?0F823:13 D0F830:16 ?0F840:88 D0F898:7 ?0F89F:89 T0F8F8:6 ?0F8FE:2 D0F900:8 ?0F908:7 D0F90F:1
?0F910:15 D0F91F:1 ?0F920:31 D0F93F:1 ?0F940:63 D0F97F:2 ?0F981:63 D0F9C0:1 ?0F9C1:31 D0F9E0:1 ?0F9E1:15
D0F9F0:1 ?0F9F1:7 D0F9F8:1 ?0F9F9:3 D0F9FC:1 ?0F9FD:1 D0F9FE:10 ?0FA08:7 D0FA0F:1 ?0FA10:15 D0FA1F:1
?0FA20:31 D0FA3F:1 ?0FA40:63 D0FA7F:2 ?0FA81:63 D0FAC0:1 ?0FAC1:31 D0FAE0:1 ?0FAE1:15 D0FAF0:1 ?0FAF1:7
D0FAF8:1 ?0FAF9:3 D0FAFC:1 ?0FAFD:1 D0FAFE:10 ?0FB08:7 D0FB0F:1 ?0FB10:15 D0FB1F:1 ?0FB20:31 D0FB3F:1
?0FB40:63 D0FB7F:2 ?0FB81:63 D0FBC0:1 ?0FBC1:31 D0FBE0:1 ?0FBE1:15 D0FBF0:1 ?0FBF1:7 D0FBF8:1 ?0FBF9:3
D0FBFC:1 ?0FBFD:1 D0FBFE:10 ?0FC08:7 D0FC0F:1 ?0FC10:15 D0FC1F:1 ?0FC20:31 D0FC3F:1 ?0FC40:63 D0FC7F:2
?0FC81:63 D0FCC0:1 ?0FCC1:31 D0FCE0:1 ?0FCE1:15 D0FCF0:1 ?0FCF1:7 D0FCF8:1 ?0FCF9:3 D0FCFC:1 ?0FCFD:1
D0FCFE:10 ?0FD08:7 D0FD0F:1 ?0FD10:15 D0FD1F:1 ?0FD20:31 D0FD3F:1 ?0FD40:63 D0FD7F:2 ?0FD81:63 D0FDC0:1
?0FDC1:31 D0FDE0:1 ?0FDE1:15 D0FDF0:1 ?0FDF1:7 D0FDF8:1 ?0FDF9:3 D0FDFC:1 ?0FDFD:1 D0FDFE:10 ?0FE08:7
D0FE0F:1 ?0FE10:15 D0FE1F:1 ?0FE20:31 D0FE3F:1 ?0FE40:63 D0FE7F:2 ?0FE81:63 D0FEC0:1 ?0FEC1:31 D0FEE0:1
?0FEE1:15 D0FEF0:1 ?0FEF1:7 D0FEF8:1 ?0FEF9:3 D0FEFC:1 ?0FEFD:1 D0FEFE:2 C0FF00:12 H0FF0C:90 D0FF66:17
F0FF77:9 C0FF80:46 N0FFAE:3 C0FFB1:12 N0FFBD:3 ?0FFC0:6 C0FFC6:12 N0FFD2:3 S0FFD5:28 F0FFF1:6 J0FFF7:3
V0FFFA:6
```

### Europe bank 2 — 10000..18000

```text
B10000:20 E10014:36 S10038:28 C10054:39 T1007B:356 R101DF:3320 T10ED7:70 R10F1D:232 T11005:288 R11125:198
C111EB:631 T11462:216 R1153A:2434 T11EBC:54 R11EF2:160 T11F92:224 R12072:322 T121B4:162 R12256:2024
T12A3E:40 R12A66:160 T12B06:168 R12BAE:168 ?12C56:3 C12C59:581 ?12E9E:750 T1318C:340 C132E0:492 R134CC:539
C136E7:202 T137B1:318 ?138EF:7 D138F6:53 ?1392B:172 D139D7:112 ?13A47:21 D13A5C:301 ?13B89:18 D13B9B:2
?13B9D:14 C13BAB:230 T13C91:185 G13D4A:1178 T141E4:332 R14330:3069 T14F2D:84 R14F81:770 C15283:146
T15315:274 R15427:2938 T15FA1:68 R15FE5:87 T1603C:280 R16154:179 T16207:250 R16301:2706 T16D93:62
R16DD1:96 T16E31:256 R16F31:194 C16FF3:939 D1739E:2 ?173A0:1 D173A1:1 ?173A2:2 D173A4:1 ?173A5:2 D173A7:2
?173A9:1 D173AA:1 ?173AB:2 D173AD:1 ?173AE:2 C173B0:46 T173DE:206 ?174AC:92 O17508:1997 C17CD5:114
D17D47:27 ?17D62:1 D17D63:67 ?17DA6:2 C17DA8:240 D17E98:2 ?17E9A:2 C17E9C:65 D17EDD:64 C17F1D:86 F17F73:13
C17F80:46 N17FAE:3 C17FB1:12 N17FBD:3 ?17FC0:6 C17FC6:12 N17FD2:3 S17FD5:28 F17FF1:6 J17FF7:3 V17FFA:6
```

### Europe bank 3 — 18000..20000

```text
B18000:20 E18014:33 S18035:28 A18051:398 M181DF:1 A181E0:265 M182E9:141 A18376:9 M1837F:9 A18388:9
M18391:1 A18392:127 M18411:230 A184F7:13 M18504:1 A18505:152 M1859D:189 A1865A:15 M18669:3 A1866C:18
M1867E:1500 A18C5A:88 C18CB2:41 ?18CDB:10 C18CE5:71 T18D2C:130 G18DAE:3523 C19B71:106 ?19BDB:443 C19D96:42
T19DC0:16 G19DD0:1289 C1A2D9:37 D1A2FE:3 ?1A301:4 D1A305:1 ?1A306:1 D1A307:2 C1A309:945 T1A6BA:32
?1A6DA:21 C1A6EF:51 ?1A722:16 C1A732:295 ?1A859:45 D1A886:2 ?1A888:6 D1A88E:2 ?1A890:2 D1A892:2 ?1A894:4
D1A898:2 ?1A89A:2 D1A89C:4 ?1A8A0:2 D1A8A2:6 ?1A8A8:2 D1A8AA:42 ?1A8D4:2 D1A8D6:12 ?1A8E2:2 D1A8E4:4
?1A8E8:2 D1A8EA:2 ?1A8EC:6 D1A8F2:2 ?1A8F4:4 D1A8F8:2 ?1A8FA:14 D1A908:8 ?1A910:26 D1A92A:10 ?1A934:2
D1A936:4 ?1A93A:2 D1A93C:42 ?1A966:18 D1A978:34 ?1A99A:6 D1A9A0:98 T1AA02:88 M1AA5A:48 C1AA8A:93 D1AAE7:4
C1AAEB:184 D1ABA3:1 ?1ABA4:1 C1ABA5:317 D1ACE2:34 ?1AD04:1 D1AD05:66 ?1AD47:4 D1AD4B:1 ?1AD4C:9 D1AD55:1
?1AD56:9 D1AD5F:1 ?1AD60:9 G1AD69:11039 C1D888:138 T1D912:44 G1D93E:9698 F1FF20:96 C1FF80:46 N1FFAE:3
C1FFB1:33 N1FFD2:3 S1FFD5:28 F1FFF1:6 J1FFF7:3 V1FFFA:6
```

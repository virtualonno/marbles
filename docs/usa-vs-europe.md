# USA ↔ Europe: structural edit map

Scope: the two local retail files, no external symbols. CPU addresses hex, USA first. A slash separates USA/EU, not high/low bytes. File offsets = `16 + 32768*bank + (CPU-$8000)`. See [resource map](subsystems-audio-gfx-levels.md) for decoded data. The executable alignment at the end covers **every byte**, including changes not interesting enough to warrant a source conditional. Interpreting a byte as a relocation requires its consumer; equal arithmetic by itself does not prove a pointer.

## Inventory and evidence

* Both files 131088 bytes. First 16 bytes: `4E 45 53 1A 08 00 70 08 10 00 00 07 00 00 00 01` → `4E 45 53 1A 08 00 70 08 20 00 00 07 01 00 00 01`. Exactly offset **08:10→20** (mapper 7 submapper 1→2) and **0C:00→01** (NTSC→PAL). No size or CHR change.
* Alignment: byte sequence matching with a penalty for opening gaps, then **re-bound** on entry PCs, instruction edges, tables, literal strings, source/destination pointers and padding. In particular split low-byte tables appear to slide horizontally in a naive match; keep index zero paired with index zero. Check all aligned substitutions, not just insertions. In this inventory an unequal-length interval is one replacement even if one side is empty. Within each equal-length interval count maximal contiguous unequal-byte runs, without joining across boundaries. Counts depend on these explicit landmarks, not a purported number of developer edits or bugfixes.


|bank|intervals|replacements|old bytes|new bytes|aligned runs|changed bytes in runs|identical aligned bytes|
|---|---|---|---|---|---|---|---|
|0|151|76|616|616|1526|2163|29989|
|1|26|13|757|757|1036|1381|30630|
|2|34|20|490|490|598|2257|30021|
|3|25|13|210|210|374|398|32160|
|PRG|236|122|2073|2073|3534|6199|122800|

For comparison only, same-offset PRG mismatch counts are 31,485 / 27,627 / 29,245 / 30,248. They drastically overstate the edits. **122** block replacements plus **3,534** runs is the reproducible structural count; the latter includes pointer relocations. The two header bytes are additional.

## Shared ABI and every mapper store

**All banks**: EU emits a 20-byte identity table `00..13` at 8000, allowing conflict-safe writes of any bank including the $10 page bit. US has only `00..07` and only in bank 0. Bank 1–3 JMP slots move +14 **even when their targets move backwards**. Reset sets the indirect high byte $10 to 80 at 0:821A/8217. All `LDA #slot` calls through 0:FF69/FF80 must use the regional low byte, including 2:B6E2/B6EB for the bank 3 logo. USA/EU targets:


|B|US slot|EU slot|US target|EU target|
|---|---|---|---|---|
|1|8000|8014|806E|8066|
|1|8003|8017|DD74|DD67|
|1|8006|801A|9EAF|9EA7|
|1|8009|801D|DDF3|DDF8|
|1|800C|8020|D055|D04D|
|1|800F|8023|D04F|D047|
|1|8012|8026|8056|804E|
|1|8015|8029|DD35|DD2D|
|1|8018|802C|CB5F|CB57|
|1|—|802F|—|FF00|
|2|8000|8014|804B|8054|
|2|8003|8017|91E2|91EB|
|2|8006|801A|D2D4|D2F7|
|2|8009|801D|B2D7|B2E0|
|2|800C|8020|FEFA|FF1D|
|2|800F|8023|AC50|AC59|
|2|8012|8026|B6EC|B6F5|
|2|8015|8029|BB95|BBAB|
|2|8018|802C|BB98|BBAE|
|2|801B|802F|BB9B|BBB1|
|2|801E|8032|EFD3|EFF6|
|2|8021|8035|F0C0|F0E3|
|3|8000|8014|8CDC|8CE5|
|3|8003|8017|AC37|AC40|
|3|8006|801A|AB9C|ABA5|
|3|8009|801D|AA81|AA8A|
|3|800C|8020|D87F|D888|
|3|800F|8023|A300|A309|
|3|8012|8026|A5AC|A5A6|
|3|8015|8029|A2D0|A2D9|
|3|8018|802C|9BB0|9BB9|
|3|801B|802F|9D8D|9D96|
|3|801E|8032|8CA9|8CB2|

### Top of all four banks

|US PC|EU PC|bytes / semantics|
|---|---|---|
|FF69|FF80|`85 0F A5 00 48 29 10 85 00 98 05 00 85 00` unchanged. Save old shadow and combine Y bank with old bit 4.|
|FF77|FF8E|`8D 00 80` → `A8 99 00 80` (store PC FF8F). Y on entry to export no longer necessarily just bank number.|
|FF7A|FF92|`20 84 FF 68 85 00` → `20 A1 FF 68 85 00`; thunk FF84/FFA1 = `6C 0F 00`.|
|FF80|FF98|`8D 00 80 60` → `84 0F A8 99 00 80 A4 0F 60`. Save **returned** Y in $0F, indexed store FF9B, restore Y. $0F is not preserved.|
|FF87–FF9B|absent at FFA4|remove ` PAUL.P & RACHEL.M.E ` (21 bytes including spaces).|
|FF9C|FFA4|NMI. `48 A5 03 30 08 A9 00 8D 00 80` (zero stores FFA3/FFAB); FFA6/FFAE is `4C 0B 85`/`4C 95 84` in bank 0, `EA EA EA` elsewhere.|
|FFA9|FFB1|short NMI saves Y/X, reads 4017, loads 03; FFB2/FFBA `8D 00 80` → `8D 03 80`. FFB5/FFBD is `20 AC A5`/`20 A6 A5` **only in bank 3**, else three EA.|
|FFBA|FFC2|after `A5 00`, `8D 00 80` → `A8 99 00 80` (store FFC3); restore X,Y,A and RTI. IRQ RTI FFC3/FFCC.|
|FFC4|FFCD|RESET `A9 00 8D 00 80` (FFC6/FFCF), FFC9/FFD2 = `4C FC 81`/`4C FA 81` in bank 0 only, else three EA.|
|FFCC–FFF2|FFD5–FFF0|` (C) COPYRIGHT 1988 RARE LTD. ENGLAND. ` → `(C) COPYRIGHT 1990 RARE LTD.`; FF fill 4→6 bytes. FFF7 `6C FC FF` unchanged.|
|FFFA|FFFA|LE words FF9C,FFC4,FFC3 → FFA4,FFCD,FFCC.|

**Other stores (only bank 0):**

* A=10 direct `8D 00 80` → `8D 10 80`: 803A/803B, 809C/809D, 8105/80FE, 81B0/81AE, FD18/FD21, FEBF/FEE1.
* Zero `8D 00 80` remains: 8217/8214, FC70/FC63, FE21/FE2E. FBED/FBDF becomes `A8 99 00 80` (store FBE0); FBE3/FBD5 also calls that same code with A=10. Thus **10 local + 6×4 shared store sites** in either PRG. Do not blanket-patch all writes to $8003.

The same copyright strings appear at 0:8008/8014, 1:801B/8032, 2:8024/8038, 3:8021/8035. Guard identity table, copyright text and the signature separately, not the whole suffix. Keep post-STA continuations at matching PCs within each version even in non-target banks.

## Bank 0: functional and layout changes below FF69

Addresses below are instruction/field starts or ranges; see final ledger for the exact edges including branch displacements. Timing loop parameters are hex **not** clock cycles. Exports, LE operands, pointer halves and relative branches rebased to the same target are not additional features.

### Boot, title and overlays

* 802F/8030 through 81FB/81F9: overlay byte slots move (e.g. `$CC→CA, $CE→CC, $CB→C9, $D2→D0`). 80B4–FB / 80B5–F4 replaces repeated `JMP F98B` with BNE/BCC to 80CB `JMP F984` for nonzero X, including 4B/50. 8159/8152 EU inserts `A2 C8 20 14 FE` after scroll restore on ID 09. 81A8/81A6 and 81C1/81BF: PPU-copy scratch `$0310,Y→$05D1,Y` (the independent game row buffer stays $0310).
* 81FC/81FA init: `LDA #00;STA $2000;STA $2001;CLD;LDX #FF` becomes load/store X=0 then CLD/DEX; same TXS. 8227/8224 moves `$03=FF` after the descending APU clear (STX), clears $12/41/42 there with A=0, derives `$4017=80` by ASL of C0 instead of LDA. 8244/8244 local X=59 loop becomes `A9 2F A0 01 20 80 FF`. US defaults 835C–83B5 disappear; EU uses **1:FF00**, below. Ranking renderer 825A/824E otherwise rebases.
* 83B6/8350 common screen: factor X=0F via F96D; 83DD/8375 two FC96 calls become `LDA #2;JMP 8FED`. Initial screen handler 83E3/837A **drops** JSR 84A7 (PRESS START alternation), `$05CA=0F` and `$0C&10` shortcut, tests `$0A & 0F` instead of `&3F` at 83FD/8386. 841F redundant JMP gone. 8422/83A8 selection still draws entries 03–06 then 08; 8431/83B7 four calls replaced with counted loop. 844A/83C9 licensing screen: factor X=41 via F969, add X=B4 glyph after X=46, `$78=0A→0C` (reuse A=0C for state). 8473/83F3 boot adds B4,41 glyphs; after entry 2E, 849B/8423 displays **four** entries 34–37 instead of 34 only; initial `$78=14→19` at 849F/8429. Exact NT and credit changes in bank 2 below.
* NMI selector words 8532/84BC still indexed by even state: 00/02/04/06/08/0A/0C/0E/10/12. EU adds `JSR F8EE` music ticks at 84F0 and 903C (before US 8566,90B4); US 929B `A0 0A 20 F9 F8` ranking exit song start removed before EU 9226. 903D/8FC7 and FEE9/FF11 X=0F use new helper. 8A95/8A22 dual-axis flip moved from 8ABC before the second EOR, eliminating JMP; selection unchanged.
* 92CB/9251 course setup: 9304/928A and A35F–A389/A342–A34D replace indirect six-way code (`A36B,A370,A37A,A384,A389,A37A`) by two X arrays `50 55 28 14 00 28` and `50 28 23 14 00 23`. If first zero skip both; else call F97D twice. Thus Practice and Aerial **repeat** one upload, no new artwork. EU adds `STX $4015` with X=0F at 92F2 and F508 (US insertion points 9369, F51D); latter results flow also factors X=41. 9456/93E2 and 94B6/9445 insert `AD 02 20` before the tile-marker code. 94BC/944E enables shifted flags $05CB/$05CE. No change to six time grants, palette data, NT text, object spawn records or base speeds here.

### Live game, waits and pause

* 9A44/99D6 replaces `A5 9A F0 43` decision by the 58-byte PAL delay path. Nonempty queue still goes to 9A48/9A10. Otherwise JSR FC67, delay X=F0 through FE18 on Practice, on Silly with $31=02/04, or Intermediate with $31=00. Call A3A0; if no qualifying players, delay again X=96,FF. Resume 9A56. Also X=C8 via FE14 inserted 9A99/9A61 during initial scroll. EU A3A0–A3C7 counts `$0408,Y` for Y=1,0 **excluding** 00,08,0B,1B,1C,1E,26 and ends CPX #0. US A3D5 `14 2C` and A3DE `A5 FF D0 03 4C 23 FD 60` absent; A3D7 export wrapper remains at A399. 9B29/9AF9 setup uses X=0/INX instead of A=0/1 to reset queue and flags.
* **Pause/resume** 9AF4/9AC1 and 9FBD/9F98: US tests `$0C & 10`. EU first requires `($03 | $FE)==2`, then `($0C | $0E)&10` (either controller, state gate). 9B0C/9AE3 wait Y=07→04, X=C8. Afterward US clears $05CA and queues 0C in D3–D6 at 9B16; EU clears $05CB and directly `8C 15 40` at 9AED (Y=0). 9FE4/9FC9 US waits C8,07 and increments $05CA; EU increments $05CB with no wait and `A9 0F 8D 15 40`.
* **Random +10 time event:** 9B47/9B16 counts the active flag mod 128 and awards both eligible players via A29F/A282. Gate 9B5F/9B2E retains course exclusions 0,5 and two nonzero counters. PRNG FC22/FC15 now compared to **4D not 52** (9B75/9B44); `($0A & 1F) | 40` compared to **5A not 4D** (9B7F/9B4E). EU checks $E2 for P1 and $E3 for P2 in addition to active state 01: 9B60,9B6F,9B80 at US 9B91,9B9C,9BA9. These are **EU** E2/E3 (US E4/E5), not the separate shifted surface flag. 9B9C BEQ → 9B73 BNE after the extra test. 0:B589/B566 when the event is active jumps to B6BC/B58A respectively: US skips straight to the bank 2 tail, EU skips the collision test but runs the intervening scroll/coordinate code.
* **No general PAL physics conversion found.** A2C0/A2A3 still uses Y compare `C0 46`, `$0A & 07` gating and `E9 46`. The six grants A32E/A311 `3C 41 23 1E 14 14`, saturation and +5 transfer match. Gravity and drag examples C1DE/C1B5 (`19` or `0A` to B1DD/B1BA), E195/E174 (`02`), slope acceleration E157/E136 and E17E/E15D are unchanged apart from RAM, branches and calls. Same frame counts are not same wall time. A7C1/A7A3 `4A`×6 → `0A 0A 2A` before `AND #1` still extracts bit 6. AEA3/AE82 removes `18 60`; AED0/AED6 branches now share AF2B instead of the earlier CLC/RTS. No evidence of wholesale PAL velocity or friction tables.
* B993,B9AB,BA2D,BC0E,EDEC / B970,B986,BA06,BBE5,EDD7 remove `A9 00` and target new EDFC prefix before EE13/EDFE, sharing zero-frame submission. C03A/C00F RTS becomes `A2 C8 A0 03 4C 1A FE` on transition to state 09. C112/C0ED drops two redundant LDA #1 before JMP C1DE/C1B5. C3AF/C386 inserts `8A 48 A2 96 20 18 FE 68 AA` after state 07. C508/C4E8 removes RTS, C502/EU C4E2 branch displacement 05→F7 reuses C4DA. C5DF/C5BE patch completion jumps to 99E6 instead of 9A8E (extra restore/delay). ED66/ED45 moves state 1E assignment up, tests A3A0, waits X=96 if zero, reloads X=$3C, then resets respawn variables. See bank 1 for two actual recovery-coordinate edits.
* F97D/F96F, F984/F976, F993/F98C dispatch bank 2 planes, new EU F969 `A2 41 D0 02` and F96D `A2 0F` prefixes. FBDC→F97D moves bank 3 loader between those routines. F98B/F984 still calls glyph loader then waits. Padding FC9D–9F / FC90–9F realigns FCA0; FF59–68 / FF7F aligns shared tail.
* **Raster and HUD:** FCA0 in both waits for sprite-zero hit. EU inserts `A5 03 85 FE` at FCA7; X=0D→0C. FCAC/FCB0 mask pulse `A9 16 8D 01 20 A9 00 8D 01 20` → `A9 01 8D 01 20 EA 8E 01 20` (X=0). FCE8/FCEB adds `$8B|$8C==0` route to upload even with special flag ($FF→FD). Wait instead of upload X=09→07,Y=02; post-upload delay 51→4F. FE0B/FE18 ordinary wait gets EU FE14 `A0 06 D0 02` alternate entry. FE24/FE31 inserts restore and wait C8,06 then resumes controller path; FE41 lone RTS gone, FE42 table → FE58. FE6D/FE83 reads $01 instead of $00, uses X,Y=56,05 instead of 54,07. FE76/FE8C and FE85/FEA0 add `A9 3F AD 00 01` and `A9 1E AD 00 01` around PPUCTRL 98/88; delay masks 03,07 → 07,01 with each `D0 00` → `D0 01 EA`. FEC2/FEE4 RTS becomes wait C8,06 then return. These are cycle/phase changes, not course data.

## Bank 1: rankings, recovery and marble update

* 8042–804F `03..10` repeat counts move to FF66–FF73 (BEDE and BF8A operands `7FE0→FF04`); 8050–8055 side lengths to F8F8–F8FD. 8056–DD6E / 804E–DD66 generally −8, including height data. D469/D529 and D8EC/D951 are **split** low/high pointers (192 and 101 indices), not two large art edits.
* 1:D118/D110 `56→57` and D1FB/D1F3 `61→60` are X coordinates consumed at D060 or D081 (EU D058/D079): `D0CF + 49` = Beginner base 2B + 1E, `D0CF + 12C` = Ultimate base F2 + 3A. X becomes `8*byte+4`, shifts +8 and −8 pixels. The two Y arrays are views of D1FC plus index; not a new heightmap. D04F also permits a remap through $EA/$E8 first. This establishes the data difference, not how often either recovery is reached.
* DD6F `00 FF 01 FF` moves to FF74, DD73 RTS folded into DD62. DD74/DD67 checks frame phase, DD80/DD73 two-player branch now tests `LDA $8D,X; ORA $0408,X` and toggles player with TXA/EOR #1/TAX when zero, rather than always using the scheduled slot. DD9F/DDA0 inserts `C0 1C F0 12`, sending state 1C as well as 09 and 0B to D030 (US D038 clear 96 bytes). DD9F–F6F7 / DDA4–F6FC +5 including frame pointers. FF padding shortens at F6F8/F6FD, F900 realigns.
* New 802F `4C 00 FF` reaches FF00 `A2 59 BD 0C FF 9D 0C 06 CA 10 F7 60`. 0:835C→1:FF0C ten nine-byte default records; same trailing score bytes, different names (spaces pad to six):


|0 US|name|1 EU|name|unchanged score|
|---|---|---|---|---|
|835C|SWEEP|FF0C|PAUL|05 19 00|
|8365|JULIE|FF15|TIM|05 16 32|
|836E|TESS|FF1E|CAROLE|04 14 00|
|8377|BARRY|FF27|CHRIS|04 11 32|
|8380|KEV|FF30|MARK|03 0F 00|
|8389|POPPI|FF39|SIMON|03 0C 32|
|8392|RACHEL|FF42|STEVEN|02 0A 00|
|839B|PAUL|FF4B|HUW|02 07 32|
|83A4|ALI|FF54|JOE|01 05 00|
|83AD|SIMON|FF5D|SAM|01 02 32|

## Bank 2: license text and display commands

* 804B–B7A7 / 8054–B7B0 +9 except operands. B7A8/B7B1 six parallel arrays grow 53→56 elements each. Changed descriptors below include all changed content, size, mode or screen positions; unchanged descriptors can still have moved source pointers. `PPU width×rows text` or pair data. Padding indicated by lengths. Screen X is a byte index, NOT the glyph descriptor offset.


|X|USA src → PPU / tiles|EU src → PPU / tiles|
|---|---|---|
|13|BAA5 → 21CB / 11 `LICENSED BY`|BAC2 → 21C5 / 22 `LICENSED BY NINTENDO. `|
|15|BAB1 → 2204 / 24 `NINTENDO OF AMERICA INC.`|BAD7 → 2204 / 1 blank|
|16|BAE4 → 22A8 / 18 `RARE COINZIT, INC.`|BAF4 → 22A5 / 24 `RARE Q RARE COINZIT,INC.`|
|2E|BAA5 → 2385 / 23 `LICENSED BY NINTENDO OF`|BAC2 → 23A6 / 23 `LICENSED BY NINTENDO.  `|
|34|BABD → 23AA / 12 `AMERICA INC.`|BAD8 → 23A4 / 1 blank|
|35|—|BAD9 → 22C3 / 27 `PROGRAM AND AUDIO VISUAL BY`|
|36|—|BAF4 → 2305 / 24 `RARE Q RARE COINZIT,INC.`|
|37|—|B9D7 → 23F0 / 8 pairs|

* B8E6/B901 text pool; EU B9D7 `08 05` additional pair before former B9BC. At BAB9/BAD6 ` OF AMERICA INC.` becomes `.  `; BAE4/BAF4 `RARE COINZIT, INC.` → `RARE Q RARE COINZIT,INC.`. Q/Z are overwritten font slots (slash/hyphen). BAF6–BD2E / BB0C–BD44 +16 hex. EU BD45 `92 BD 01 10 01` new glyph descriptor X=B4, data BD92 `03 06 0C 18 30 60 C0 00`. BD2F/BD4A first bitmap group, BD77/BD9A onwards +23. FF50/FF73 to tail = FF padding. No changes to decoded course NT/attribute/OAM rows, entity records or paths; split row pointer low/high bytes must both relocate (e.g. Ultimate borrows E2DE from Aerial). B044/B047 is another three-way split table.

## Bank 3: actual audio delta

* 8048/8051 +9. Queue at A2D6,A2DE / A2DF,A2E7 uses D1 instead of D3. A30C/A315 F9→02 and A317/A320 A9→AA form A9F9/AA02 (song table), **not pitch**. A4F8/A501 drops `AD CA 05 F0 20`; A546/A54A drops `F0 19 AD CA 05` leaving `F0 14` as the branch on overlay status; A56C/A56B drops `AD CA 05 F0 28`. The US $05CA music-output guard is removed; see pause and $4015 edits. A5AC/A5A6 still starts by polling once.
* A5AF/A5A9 inserts **15 bytes** `20 B8 A5 AD 60 05 18 69 33 8D 60 05 B0 01 60`. JSR the normal body, accumulate 51/256, branch on carry over RTS to that same body at A5B8. The music-branch displacement A5E4/A5ED C4→B5 crosses this insertion. From A5AF/A5B8 to FF16/FF1F +9 again. No change to command meanings, song dividers, period words, SFX event data or song material after addressing. The only unequal bytes fetched by the graphics streams are from the Practice read into relocated audio code, not a repainted sprite set. FF17/FF20 to tail padding.

## Source blueprint

1. Require exactly one build symbol. Region-guard header bytes, bus-safe prefix, copyright macro and top stubs. Select export offsets by `EXPORT_BASE + 3*index` with `EXPORT_BASE=$00/$14`; export addresses are relative to $8000, not file starts. Keep the extra EU ranking entry last in bank 1. Put the common dispatch slab at FF69/FF80, not a hardcoded FF80 for both. Assert post-store PC positions FFA6/FFAE, FFB5/FFBD, FFC9/FFD2 and vectors FFFA in all four copies.
2. Use shared labels for each local target (including suffix-sharing records), `<`/`>` arrays for split tables, genuine absolute addressing for e.g. `$0044,Y`, symbolic RAM aliases **per use**. Tested relocation groups include US `$C5→C3, CA–D2→C8–D0, D3–D6→D1–D4, D7–DA→D5–D8, DB–DD→D9–DB, DE–FF→DC–FD` for affected variables, not a global byte substitution. EU FE now remembers $03. `$0565,0575,057D,0585,058D,0595,059D,05A1,05A5,05A9,05B9,05C1,05C9..CE` references move +1 where observed; e.g. `$0560` new accumulator, `$05CA` in EU now frame selector rather than US audio gate. Leave $066F etc. alone. Recompute relative branches. Keep zero-source/table holes intact.
3. Guard only code/data edits described above, not relocation-only runs. Separate the rankings and three relocated bank 1 small tables; keep a single set of names per version and common score tuples. Generate six bank 2 columns from regional records; insert B4 and slash only for EU. Bank 3 command, note, song, SFX and graphics tables use labels, with only the three guards, queue offsets, tick wrapper and address arithmetic differing. Assert resource overlaps; do not emit two copies to satisfy two pointers.
4. Exact conditional shape for the tick (conceptual names):

```asm
AudioTick:
    jsr PollMailbox
.ifdef VERSION_EU
    jsr UpdateChannels
    lda palPhase
    clc
    adc #$33
    sta palPhase
    bcs UpdateChannels
    rts
.endif
UpdateChannels:
    lda songTableEndOffset
    ; common body
```

## Executable byte ledger

Run this Python block from the repository root. It only reads the authenticated originals. `US:EU` landmarks are **half-open** (10000 = end); repeated coordinate means insertion/deletion. Unequal spans are the regional blocks, not necessarily different at every byte. Equal spans have a constant PC delta. The output shows *every* replacement and aligned change with bank, PC on both sides and exact old/new hex, including relocated operands, padding and empty sides. This is a byte-accounting check, not an assembler, a patch file, or a claim that every replacement is a functional change.

```python
from pathlib import Path
from hashlib import sha256
from itertools import groupby

def load(region, expected):
    data = Path(f'Marble Madness ({region}).nes').read_bytes()
    assert len(data)==131088 and sha256(data).hexdigest()==expected
    return data
u = load('USA','1cb316770b2127666b412034a508f8209c1f1520a2bf751fea8fb300628cd91d')
e = load('Europe','745ae21fda204bf921a10e4e61a8104b12b0b72f3d989f17727694600421d06c')
for i in range(16):
    if u[i]!=e[i]: print('header', f'{i:02X} {u[i]:02X} -> {e[i]:02X}')
tail = """
FF69:FF80 FF77:FF8E FF7A:FF92 FF80:FF98 FF84:FFA1 FF87:FFA4 FF9C:FFA4 FFBA:FFC2 FFBD:FFC6
FFCC:FFD5 FFF3:FFF1 FFF7:FFF7 10000:10000
"""
banks = [
    """ #0
8000:8000 8008:8008 802F:8030 80B4:80B5 80FC:80F5 8159:8152 8159:8157 81FC:81FA 8208:8205
8227:8224 8257:824B 835C:8350 83B6:8350 83BD:8357 83C2:835A 83DD:8375 83E3:837A 83E6:837A
83EF:8383 83FA:8383 841F:83A8 8422:83A8 8431:83B7 843D:83BC 845C:83DB 8461:83DE 8466:83E3
8466:83E8 846E:83F0 8470:83F0 8479:83F9 8479:8401 849B:8423 849E:8428 8566:84F0 8566:84F3
8A95:8A22 8A95:8A2A 8ABC:8A51 8AC7:8A51 903D:8FC7 903F:8FC7 90B4:903C 90B4:903F 929B:9226
92A0:9226 9304:928A 9313:929C 9369:92F2 9369:92F5 9456:93E2 9456:93E5 94B6:9445 94B6:9448
9A44:99D6 9A48:9A10 9A99:9A61 9A99:9A66 9AF4:9AC1 9AFA:9AD1 9B16:9AED 9B20:9AF0 9B29:9AF9
9B38:9B07 9B91:9B60 9B91:9B64 9B9C:9B6F 9B9C:9B73 9BA9:9B80 9BA9:9B84 9FBD:9F98 9FC3:9FA8
9FE4:9FC9 9FEE:9FD1 A35F:A342 A38A:A34E A3D5:A399 A3D7:A399 A3DE:A3A0 A3E6:A3C8 A7C1:A7A3
A7C7:A7A6 AEA3:AE82 AEA5:AE82 B993:B970 B995:B970 B9AB:B986 B9AD:B986 BA2D:BA06 BA2F:BA06
BC0E:BBE5 BC10:BBE5 C03A:C00F C03B:C016 C112:C0ED C116:C0ED C3AF:C386 C3AF:C38F C508:C4E8
C509:C4E8 ED66:ED45 ED75:ED60 EDEC:EDD7 EDEE:EDD7 EE13:EDFC EE13:EDFE F51D:F508 F525:F511
F97D:F969 F97D:F96F F98B:F97D F98B:F984 FBDC:FBD5 FBE3:FBD5 FBED:FBDF FBED:FBE0 FC9D:FC90
FCA0:FCA0 FCA7:FCA7 FCA7:FCAB FCB1:FCB5 FCB6:FCB9 FCE8:FCEB FCE8:FCF1 FE0B:FE14 FE0B:FE18
FE24:FE31 FE24:FE3B FE41:FE58 FE42:FE58 FE76:FE8C FE76:FE91 FE85:FEA0 FE91:FEB3 FEC2:FEE4
FEC3:FEEB FEE9:FF11 FEEB:FF11 FF59:FF7F
    """,
    """ #1
8000:8000 8000:8014 801B:802F 8056:804E DD6F:DD67 DD74:DD67 DD80:DD73 DD82:DD83 DD9F:DDA0
DD9F:DDA4 F6F8:F6FD F8F8:F8F8 F900:F900 FF00:FF00
    """,
    """ #2
8000:8000 8000:8014 8024:8038 804B:8054 B7A8:B7B1 B7DD:B7E9 B812:B821 B847:B859 B87C:B891
B8B1:B8C9 B8E6:B901 B9BC:B9D7 B9BC:B9D9 BAB9:BAD6 BAC9:BAD9 BAE4:BAF4 BAF6:BB0C BD2F:BD45
BD2F:BD4A BD77:BD92 BD77:BD9A FF50:FF73
    """,
    """ #3
8000:8000 8000:8014 8021:8035 8048:8051 A4F8:A501 A4FD:A501 A546:A54A A54B:A54A A56C:A56B
A571:A56B A5AF:A5A9 A5AF:A5B8 FF17:FF20
    """,
]
for bank, desc in enumerate(banks):
    desc = desc.split('\n',1)[1]   # discard bank annotation
    a = [tuple(int(v,16) for v in pair.split(':')) for pair in (desc+tail).split()]
    assert a[0]==(32768,32768) and a[-1]==(65536,65536)
    off = 16+bank*32768-32768
    blocks=runs=diff=old=new=shared=0
    def emit(tag,s,t,x,y):
        print(bank,tag,f'{s:04X}:{t:04X}',x.hex() or '-', '->',y.hex() or '-')
    for (s,t),(p,q) in zip(a,a[1:]):
        assert p>=s and q>=t
        x,y=u[off+s:off+p],e[off+t:off+q]
        if len(x)!=len(y):
            emit('block',s,t,x,y)
            blocks+=1; old+=len(x); new+=len(y)
        else:
            for changed,indices in groupby(range(len(x)),lambda i:x[i]!=y[i]):
                g=list(indices); i,j=g[0],g[-1]+1
                if changed:
                    runs+=1; diff+=j-i
                    emit('run',s+i,t+i,x[i:j],y[i:j])
                else: shared+=j-i
    assert old+diff+shared==new+diff+shared==32768
    print('total',bank,len(a)-1,blocks,old,new,runs,diff,shared)
```

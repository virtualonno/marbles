# Marble Madness: static resource and driver map

Sources: the two authenticated cartridge images only (digests and alignment in [regional map](usa-vs-europe.md)). Hex CPU addresses, inclusive ranges; USA unless paired USA/EU. Sizes and counts decimal; X, Y, IDs, raw bytes and PPU addresses hex. `bank:address` maps to file offset `16 + bank*32768 + address-$8000`. Words little-endian except explicit high/low PPU writes. Labels describe observable use, not recovered source names.

## 1. Graphics and screen building

The header declares eight 16 KiB PRG units, no CHR units, and CHR RAM shift 7 (`64 << 7` = 8192). The game clears it at 0:FF41. There is **no universal unpacker**. In particular, do not decode a row containing FF with the CHR codec. This is a directory-driven inventory: aliases, overreads and shared suffixes are intentional in the tables below, not disjoint allocation claims.

```mermaid
flowchart LR
    subgraph ROM["PRG-ROM graphics and screen sources"]
        B3BLK["Bank 3 upload_ppu_block (25 descriptors: 20 RLE + 5 raw)"]
        B3CRS["Bank 3 upload_course_patterns (6 sparse tile streams, 1,091 records)"]
        B2GLY["Bank 2 upload_chr_mode_zero/ff/one (36 USA / 37 EU 1-bpp + ASCII dict)"]
        B0STR["Bank 0 runtime VBlank: nmi_pattern_step (211 transfers), unpack_actor_patterns (80 B), upload_animated_planes (96 B)"]
        B1MRB["Bank 1 build_marble_patterns + $0700/$0728 mask kernel + upload_pattern_1840"]
        B0NT["Bank 2 screens/scroll_decoder + Bank 0 drain_rectangle_stack (101 dynamic NT rects)"]
    end

    subgraph STAGE["WRAM staging buffers"]
        P1["$0110 ram_pattern_buffer and $0100 stack rect queue"]
        ROW["$0310 ram_scroll_row (32 B) and $0330 attributes (8 B)"]
        MRB["$066F ram_marble_chr (64 B) and $06AF ram_marble_aux_chr (32 B)"]
        HUD["$0300 ram_hud_tile (16 B from Bank 3 build_hud_digits)"]
    end

    subgraph PPU["PPU VRAM ($0000-$3F1F)"]
        CHR0["$0000-$0FFF BG pattern table (4 KiB CHR-RAM)"]
        CHR1["$1000-$1FFF Sprite pattern table (4 KiB CHR-RAM)"]
        NT["$2000-$23FF Single-screen CIRAM nametables + attributes"]
    end

    B3BLK --> CHR0
    B3BLK --> CHR1
    B3BLK --> NT
    B3CRS --> CHR0
    B2GLY --> CHR0
    B2GLY --> CHR1
    B0STR --> P1 --> CHR0
    B0STR --> P1 --> CHR1
    B1MRB --> MRB --> CHR1
    B1MRB --> CHR1
    HUD --> CHR1
    B0NT --> ROW --> NT
    B0NT --> P1 --> NT
```

**Counting rule.** Pattern/patch inventory: 25 non-null five-byte records in bank 3 (20 run-coded and five raw, one of the former targets NT), six sparse lists (1,091 tile writes), 36/37 bank 2 one-bit descriptors, 211 bank 0 scroll transfers and 15 distinct object stream starts: **293 USA / 294 EU** entries by this convention, not that many disjoint assets. Separate from those counts: marble/mask frames, HUD updates, 101 NT rectangle references, 53/56 screen commands and six course maps.

### PPUDATA write inventory

Scanned all four PRGs for absolute store operands `07 20` and checked the surrounding instructions. Same **132** sites per build: 112 + 4 + 9 + 7. These are opcode PCs, not the addresses of the operands. `a..b/n` = inclusive progression by n bytes. Reads for skips and buffered reads are not writes. The following tables trace their sources; no indirect MMIO writes are assumed.


|B|USA|EU|source / role|
|---|---|---|---|
|0|8051|8052|overlay attribute prefix ($53),Y|
|0|80A9|80AA|clear first 32 NT bytes|
|0|8123, 8148, 8179, 817E|811C, 8141, 8177, 817C|overlay tiles, zero spans and fixed $3F0E colors|
|0|81C4|81C2|copy PPU row via $0310/$05D1 to other single screen|
|0|81E8..81F4/6|81E6..81F2/6|$3F0D triplet from FAA2/A8/AE + course|
|0|82F2, 82FA..830C/9, 8316, 831B, 8331, 8338, 833B|82E6, 82EE..8300/9, 830A, 830F, 8325, 832C, 832F|ranking digits and names from $060C, then 3:AA81|
|0|9072|8FFA|append player digit to name prompt|
|0|908B, 90A7|9013, 902F|$066F cursor → $1F80, $0600 names → $22ED|
|0|9275, 927B|9200, 9206|ranking palette animation F820/F818|
|0|938D|9319|seed $1C00 and $1C08 with E0|
|0|99B2..99DC/6|9944..996E/6|3:9D8D planes from $0110|
|0|9A28..9A3A/6|99BA..99CC/6|($66),Y → $65:$64|
|0|9A59..9A81/4|9A21..9A49/4|PLA stack rectangle rows|
|0|C53A..C54F/7|C519..C52E/7|scroll patch, $0110|
|0|C57B..C585/5, C594..C59E/5, C5B0..C5BA/5, C5C9..C5D3/5|C55A..C564/5, C573..C57D/5, C58F..C599/5, C5A8..C5B2/5|immediate palette triplets, see below|
|0|F5A6, F5C9, F5CE, F5DA, F5E7, F5EF|F592, F5B5, F5BA, F5C6, F5D3, F5DB|results decimal tiles / F605 suffix / blanks|
|0|F622, F639|F60E, F625|two seven-byte results fields $0100/0107|
|0|F833|F81F|palette F818 indexed by 92A6 + base|
|0|FA43, FA7A|FA3C, FA73|mark NT cell FF and patch tile at $0FF0|
|0|FA9A|FA93|palette FAB4,Y|
|0|FC00|FBF3|clear 1024 bytes at $2000|
|0|FCC2|FCC5|restore NT cell from $3B|
|0|FD34..FD5E/6|FD3D..FD67/6|marble $066F → $1Fxx|
|0|FD7A..FDA4/6|FD83..FDAD/6|$06AF → $18xx|
|0|FDBF..FDE9/6, FE02|FDC8..FDF2/6, FE0B|reverse $0310 row, then $0330 attributes|
|0|FF0C..FF36/6|FF32..FF5C/6|HUD digits $0300 → $1Cxx|
|0|FF4F|FF75|clear pattern RAM|
|1|DD50..DD62/6|DD48..DD5A/6|64 raw bytes via ($26),Y → $1840|
|2|B75F, B76F, B799|B768, B778, B7A2|text, raw, count/value NT|
|2|BBCC, BBEC..BC16/14, BC42|BBE2, BC02..BC2C/14, BC58|mono bitmap planes / glyph lists|
|3|8D0A|8D13|raw tiles|
|3|9B76, 9B9A|9B7F, 9BA3|literal and run|
|3|AAAD, AABD, AACC|AAB6, AAC6, AAD5|score digits and separator|
|3|D8E4|D8ED|sparse course tiles|

### Bank 3: five-byte directory and two run readers

`8000→8CDC / 8014→8CE5`, directory `8D23–8DA4 / 8D2C–8DAD`. X is already **five times** the index. `src.lo,src.hi,dest.hi|flags,dest.lo,count16`. Bit 7 of the third byte selects runs (9B68/9B71); otherwise copy 16 bytes at a time (8D06). X=78 skips address setup; 2:B6DE supplies the address. X=73 is five zeroes, not a valid zero-length command. 0:92CB–938D loads common, then course-dependent, then HUD assets. Later writes overwrite parts of earlier ones.

Verification decoder, with `b` indexed by CPU address (prefix the bank with 32768 zero bytes). The fixed reader stops **during** the last run if necessary. At 9BA6 the count continues across a 16-byte boundary. 0:F4C7 uses the same token interpretation into RAM with a different output counter.

```python
def runs(b,p,limit=None):
    out = bytearray()
    while True:
        v = b[p]; p += 1
        n = 1
        if v in (0,255):
            n = b[p] or 256; p += 1
        for _ in range(n):
            if limit is None and len(out)%17 == 0 and not v:
                return p,out
            out.append(v)
            if len(out)==limit: return p,out
```


|X|USA|EU|in|out|PPU|mode / use|
|---|---|---|---|---|---|---|
|00|C9AA–D6C6|C9B3–D6CF|3357|4080|0010|R common course BG|
|05|A0C7–A2EC|A0D0–A2F5|550|768|1010|R Practice OBJ|
|0A|AD60–AFDF|AD69–AFE8|640|640|1D00|raw HUD time digits|
|0F|BBE4–BC93|BBED–BC9C|176|176|1C10|raw HUD/common|
|14|92D2–95C0|92DB–95C9|751|848|1200|R Aerial extra|
|19|A1B2–A2CF|A1BB–A2D8|286|288|1930|R common OBJ|
|1E|D6B6–D7C9|D6BF–D7D2|276|304|1690|R common OBJ|
|23|99E6–9B67|99EF–9B70|386|496|1200|R Intermediate/Ultimate extra|
|28|D7CA–D87E|D7D3–D887|181|208|13F0|R Beginner/Intermediate/Ultimate extra|
|2D|9984–99E5|998D–99EE|98|112|1610|R common OBJ|
|32|8E65–8EA4|8E6E–8EAD|64|64|1610|raw Ultimate extra|
|37|9974–9983|997D–998C|16|16|0990|raw UI|
|3C|990E–9926|9917–992F|25|48|1A70|R HUD|
|41|9927–9943|9930–994C|29|48|1AF0|R HUD|
|46|9944–9958|994D–9961|21|32|1B50|R HUD|
|4B|9959–9973|9962–997C|27|48|1BC0|R HUD|
|50|9862–990D|986B–9916|172|192|1200|R Practice extra|
|55|96A2–96E5|96AB–96EE|68|128|14C0|R Beginner extra|
|5A|96E6–9861|96EF–986A|380|496|1010|R Beginner|
|5F|964B–97A4|9654–97AD|346|496|1010|R Intermediate|
|64|949C–964A|94A5–9653|431|496|1010|R Aerial|
|69|9035–92D1|903E–92DA|669|752|11F0|R Silly|
|6E|8EEC–903A|8EF5–9043|335|512|1010|R Ultimate|
|78|8E95–8EEB|8E9E–8EF4|87|320|caller|R logo NT|
|7D|8DA5–8E64|8DAE–8E6D|192|192|1F00|raw results|


|course|USA|EU|in|tile records|out|
|---|---|---|---|---|---|
|0|FF15–FF16|FF1E–FF1F|2|0|0|
|1|F460–FF16|F469–FF1F|2743|181|2896|
|2|E5CA–F45F|E5D3–F468|3734|238|3808|
|3|AFE0–BBE3|AFE9–BBEC|3076|208|3328|
|4|BC94–C9A9|BC9D–C9B2|3350|233|3728|
|5|D935–E5C9|D93E–E5D2|3221|231|3696|

The second table uses `800C→D87F / 8020→D888`, `D929 / D932` indexed by twice $34. First copy 32 bytes at D909/D912 to $0760 (OAM template used at ABE8). Decode without a limit. Each record is **nonzero tile number followed by 16 planar bytes**, not a contiguous page; D8DC sets PPUADDR to `number << 4`. The sparse reader also executes DEX when a literal finishes a record; X is reused as the run counter. Replaying this extra decrement gives the same six endpoints. Do not treat it as a stable tile count. A zero in the index slot returns through D906. Practice points at the trailing `00 00` of Beginner. All six streams agree after relocation; within each no nonzero ID repeats. For example D935 starts `01 FB FD FE…`, not a page length. Ultimate includes tile FF.

Checks / traps:

* 00 begins with 255 tiles, not 256; its consumed tail overlaps 1E. Descriptor offset `X = 05` (source label `ppu_block_01`, distinct from `X = 19` / label `ppu_block_05`) genuinely reads `235 + 286 + 29 = 550` bytes through `A2EC` into `audio_poll_request` in `src/bank3/audio_engine.s` (`48 × 16 = 768` output bytes at PPU `$1010`–`$130F`; final bytes `… D3 CA 30 0A CA 30 0A CA 30 0A 4C 70 A3 60 4C`, EU `D1` and `79` instead of `D3` and `70`, with PPU `$130C` receiving the relocated `JMP` low operand `$70`/`$79`). Don't allocate those bytes twice. 6E and 78 would give 521 and 380 bytes if the last token were not clipped. 78 starts `27 28 00 18 29 2A …`; it writes ten rows, **not** the nominal 15×9 in the bank 2 descriptors.
* A tile pixel at `(x,y)` is `((t[y]>>(7-x))&1) | (((t[8+y]>>(7-x))&1)<<1)`. Raw 2:BE51 is `00 7C C6 C6 FE C6 C6 C6`: A has a blank top, five set pixels on row 1 and seven across row 4. In bank 2 mode 00 plane 1 is zero, in mode 01 both planes match. The text check below decodes the title overlays using the generated glyph indices.

### Bank 2: one-bit sources

`8015/18/1B` enter BB95/98/9B (EU `8029/2C/2F` → BBAB/AE/B1). BIT-absolute skips embedded LDA immediates: modes 00/FF/01 = bits then zeros, zeros then bits, duplicate bits. Directory BC7B–BD2E / BC91–BD49, same five fields but no high-bit flag. Read 8 bytes per tile, EOR $14 (initialized zero). In **FF only**, offsets 05,14,19,1E,23,28,A5 are NUL-ended ASCII dictionaries, not glyph rasters. BC2F indexes `BE49+8*(ch-$40)` modulo 256 in X, ignoring count; after Y reset destination to $14E0, K to $1840, T with negative descriptor offset to $1800. Even the terminator gets eight preceding zero writes. Input sizes for these refer to the index stream, not the shared glyphs. EU adds the diagonal stroke `03 06 0C 18 30 60 C0 00`.


|X|USA|EU|in|out|PPU|source|
|---|---|---|---|---|---|---|
|00|BE49–BF20|BE6C–BF43|216|432|1A50|bits|
|05|BDF3–BDFA|BE16–BE1D|8|120|18C0|`PRACTIE`|
|0A|BE29–BE48|BE4C–BE6B|32|64|17C0|bits|
|0F|BE51–BFB0|BE74–BFD3|352|704|0010|bits|
|14|BDFB–BE01|BE1E–BE24|7|104|18D0|`BEGINR`|
|19|BE02–BE0A|BE25–BE2D|9|136|18B0|`INTERMDA`|
|1E|BE0B–BE10|BE2E–BE33|6|88|18E0|`AERIL`|
|23|BE11–BE20|BE34–BE43|16|248|18F0|`SILYEVRTHNGKOUW`|
|28|BE21–BE28|BE44–BE4B|8|120|18C0|`ULTIMAE`|
|2D|BDDF–BDE6|BE02–BE09|8|16|1680|bits|
|32|BD87–BDDE|BDAA–BE01|88|176|1560|bits|
|37|BD77–BD86|BD9A–BDA9|16|32|0970|bits|
|3C|BE61–BE68|BE84–BE8B|8|16|1BF0|bits|
|41|BD6F–BD76|BD8A–BD91|8|16|01A0|bits|
|46|BD67–BD6E|BD82–BD89|8|16|0180|bits|
|4B|BD37–BD4E|BD52–BD69|24|48|1900|bits|
|50|BD4F–BD66|BD6A–BD81|24|48|18D0|bits|
|55|BD57–BD5E|BD72–BD79|8|16|00A0|bits|
|5A|BE49–BE50|BE6C–BE73|8|16|00B0|bits|
|5F|BF21–BF38|BF44–BF5B|24|48|1200|bits|
|64|BE51–BE58|BE74–BE7B|8|16|1A60|bits|
|69|BE71–BE88|BE94–BEAB|24|48|1AA0|bits|
|6E|BE89–BE98|BEAC–BEBB|16|32|1AD0|bits|
|73|BEB1–BEC8|BED4–BEEB|24|48|1B20|bits|
|78|BED9–BEF0|BEFC–BF13|24|48|1B70|bits|
|7D|BEF1–BF00|BF14–BF23|16|32|1BA0|bits|
|82|BFB9–C1C0|BFDC–C1E3|520|1040|0270|bits|
|87|BF39–BF50|BF5C–BF73|24|48|1230|bits|
|8C|BF51–BF68|BF74–BF8B|24|48|1260|bits|
|91|BF69–BF78|BF8C–BF9B|16|32|1290|bits|
|96|BF81–BFB8|BFA4–BFDB|56|112|01E0|bits|
|9B|BE51–BFB0|BE74–BFD3|352|704|0680|bits|
|A0|BE51–BFB0|BE74–BFD3|352|704|0A00|bits|
|A5|BDE7–BDF2|BE0A–BE15|12|184|1F80|`WONLASTRCE@`|
|AA|BDDF–BDE6|BE02–BE09|8|16|18A0|bits|
|AF|BD2F–BD36|BD4A–BD51|8|16|01A0|bits|
|B4|—|BD92–BD99|8|16|0110|EU only|

### Bank 2: screens and ASCII strings

`8012→B6EC / 8026→B6F5`. Six byte arrays: width, mode|rows, PPU low, PPU high, source low, source high. USA B7A8/B7DD/B812/B847/B87C/B8B1 (53 entries); EU B7B1/B7E9/B821/B859/B891/B8C9 (56). X increments across calls (0:9065). Zero source high delegates to bank 3. $80 text converts one input per tile; $00 raw; $40 uses successive `(count,value)` pairs to fill **one width**, returning directly at B7A5. Otherwise rows advance the PPU destination by $20. The 9 USA and 10 EU pair streams all sum exactly to width. Strings use dimensions, not NUL; blank means spaces. IDs 26 and 29 etc. contain real alternate-font keys; do not silently fix spelling or punctuation.


|X|USA source, PPU, in→out|EU source, PPU, in→out|kind / stored bytes|
|---|---|---|---|
|00|BB63–BB6E 21CA 12→12|BB79–BB84 21CA 12→12|`HIGH ROLLERS`|
|01|BB85–BB86 23C0 2→32|BB9B–BB9C 23C0 2→32|pairs|
|02|3:78 20B1 87→320|3:78 20B1 87→320|logo|
|03|BB5B–BB62 224C 8→8|BB71–BB78 224C 8→8|`1 PLAYER`|
|04|BB52–BB5A 228C 9→9|BB68–BB70 228C 9→9|`2 PLAYERS`|
|05|BB46–BB51 23E0 12→32|BB5C–BB67 23E0 12→32|pairs|
|06|BB3B–BB45 230B 11→11|BB51–BB5B 230B 11→11|`PRESS START`|
|07|BB30–BB3A 230B 11→11|BB46–BB50 230B 11→11|blank|
|08|BB1E–BB37 2367 26→26|BB34–BB4D 2367 26→26|`   % 1984 TENGEN          `|
|09|BB18–BB1A 224A 3→3|BB2E–BB30 224A 3→3|raw|
|0A|BB1B–BB1D 224A 3→3|BB31–BB33 224A 3→3|raw|
|0B|BAF6–BB0F 20C3 26→26|BB0C–BB25 20C3 26→26|`M I L T O N  B R A D L E Y`|
|0C|BB10–BB17 210C 8→8|BB26–BB2D 210C 8→8|`PRESENTS`|
|0D|BB6F–BB72 23D0 4→32|BB85–BB88 23D0 4→32|pairs|
|0E|3:78 2151 87→320|3:78 2151 87→320|logo|
|0F|BA3F–BA56 2024 24→24|BA5C–BA73 2024 24→24|`   TM X % 1984 TENGEN   `|
|10|BA57–BA72 2062 28→28|BA74–BA8F 2062 28→28|`DISTRIBUTED UNDER LICENSE BY`|
|11|BA73–BA88 20C5 22→22|BA90–BAA5 20C5 22→22|`MILTON BRADLEY COMPANY`|
|12|BA89–BAA4 2142 28→28|BAA6–BAC1 2142 28→28|`A SUBSIDIARY OF HASBRO, INC.`|
|13|BAA5–BAAF 21CB 11→11|BAC2–BAD7 21C5 22→22|`LICENSED BY` → `LICENSED BY NINTENDO. `|
|14|BAC9–BAE3 2263 27→27|BAD9–BAF3 2263 27→27|`PROGRAM AND AUDIO VISUAL BY`|
|15|BAB1–BAC8 2204 24→24|BAD7–BAD7 2204 1→1|`NINTENDO OF AMERICA INC.` → blank|
|16|BAE4–BAF5 22A8 18→18|BAF4–BB0B 22A5 24→24|`RARE COINZIT, INC.` → `RARE Q RARE COINZIT,INC.`|
|17|BA2A–BA3E 2086 21→21|BA47–BA5B 2086 21→21|`ENTER THE RANK OF THE`|
|18|BB63–BB6E 20AB 12→12|BB79–BB84 20AB 12→12|`HIGH ROLLERS`|
|19|B9C6–B9CC 20AC 7→7|B9E3–B9E9 20AC 7→7|`PLAYER `|
|1A|B9CD–B9DC 20E8 16→16|B9EA–B9F9 20E8 16→16|`ENTER YOUR NAME.`|
|1B|B9DD–B9EF 2166 19→19|B9FA–BA0C 2166 19→19|`A  B  C  D  E  F  G`|
|1C|B9F0–BA02 21C6 19→19|BA0D–BA1F 21C6 19→19|`H  I  J  K  L  M  N`|
|1D|BA03–BA15 2226 19→19|BA20–BA32 2226 19→19|`O  P  Q  R  S  T  U`|
|1E|BA16–BA29 2286 20→20|BA33–BA46 2286 20→20|`V  W  X  Y  Z 345678`|
|1F|B9C0–B9C5 23C8 6→40|B9DD–B9E2 23C8 6→40|pairs|
|20|B9BE–B9BF 23C8 2→8|B9DB–B9DC 23C8 2→8|pairs|
|21|B9BC–B9BD 23F0 2→8|B9D9–B9DA 23F0 2→8|pairs|
|22|B9BC–B9BD 23F0 2→8|B9D9–B9DA 23F0 2→8|pairs|
|23|B92A–B938 2068 15→15|B945–B953 2068 15→15|`CONGRATULATIONS`|
|24|B939–B943 20AB 11→11|B954–B95E 20AB 11→11|`LEFT PLAYER`|
|25|B944–B94F 20AA 12→12|B95F–B96A 20AA 12→12|`RIGHT PLAYER`|
|26|B950–B973 20E7 36→36|B96B–B98E 20E7 36→36|`YOU HAVE COMPLETEDTHE ULTIMATE RACEJ`|
|27|B974–B986 2182 19→19|B98F–B9A1 2182 19→19|`BONUS FOR FINISHING`|
|28|B987–B995 21C6 15→15|B9A2–B9B0 21C6 15→15|`SEC LEFT X 1000`|
|29|B996–B9AA 2200 21→21|B9B1–B9C5 2200 21→21|`DIED    TIMES X Z1000`|
|2A|B9AB–B9AF 2250 5→5|B9C6–B9CA 2250 5→5|`TOTAL`|
|2B|B910–B929 23C0 26→48|B92B–B944 23C0 26→48|pairs|
|2C|B9B0–B9BB 22A9 12→12|B9CB–B9D6 22A9 12→12|`FINAL SCOREK`|
|2D|B90E–B90F 23E0 2→24|B929–B92A 23E0 2→24|pairs|
|2E|BAA5–BABB 2385 23→23|BAC2–BAD8 23A6 23→23|`LICENSED BY NINTENDO OF` → `LICENSED BY NINTENDO.  `|
|2F|B8E6–B8F8 20E6 19→19|B901–B913 20E6 19→19|`SELECT CONTROL TYPE`|
|30|B8F9–B8FF 21ED 7→7|B914–B91A 21ED 7→7|`A   90Z`|
|31|B900–B906 224D 7→7|B91B–B921 224D 7→7|`B   45Z`|
|32|B907–B90D 21ED 7→7|B922–B928 21ED 7→7|blank|
|33|B907–B90D 224D 7→7|B922–B928 224D 7→7|blank|
|34|BABD–BAC8 23AA 12→12|BAD8–BAD8 23A4 1→1|`AMERICA INC.` → blank|
|35|—|BAD9–BAF3 22C3 27→27|`PROGRAM AND AUDIO VISUAL BY`|
|36|—|BAF4–BB0B 2305 24→24|`RARE Q RARE COINZIT,INC.`|
|37|—|B9D7–B9D8 23F0 2→8|pairs|

### Bank 0: streamed CHR and palette changes

9E40/9E88 compare scroll against **big-endian** thresholds. Course offsets 9EE5/9EEB lead into triples at 9EF1/9F1E (EU subtract $25): `scroll.hi,scroll.lo,set` with negative set stopping the scroll at equality. A set changes $03 to 08 and loads $96 from C5EB[set]. Decrementing index `C5E2[set]+$96` selects one of **211** transfers. C5F4/C6C7 = PPU high/low; C79A = output size / 4; C86D/C940 = source low/high (all EU −$21). F49C→F4C7 expands to $0110; C51A writes in fours. End-of-set colors C56F (set 1) write `19 27 00` to 3F0D and `19 2A 0F` to 3F15; C5A4 (set 0) writes `00 1C 21` to 3F15 and `1C 2C 21` to 3F0D. Set 2 clears $9B/$BB. Source sizes below are unions; output sums descriptor counts. Includes sets whether or not selected in an ordinary run.


|set|indices|USA|EU|in (union)|out|USA palette sources → PPU|
|---|---|---|---|---|---|---|
|0|00–21|CA13–D03B|C9F2–D01A|1577|1776|—|
|1|22–39|D03C–D312|D01B–D2F1|727|768|—|
|2|3A–5E|D313–D8A7|D2F2–D886|1429|1744|—|
|3|5F–7D|DD44–E0F9|DD23–E0D8|950|1088|—|
|4|7E–99|A9AC–AEA2|A98B–AE81|1271|1448|ABAF→3F14, ABB3→3F04|
|5|9A–AE|8583–8800, DA05–DACC|8510–878D, D9E4–DAAB|838|1012|DAC9→3F14|
|6|AF–BF|8801–8A15|878E–89A2|533|624|—|
|7|C0–CA|F250–F456|F23B–F441|519|596|F453→3F14|
|8|CB–D2|E7D6–E919|E7B5–E8F8|324|436|E8F3→3F04|

0:BC95 selects the tile base from `BCBC[4*course + $0428,X]` and, on `(frame & 3) == $0428,X`, stores the slot at $07F4 (BCAF). When $07F4 selects an object instead, F457 folds `$0430,X-$17` (subtract $0B for values ≥$20, then 4 if result ≥$17) and doubles it to index words at EE1F–EE4C / EE0A–EE37. `dst=$1000 | ($0438,X << 4)`, `$66=$0110`, `$68=$50` **and** `JMP F4C1` stores A to $14. 23 entries, 15 starts. These are consumption windows for 80 writes, not guaranteed independent packets:


|index|USA|EU|in|
|---|---|---|---|
|00,15|EE4D–EE9C|EE38–EE87|80|
|01,08|EE8C–EED7|EE77–EEC2|76|
|02,09|EEC8–EF12|EEB3–EEFD|75|
|03,0A|EF05–EF4D|EEF0–EF38|73|
|04,0B|EF4E–EF9A|EF39–EF85|77|
|05,0C|EF9B–EFE7|EF86–EFD2|77|
|06,0D|EFE8–F033|EFD3–F01E|76|
|07,0E|F022–F079|F00D–F064|88|
|0F|F069–F0BC|F054–F0A7|84|
|10|F0AC–F0FE|F097–F0E9|83|
|11|F0EE–F126|F0D9–F111|57|
|12|F11F–F165|F10A–F150|71|
|13|F166–F1AC|F151–F197|71|
|14|F1AD–F1EC|F198–F1D7|64|
|16|F1ED–F23A|F1D8–F225|78|

### Bank 0: dynamic NT rectangles

8CE2/8C6C clips against 28 rows. Index Y selects world row at 8DBC, height:width nibbles at 8E21, NT high/low 8E86/8EEB, source low/high 8F50/8FB5 (EU −$76). **101** descriptors, grouped by identical windows below. 8D33 queues `PPU.hi,PPU.lo,width bytes` per row at $0100+$9C, wraps $23C0 to $2000 and handles the sprite-zero cell specially. 8DA4[2×width] picks the tail of 11 unrolled PLA/STA pairs; 9A44 uses SP=FF and $9A rows. These are raw tile IDs, not pattern planes. 3:9BB0 can edit queued bytes: X=2×(6+phase) from 0:A851, words 9BD2–9C2D / 9BDB–9C36, patch lists 9C2E–9D8C / 9C37–9D95. Each nonzero offset starts a write at $0100+offset; copy until zero, then next offset; zero offset ends.


|Y|USA|EU|W×H|in = out|
|---|---|---|---|---|
|00|A456–A475|A438–A457|8×4|32|
|01|A476–A495|A458–A477|8×4|32|
|02|A496–A4B5|A478–A497|8×4|32|
|03|A4B6–A4D5|A498–A4B7|8×4|32|
|04|A3E6–A41D|A3C8–A3FF|8×7|56|
|05|A41E–A455|A400–A437|8×7|56|
|06|A787–A79E|A769–A780|6×4|24|
|07|A73F–A756|A721–A738|6×4|24|
|08|A757–A786|A739–A768|8×6|48|
|09, 0D, 11, 15, 19, 1D, 21, 25, 29|A554–A592|A536–A574|9×7|63|
|0A, 0E, 12, 16, 1A, 1E, 22, 26, 2A|A593–A5D8|A575–A5BA|10×7|70|
|0B, 0F, 13, 17, 1B, 1F, 23, 27, 2B|A4D6–A514|A4B8–A4F6|9×7|63|
|0C, 10, 14, 18, 1C, 20, 24, 28|A515–A553|A4F7–A535|9×7|63|
|2C|A5D9–A610|A5BB–A5F2|8×7|56|
|2D|A611–A648|A5F3–A62A|8×7|56|
|2E|A649–A680|A62B–A662|8×7|56|
|2F|A681–A6B1|A663–A693|7×7|49|
|30|A6B2–A6DB|A694–A6BD|6×7|42|
|31|A6DC–A705|A6BE–A6E7|6×7|42|
|32|A706–A72F|A6E8–A711|6×7|42|
|33|A730–A73E|A712–A720|5×3|15|
|34|8C24–8C4D|8BAE–8BD7|6×7|42|
|35|8C4E–8C77|8BD8–8C01|6×7|42|
|36|8C78–8CA1|8C02–8C2B|6×7|42|
|37|E3E0–E402|E3BF–E3E1|7×5|35|
|38|E403–E41E|E3E2–E3FD|7×4|28|
|39|E41F–E436|E3FE–E415|6×4|24|
|3A, 3C|E437–E454|E416–E433|6×5|30|
|3B|E455–E46C|E434–E44B|6×4|24|
|3D, 3E|E46D–E499|E44C–E478|9×5|45|
|3F, 40|E49A–E4AD|E479–E48C|5×4|20|
|41, 42|E4AE–E4DA|E48D–E4B9|9×5|45|
|43, 44|E4DB–E527|E4BA–E506|11×7|77|
|45, 46|E528–E554|E507–E533|9×5|45|
|47, 48|E555–E58C|E534–E56B|8×7|56|
|49, 4A|E58D–E5B9|E56C–E598|9×5|45|
|4B, 4C|E5BA–E5E1|E599–E5C0|8×5|40|
|4D, 4E|E7BE–E7D5|E79D–E7B4|6×4|24|
|4F, 50|E5E2–E62E|E5C1–E60D|11×7|77|
|51|E62F–E642|E60E–E621|5×4|20|
|52|E643–E65B|E622–E63A|5×5|25|
|53, 54|E65C–E685|E63B–E664|7×6|42|
|55|E686–E699|E665–E678|4×5|20|
|56|E69A–E6AD|E679–E68C|4×5|20|
|57|E6AE–E6C1|E68D–E6A0|5×4|20|
|58|E6C2–E6D5|E6A1–E6B4|5×4|20|
|59, 5A|E6D6–E711|E6B5–E6F0|10×6|60|
|5B, 5C|E712–E741|E6F1–E720|8×6|48|
|5D, 5E|E742–E755|E721–E734|5×4|20|
|5F|E756–E773|E735–E752|6×5|30|
|60|E774–E791|E753–E770|6×5|30|
|61, 62|E792–E795|E771–E774|2×2|4|
|63, 64|E796–E7BD|E775–E79C|8×5|40|

### Other sources and RAM composition

* **Palettes:** 0:FA83/FA7C streams X from FAB4+Y to `$3F00+A`. 92CB uses 24 bytes per course (`9538/94CA = 00 18 30 48 60 78`), plus the common last 8 at FB74–FB7B/FB6D–FB74. UI/ranking FB44–FB63/FB3D–FB5C (925E; 825A uses first 16), name entry FB64–FB7B/FB5D–FB74 (901A). All 1:1. FAA2–FAB3/FA9B–FAAC are three arrays of six; F818–F827/F804–F813 are two cycles of eight. 92A6 chooses `(frame>>2)&7`. F9FF/FA43 reads a scrolling NT tile, substitutes FF, reads its 16 bytes, sets bit 7 in plane 1 at scanline `$21&7`, writes tile FF; FCC2 restores the NT byte. This is PPU feedback, not another ROM page.
* **Bank 1 marble:** DD74/DD67 schedules players, DD6B/DD63 gives low destination bytes. DDF7–DE5C computes a frame from position and height, with a special course-4 phase; E928–EA27/E92D–EA2C is the 256-index rotation lookup. DEFC–DF65/DF01–DF6A is 53 words (add $05 to referenced frame addresses). Decimal index groups and exact starts below. There is no common stored length. For DD35 raw reads use `[start,start+63]` (64→64), for DE7F `[start,start+31]` (32→64); CF70’s six-tile mask path can read through start+95 or from already composed RAM. Do not infer frame size from adjacent pointers.

|index|USA starts|EU starts|step (hex)|
|---|---|---|---|
|0–23|E4E8..E7C8|E4ED..E7CD|20|
|24–27|DF68..E088|DF6D..E08D|60|
|28–32|E1E8..E2E8|E1ED..E2ED|40|
|33–37|E0E8,E128,E158,E188,E1B8|E0ED,E12D,E15D,E18D,E1BD|40 then 30|
|38–42|E348,E3A8,E408,E468,E4A8|E34D,E3AD,E40D,E46D,E4AD|60 then 40|
|43–52|E7E8..E908|E7ED..E90D|20|

* DE7F builds four tiles from 32 bytes and DEBC/DEDC OR/XOR masks (64 bytes). CC0F, CCB8, CD75, CF70–D01B use 6×32 split visibility pointers D469/D529, then split shape pointers D8EC/D951, staging masks on page 1. D01C patches operands of code copied CBAD→$0700 by 9EAF. CF70 ANDs six tiles through the masks into $066F–06CE; D038 clears 96. 0:FD23/FD2C sends 64+32. Independently DD35/DD2D reads **64** from `word(DF34+$05C9)` (EU DF39+$05CA), so do not infer record lengths from pointer spacing. 0:907C reuses $066F for the name cursor.
* **Bank 3:** 9D8D/9D96 chooses one of eight 96-byte frames in 9DC7–A0C6/9DD0–A0CF via descending words 9DB7/9DC0, copies to $0110. 0:999D writes six high planes at $0E18 + 16i, another six at $0F08 + 16i; reads skip the other plane. 3:AC37 uses ACFC (100 packed decimal entries) and ten words ACDD–ACF0, digits 1–9,0 at AD60–AFDF in 64-byte steps. ACBD vicinity combines nibbles into $0300–030F, streamed by 0:FEFD. AAE2–AB99 converts base-100 $4A scores to $07CC with tiles C2–CB and separator C1. 0:9D3E places these as sprites. 0:82C8 handles ten 9-byte records (six ASCII name bytes + three score bytes); 3:AA81 renders decimal digits via ACFC, suppresses leading zeros and inserts tile 25. 0:F577 uses repeated subtraction for results instead.

## 2. Bank 3 audio

```mermaid
flowchart TD
    ENT["Entry: short_nmi (Bank 3 $FFB5/$FFBD) or Bank 0 call_audio_tick → audio_tick"]
    POLL["audio_poll_request: read 1 ZP slot zp_sound_requests[frame and 3] → ram_audio_pending_sfx[$10/$14/$18/$1C]"]
    CLK["audio_step_slots: beat clock (zp_audio_phase mod song_dividers, or Silly $28 fractional zp_tempo_fraction += zp_tempo_increment)"]
    PAL["VERSION_EU post-step: ram_pal_audio_phase += #$33 (bcs loops to audio_step_slots 51/256 calls)"]
    WALK["Walk 8 voice slots X = $00, $04 .. $1C (load pending SFX via load_effect_stream)"]
    KIND{"ram_audio_slots[X] sign"}
    MUS["Music slots $00-$0C (bit 7 set): on-beat decode note ($80-$FF via 81-word note_periods) or 19-opcode sequence_handlers ($00-$12); off-beat audio_update_modulators (bend/vibrato/fade/tremolo)"]
    SFX["SFX slots $10-$1C (positive ID): nibble divider (sbc #$10) → $00 mute/end, $01-$0F command, $10-$FF 2-byte (vol4, period11)"]
    APU["APU registers $4000-$400F (SQ1, SQ2, TRI, NOISE; active SFX slot X+$10 masks music slot X)"]

    ENT --> POLL --> CLK --> WALK --> KIND
    CLK -.->|"EU after 1st pass"| PAL
    PAL -.->|"Carry set (51/256)"| CLK
    KIND -->|"Negative (Music)"| MUS --> APU
    KIND -->|"Positive (SFX)"| SFX --> APU
```

### Calls and state

* **Hardware init is in bank 0**, 81FC/81FA, especially 822F (clears $4000–4017 descending), 8235 (`4010=C0,4017=80,4015=0F`). The four logical channels are pulse 1, pulse 2, triangle, noise. No fifth music/DPCM pointer.
* 0:F8F9/F8E5 stores Y in $B1, calls `800F→A300 / 8023→A309`. This is song start, not an SFX queue. Clear $B2, set $B3 from A2F5/A2FE. Multiply ID by 8 into $B1; high carry is implemented by `ID>>5` added to base high. Four words at A9F9/AA02 select streams. $B1 ends at `8*ID+8` (thus **28 = song 4**, not 5). For X=0,4,8,C initialize type 90, countdown 1, disable three modulation modes, read header via A3A7, then PC=stream+3 and duration mode FF.
* `8015→A2D0 / 8029→A2D9` services **one** mailbox `$D3+(frame&3)` (EU D1); clear nonzero slot, compare current SFX ID, place at `$0503+X` unless equal. X here is 10,14,18,1C. At A5D3 consume pending IDs via A375. `$0A` increments at 0:850B/8495; A2D0 itself does not advance it.
* `8012→A5AC / 8026→A5A6` tick. Bank 3 FFB5/FFBD calls directly only on the short NMI path ($03 negative); game paths explicitly call through 0:F902/F8EE, e.g. 9CDF. Not two automatic ticks per frame. Per iteration X walks **all eight** slots, stride four; 04A0=0 idle, negative music, positive effect. Music checks the matching effect at `$04B0+X`. US also tests $05CA; PAL removes those tests (regional map). Music state keeps advancing while overridden. A561 writes `$4000..3+X` in order (control high bits | level, sweep, timer low, high/length); A502 modulation refreshes low and control, high only on change. A685 ends music with 10 to control. Actual register meaning varies by channel. Effect writes index `$3FF0..3+X` or subtract 10 from X; do not model those as mapper registers.

RAM bases below are **plus X**, not one packed struct per channel. Modulation fields belong to the first four only. $B4/5 stream scratch, $B6–8 temporary index/address, $B9/BA fractional phase/increment.

|Base|Meaning and evidence|
|---|---|
|04A0..3|type or effect ID, remaining time (packed for effects), PC lo/hi; A322,A375,A523,A66A|
|04C0..3|APU control template, sweep, period low, length/high; A38C,A3A7,A561|
|04E0..3|return lo/hi, repeats left, pattern low; effect path reads +3 as Y (A60F)|
|0500..3|negative = read next duration; otherwise implicit value; level; volume delay/extent; pending effect|
|0520..3,0530|pitch oscillation extent/count, reload/count, signed step (A436)|
|0531..3|bend interval, level counter, bend counter|
|0540..3|bend steps remaining, delay, delta, negation count (A3EB)|
|0550..3|target/step, tremolo counter, volume mode, interval (A489)|

### Music grammar

Three-byte header = control, sweep, length/high. High-bit events are notes: `Y=(byte<<1)&FF`, read LE period at `A87D+Y`, OR high into `template & F8`. Note 80 (index zero) is period zero (rest-like, **not** a universal hardware mute); 80 followed by duration occurs e.g. AA54. Advance by one in short mode or two in explicit mode. Decrement time only on $B2=0 ticks. Zero duration wraps. Other ticks take A3D6 for pitch/level motion. Commands continue at A538 unless they jump, yield, terminate or take the note tail. A69E doubles opcode into the **19-word** A6B1–A6D6 table (EU +9). No general transpose command or separate instrument pointer bank evident. A stream walker following jumps, taking each repeat body once then its return, and tracking short/long mode reached **14 command IDs** (00,01,04–08,0A–0F,12), 64 repeat-call visits and 42 distinct targets across ten populated rows. Implemented does not imply used.

|op|handler|following bytes and operation|
|---|---|---|
|00|A685|end music; effect zero intercepted earlier|
|01|A757|lo hi: absolute jump, reset Y|
|02|A692|clear low bit of ID, continue at effect fetch A612|
|03|A6E6|increment Y, commit pointer via A66B and yield|
|04|A73C|three-byte inline header replacement, including level = control & 1F|
|05|A76A|count lo hi: save one return and target low, start pattern|
|06|A796|decrement count, repeat or return. Reconstitutes target high from PC and carry, **not** a general call stack. Count zero wraps.|
|07|A732|value: store in 0500; nonnegative suppresses duration bytes|
|08|A729|restore FF (long notes)|
|09|A6EA|byte offset into A719 four-register presets, write all four, take duration tail|
|0A|A7BB|extent, interval−1, magnitude: initial half-count, signed negative step, alternate sign|
|0B|A7E0|pitch oscillation off|
|0C/0D|A7F1/A7E9|two-step bend, FD/F7 delta with initial negation count 2|
|0E|A817|level: clear volume modulation and set `level OR 10`|
|0F|A828|delay−1, interval−1, target: step level by one toward target|
|10|A850|extent, interval−1, signed step: oscillate level|
|11|A874|clear volume modulation mode|
|12|A6D7|add 0A to $BA, overflow resets to 66|

### Songs and effects

Header PCs below are USA; add 9 for every nonzero EU PC and for each row address. Header sequence bytes start three bytes later. Explicit references: 0:A3A1 and A28B/A17F select course IDs, A046 follows sixth finish, 94CB initializes Practice, A324 follows timeout, 9D2A follows bonus award, 929B selects 0A in US ranking exit. No evidence for separate named title or high-score compositions; the presence of a tick on a screen is not a song start.


|ID|use|row|divider|P1|P2|Tri|Noise|
|---|---|---|---|---|---|---|---|
|00|Practice|A9F9|1|8048|805D|8072|8089|
|01|Beginner|AA01|2|808E|8128|8196|81D2|
|02|Intermediate|AA09|3|81D7|8389|84FC|8651|
|03|Aerial|AA11|3|8676|86C0|8712|875B|
|04|Silly|AA19|3|8760|8810|8856|888E|
|05|Ultimate|AA21|3|88A6|8930|8A79|8AEC|
|06|results|AA29|3|8AF9|8BC2|8BE7|8C29|
|07|Practice lead-in|AA31|3|AA5D|AA65|AA7B|AA51|
|08|null (not silence API)|AA39|2|0000|0000|0000|0000|
|09|timeout|AA41|2|8C51|8C84|8C96|8C9C|
|0A|short/common end|AA49|2|AA51|AA51|AA57|AA51|

Effects: A91F/A928 is an LE table indexed by `ID & FE` **in bytes**, slot 00 null. Header `control_hi | delay, sweep, length`; A5EA subtracts 10 each iteration. On borrow, duplicate low nibble to both halves. A612 reads 00=end (clear active, write 10), 01–0F=dispatch, otherwise two bytes `vvvv?hhh,llllllll`: OR upper nibble shifted down with control high, update timer high only on a change and always send low. End checks are on **event** boundaries, not on zero data operands. E.g. 04 is not pointer number 4. IDs below are the ten nonnull rows; +9 in EU. Producer names are event descriptions, not an assertion about timbre.


|ID|stream|header|pairs|bank 0 producer|
|---|---|---|---|---|
|02|A9D3–A9E4|D6 EE 0E|7|8B16 paired hit, $D3|
|04|A9E5–A9F8|D6 EE 0E|8|8B1A paired hit, $D4|
|06|A9CD–A9D2|BF 83 07|1|8A16/B824/B845 axis, $D4|
|08|A997–A9B4|84 2A 0A|13|B42A P1 finish, $D5|
|0A|A9B5–A9CC|86 2A 0A|10|B42A P2 finish, $D5|
|0C|A991–A994|70 08 00|0|9B16 USA pause all four|
|0E|A97B–A990|31 00 7E|9|B5A9 collision/C47B, $D6|
|10|A96F–A97A|23 00 F3|4|C3E7 bounce, $D6|
|12|A95D–A96E|37 00 6D|7|BEC5 captor, $D6|
|14|A935–A95C|81 B2 37|18|C33C state 1B, $D5|

### Region clocks

81 LE words `A87D–A91E / A886–A927`, **byte-identical**, including the zero gap and noise indices. Exact words in order:

```
80: 0000 06AE 064D 05F4 059E 054E 0501 04B8 0475 0435 03F8 03BF
8C: 0389 0356 0326 02F9 02CE 02A6 0280 025C 023A 021A 01FC 01DF
98: 01C4 01AB 0193 017C 0167 0152 013F 012D 011C 010C 00FD 00EF
A4: 00E2 00D5 00C9 00BD 00B3 00A9 009F 0096 008E 0086 007E 0077
B0: 0070 006A 0064 005E 0059 0054 004F 004B 0046 0042 003F 003B
BC: 0038 0000 0000 0000 0000 0000 0001 0002 0003 0004 0005 0006
C8: 0007 0008 0009 000A 000B 000C 000D 000E 000F
```

No PAL pitch correction: e.g. pulse word 06AE uses `CPU/(16*(1710+1))`, triangle half that, so 1.662607/1.789773 of NTSC frequency for equal timers. Divider bytes also match. EU inserts a second update on carry from `$0560 += $33` (51 extra per 256 calls; 50×307/256 ≈ 59.96), **not** a second mailbox poll. $B1=28 instead uses carry of `$B9+=$BA` for note ticks (initial $BA=66 at 0:9472), modulated by opcode 12.

## 3. Six courses: three independent spatial systems

Course number $34 advances at 0:A03E, compared with 06. Palette offsets 0:9538/94CA into FAB4/FAAD; first sprite upload X at 94D5/9467, course glyph X at 953E/94D0. 0:A32E/A311 contains **time grants**, not absolute limits: clear both clocks for courses <2 at A38A, then A24E transfers five at a time every sixteenth frame to eligible players ($8D,X), saturating at 99 via A2A1. $44/$45 remaining, $43 tick accumulator; A2C0 pauses for $05CB, $51 or an overlay, subtracts **70** once ≥70 and `(frame & 7)==0`. Same timing bytes in PAL. Bonus event 9B47 invokes A29F (+10). The table shows tile coordinates before `8*v+4`, integers in decimal; index pairs 1:9EF4/9F00 (EU −8), D08D/D0AA. 9EAF installs height and checkpoint roots, D06C calls 806E to initialize Z. Respawn D04F/D055: map through `($EA),Y` if needed, add course base in D0C9 and look up X and Y in D0CF/D1FC (carry selects +256).


|ID = song|grant|P1|P2|palette|OBJ X|glyph X|height|side|respawn map|base|
|---|---|---|---|---|---|---|---|---|---|---|
|0 Practice|60|11,11|12,10|FAB4|05|05|8843|75|D329|00|
|1 Beginner|65|9,16|9,12|FACC|5A|14|95C1|128|D354|2B|
|2 Intermediate|35|4,17|17,4|FAE4|5F|19|C4C2|106|D37C|53|
|3 Aerial|30|18,7|5,18|FAFC|64|1E|EFD6|111|D3A4|7B|
|4 Silly|20|112,114|114,112|FB14|69|23|A55B|123|D3E2|B9|
|5 Ultimate|20|10,6|16,6|FB2C|6E|28|B496|104|D41B|F2|

### 3.1 Bank 2 rendering

804B/8054 copies 12 bytes from `8072/807B + 12*course` into $69–74. **Six little-endian pointers**, in this order. Each cell below USA/EU. Row counts use the distance between the split low and high tables. Attribute count uses first pointed-to byte as end of word list. All starts and payloads checked after relocation, including cross-region references into a differently shifted part of bank 2.


|ID|69 NT L|6B attr words|6D OAM L|6F spawns|71 NT H|73 OAM H|NT/attr/OAM|
|---|---|---|---|---|---|---|---|
|0|A1AB/A1B4|AA35/AA3E|AAFD/AB06|B4C3/B4CC|A1FC/A205|AB51/AB5A|81/20/84|
|1|C1C1/C1E4|CF0A/CF2D|B183/B18C|B4E2/B4EB|C267/C28A|B22D/B236|166/42/170|
|2|D2F2/D315|DF7E/DFA1|E019/E03C|B5A3/B5AC|D37B/D39E|E0A5/E0C8|137/34/140|
|3|E1E4/E207|ED70/ED93|EE0E/EE31|B5F0/B5F9|E261/E284|EE8E/EEB1|125/31/128|
|4|80BA/80C3|8ECE/8ED7|8FFC/9005|B651/B65A|8148/8151|908C/9095|142/35/144|
|5|9459/9462|9EB3/9EBC|9F89/9F92|B6B9/B6C2|94C5/94CE|9FF9/A002|108/27/112|


|ID|type|starts|USA data|EU data|in union|out|
|---|---|---|---|---|---|---|
|0|NT|79|A24D–AA34|A256–AA3D|2024|2592|
|0|OAM|84|ABA5–AC4C|ABAE–AC55|168|112|
|0|attr|20|AA5D–AAFC|AA66–AB05|160|160|
|1|NT|160|C30D–CF09|C330–CF2C|3069|5312|
|1|OAM|170|D0AE–D25F|D0D1–D282|434|352|
|1|attr|42|CF5E–D0AD|CF81–D0D0|336|336|
|2|NT|129|D404–DF7D|D427–DFA0|2938|4384|
|2|OAM|140|E131–E1E3|E154–E206|179|52|
|2|attr|11|DFC2–E018|DFE5–E03B|87|272|
|3|NT|120|E2DE–ED6F|E301–ED92|2706|4000|
|3|OAM|128|EF0E–EFCF|EF31–EFF2|194|88|
|3|attr|12|EDAE–EE0D|EDD1–EE30|96|248|
|4|NT|140|81D6–8ECD|81DF–8ED6|3320|4544|
|4|OAM|144|911C–91E1|9125–91EA|198|72|
|4|attr|29|8F14–8FFB|8F1D–9004|232|280|
|5|NT|97|9531–9EB2, E2DE–E2E3|953A–9EBB, E301–E306|2440|3456|
|5|OAM|112|A069–A1AA|A072–A1B3|322|280|
|5|attr|20|9EE9–9F88|9EF2–9F91|160|216|

NT output counts include shared rows each time. OAM out assumes four bytes per triple before clipping. Attribute ranges enclose the 8-byte reads, not a guarantee of eight new bytes per pointer.

* 91E2 computes the visible OAM start from `(scroll+8)>>3`, with top clipping at 32 rows. 9239 gets `word = ($6D)[row] + 256*($73)[row]`. Stream `(tile,attributes,X)*,0` per scan row, Y synthesized, +8 per terminator. Stops after visible rows or OAM exhaustion. It is not the enemy list.
* 9283 on odd frames: `row = ((scroll+$33)>>3)-32` ($33=E0 going forward, 0 backward); negative clears 32 bytes. `src = ($69)[row] + 256*($71)[row]`. 92C7 expands **exactly 32** to `$0310+31` downward. 0:FDB0 reverses the buffer again for PPUDATA, so the first expanded tile is leftmost. Literal except FF. After FF, high nibble = recipe; low nibble = output count (DEX/DEY-style zero wrap would be invalid here). 93AC traps an overrun. Verified all **759** row indices independently; no terminator or previous-row state.

```text
0 16,17 alternating   1 00     2 20       3 97       4 0A,0B,0C cycle
5 next byte then +1   6 next byte repeat  7 D7       8 AA,AB alternating
9 F2,F3 alternating   A 49,48 alternating B DD,DE alternating
C 00,D7 alternating   D/E/F 50
```

* 93C0 reads the word at `($6B)+2*(row>>2)`. From its eight bytes take low/high nibble according to `row&2`; insert into low/high half according to `$36&2`, preserving the other half from `$0338+8*($36>>2)` and mirroring to $0330. 0:A334 sets wrapped NT destination $37/38 and attribute byte $35 via 9E00/9E20/9DE2. NT rows are visual, **not** collision IDs.

### 3.2 Spawn and state programs


|ID|USA|EU|in|records|initial states in order|
|---|---|---|---|---|---|
|0|B4C3–B4E1|B4CC–B4EA|31|5|16 17 03 03 14|
|1|B4E2–B50E|B4EB–B517|45|6|18 10 10 10 03 03|
|2|B5A3–B5EF|B5AC–B5F8|77|10|10 10 0A 0A 0A 0A 0A 0A 03 03|
|3|B5F0–B650|B5F9–B659|97|15|29 29 29 29 29 29 2D 2D 2D 28 28 28 28 03 03|
|4|B651–B6B8|B65A–B6C1|104|15|03 03 22 22 22 22 22 22 22 1F 1F 20 20 21 21|
|5|B6B9–B6DD|B6C2–B6E6|37|5|0A 0A 18 03 03|

`2:B2D7` processes one of **56** records per call, D7 byte cursor/D8 ordinal (EU D5/D6); zero state rewinds. `state,low,high,x,y,z[,args]`. For unloaded instances require `low < (scroll>>3)+28` and `high >= (scroll>>3)` (8-bit calculations). 05A9 status and 0565 slot per record, 05B9 reverse index. B397 finds a free slot 2–7. B3C6 sets $0408,X and zeros fractions/motion; x,y multiplied by 8, z by 4 plus $8000. States 0A,10 also center both coordinates with OR 04, cache origin in $0575/7D/85/8D and Z in $79/7A. 0A,10,18 take two more bytes into $06CF and $0428; 0A/10 save first in $0595 too. 1F–22 and 29 take one ($06CF). No other extra fields. See special course-4 exit handling B30C–B342. 2:B50F–B5A2/B518–B5AB is a **separate** path byte pool: 0:BF9D → 2:D2D4 uses $06CF as offset, directions 1–4, FF followed by absolute pool offset loops. Cursor FF instead calls D260 to steer back toward saved coordinates, restoring state 10 on arrival.

0:B563 walks slots 7→0 and dispatches via `word(B6CF+2*state)` (EU B6AC). Examples: 01 C120 controlled marble, 03 C0E9 finish-area sprites (paired on all courses), 07 C054→08 C012→09 BFCE damage/re-entry, 0A BE37 moving captor (BE95 makes victim 0C, self 1D and queues sound 12), 10 BC13 path follower, 18 C172 shares motion code, 1F EB21, 20 EAF7, 21 EABA, 22 EA32, 28 E91A, 29 B896, 2D E9ED. 29 uses its argument to choose axis, cycles $0400 through a contact phase 14–1B at B8D2. 28 compares against E9CF, uses E9DF frame sequence and sets $5B to 1E on contact. Do not equate state, displayed tile and surface opcode.

* **Acid-like contact (behavioral identification):** the 10 path follower calls BBCE. A hit via DC23 clears all four horizontal velocity bytes of the victim, sets `$5B,Y=78`, stores the victim index in `$06CF,X`, sets its own vertical speed to 0400 and switches to 1A. The visual effect uses 17/27/37 frame IDs at BBB7 and BC95. This differs from the 0A capture that changes the victim state directly. Example spawn at 2:B4EA is `10 50 57 28 2B 24 00 00`.
* **Moving press/contact test:** 29 in Aerial receives arguments 0–5, B896 chooses the axis at 4. C487 tests the initial footprint then C509 shifts a coordinate by 8 for another DC21 test. The C4E7 branch can put the affected slot into 2A (`0400=05`, `0410=00`, `06CF=02/42`); B773 animates that state and B7E1 transitions to 09. This is a more useful search signature for crushing than a static NT tile number. 18 is a separate marble-like mover, not the press (C172 checks 0458 and picks acceleration `0C+course`).

### 3.3 Bank 1 terrain decoder

1:9EAF selects `AF=word(882B+2*c)`, `EA=word(8837+2*c)`. EU roots and target words −8; side lengths `4B 80 6A 6F 7B 68` move from 8050 to F8F8. Terrain is indexed by **max(x,y)**, not `y*width+x`. 80A8 shifts 16-bit axes ($0390/0398 and $03A8/03B0) right three into x/y; keep `u=axis1&7`, `v=axis2&7` in 2E/2F. If max ≥ side, 8060 changes player state to 09. Otherwise:

```text
p = word(AF + 2*max(x,y)); H = word(p+1); d = abs(x-y)
if x >= y: i = p+3;    delta = split(8F4F,8F99)   ; 8169, BF5A, BFB5
else:      i = p+b[p]; delta = split(8FE3,902D)   ; 810A, BEA8, BF38
```

`split(L,H)[t] = b[L+t]+256*b[H+t]`; all height arithmetic wraps at 16 bits. Read forward from i. 14 here is hex. These details matter to reproducing the last cells, even when there is no walkable path there:

1. While d>0, classify `t=byte&7F`. A surface 00–3F returns the original byte if already at the target, otherwise subtract `delta[t]`, decrement d, advance. 3B also consumes a parameter. Standalone 14/94 covers **two** cells without changing H; 81B2 normalizes to 03/83. When d=0 the fetch at 8154/81A0 tests **bit 6**, passes the *unmasked* byte to the control decoder if set and otherwise returns it through 81B2. This distinction includes EC at some outer cells. No sentinel walk to the next pointer.
2. 40–59,5C–5E,61 subtract `split(9037,9059)[t]` without moving a cell. 5A/5B force 83/03 immediately. 5F reads a checkpoint into $1E, 60 restores FF. 62–6F repeat next surface **3–16** times (8042/FF66 indexed by `t-62`); subtract its step once per skipped cell. If inside the run, BF05 returns its byte directly at 81C2. 70/71 set $E6=0/1. 72 escapes next surface (skip path indexes its extended delta; target goes to 81B2). 73 adds 1C to H. 74–7D advance only, 7E resets $D1=FF and higher controls load $D1 from next byte. Initial $1E/$D1=FF, $E6=1. See 1:806E and BEA8–BFE6. EU ZP and addresses in regional map.
3. 81C2 latches raw type in $1C, dispatches `word(81D5+2*(raw&7F))` (74 entries). Most handlers compute a drop D and join 8783: `contactZ=H-D-8`. With $E9=0 this only returns $14/15. Otherwise 879B–882A compares object height, vertical tolerance $DD, and gate $D1 via 9F0C; it can snap Z, set $0428 and clear $7B. Bit 7 is significant: the BMI at the surface store bypasses the normal snap. Valid player contacts may update checkpoint $88. 0:B25C then dispatches property via `B28A+2*type`, not via the NT tile. Complex slopes use $BE as secondary property at E11A.

Checks: a separate stepping interpreter of USA 80EA→81C2 (including JSR/PLA unwinds) and direct row decoder agreed on raw selector, H, $1E, $E6 and $D1 across all **71,511** in-bounds grid coordinates. Example `88D9:03 00 80 5A` gives forced 83 at (0,0). First-player start `(raw,H)` by course: `(03,8018) (03,8004) (03,8000) (02,8004) (03,80E8) (3C,8020)`. The following decoder also gave the same tuples in **both** images, including every outer coordinate. It describes the observed retail streams, not arbitrary malformed escape/run combinations. It stops before the surface-specific height adjustment and dynamic state checks.

```python
def terrain(b, course, x, y, eu=False):
    # b has the same CPU indexing as runs(); x,y are in-bounds grid coordinates.
    shift = 8 if eu else 0
    def word(i): return b[i] + 256*b[i+1]
    def step(lo,hi,t): return b[lo-shift+t] + 256*b[hi-shift+t]
    root = word(0x882B-shift+2*course)
    p = word(root+2*max(x,y))
    z, d = word(p+1), abs(x-y)
    i, lo, hi = ((p+3,0x8F4F,0x8F99) if x>=y else (p+b[p],0x8FE3,0x902D))
    checkpoint, flag, gate = 255, 1, 255
    while True:
        raw = b[i]; i += 1
        t = raw if d==0 and raw&64 else raw&127
        if t==0x72:
            raw = t = b[i]; i += 1
        elif t>=0x40:
            if t in (0x5A,0x5B):
                raw = 0x83 if t==0x5A else 3
                break
            if t==0x5F: checkpoint = b[i]; i += 1
            elif t==0x60: checkpoint = 255
            elif t==0x7E: gate = 255
            elif t>=0x7F: gate = b[i]; i += 1
            elif 0x62<=t<=0x6F:
                count = t-0x5F
                raw = b[i]; i += 1
                z -= min(d,count)*step(lo,hi,raw&127)
                if d<count: break
                d -= count
            elif 0x70<=t<=0x7D:
                if t<=0x71: flag = t&1
                if t==0x73: z += 28
            else: z -= step(0x9037,0x9059,t)
            continue
        if t==0x14 and d>=2:
            d -= 2
            continue
        if not d or t==0x14: break
        z -= step(lo,hi,t)
        d -= 1
        if t==0x3B: i += 1
    if raw in (0x14,0x94): raw -= 0x11
    return raw, z & 65535, checkpoint, flag, gate
```

The following are contact formulas, not proposed art names:

|type|D or decoder|
|---|---|
|00,01,02,03|8−floor((u+v)/2), 4−floor(u/2), 4−floor(v/2), 0|
|04,05,06,07,08,09|8−u, 4−floor((7−u)/2), 1+u, 8−v, 4−floor((7−v)/2), 1+v|
|0A–0D|8−min(u,v), 4−floor(min(u,v)/2), same with 7−u, 8−min(7−u,v)|
|1A–1E|same height handlers as 04,01,03,05,06; special finish logic below|
|20,26,27|8−v+865B[u]; 4−floor(max(7−u,v)/2); 4−floor(max(7−v,u)/2)|
|21–24,29–2B,30/38/3A/31|8539 computes `k = page OR (u<<3) OR (7-v)` with pages 00,40,80,C0 in group order. Read 854D,83FF,8316 respectively; 46 uses `2*8356[k]` page 0.|
|0E,0F,17–19,1F,25,2C–2F,39,3F,40,42,47|86CE pages 0 through F in that order. `k=page*16 OR (8-v+u)`. D=BC68[k], property=BD68[k]; 48/49 use BE68/BE88 pages 0/1.|
|10–13,15,16|86BA,86A9,869C,8688,8678,8677: flag-dependent; e.g. 13 gates on $9D=0 and Z low=70, starts $9D, clears $E4,X. 16 returns directly.|
|28,32–37,3C–3E|flat handler; effects differ, e.g. 32–35 at B367–B384 gate on $80/$EC and call BCC8 with 2–5.|
|3B,41,43/44,45|82C1 parameter: checkpoint or indexed dynamic height from 82E7 via $06D7. 41 clears BC for player then 873F. 43/44 step at u=4 via 829D, forward/reversed, decrement BC. 45 shares 38.|

**Finish:** B2BE–B2C7 routes 1A–1E to B3D6/CB/B4/A9/9E; B3E1–B44A decelerates one axis depending on course, decrements nonzero $8B,X and sets finish velocity and effect 08/0A. Nonnegative finish-type cells from the grid test: 48/42/38/40/55/42. The B42A check of the other participant leads to $95 or $FF; 9CDF starts the bonus when neither $8B flag remains and delays allow. This explains why scanning for a goal tile in the background is insufficient.

**Moving surfaces:** 0:9BCC–9BFD selects course-specific code. Beginner A79F cycles $9B modulo 30 and rectangles 0–5, plus D8A8 (both coordinate high bytes 03; D98D/D991 quadrant origins, D995/D99D distance selection, D9B5 displacement, D9DD and `$05&3` force, D9A5/D9AD directions); Intermediate A7D6 strips the previous $FB height offset, phases modulo 2E every fourth frame, optional second phase +16, calls 8CE2 and bank 3 patcher for Y=6+phase. A85E/A896 bounds active players to axis 2 $0258–0277 and axis 1 $0228–02D7, then applies phase geometry A97C/A98C, including signed-edge correction A924 and offset $FB at A941. This is a wave, not a row RLE opcode. Aerial 8BFA cycles 8C20 rectangle IDs; E28D removes $07EF and tests a $20×$30 window at ($0298,$0248); E322[u] times local v supplies a high-byte height adjustment at E2F5 and E342[u] applies signed horizontal force. Ultimate E363 at scroll 0343 uses $9B phases 05/0B/10/16 and $07F1. Walls/steps are contact-height differences and branch outcomes; no proven one-byte universal acid or crusher tag. **Open:** assigning visual names to every hazard (in particular acid versus individual crusher states), full mask compositing and reachability of unused descriptors need more evidence; position/state dispatches above are firmer than art guesses.

## 4. Text is several encodings

### ASCII input versus UI output

Bank 2 screen table above: 40/42 text descriptors (37 nonblank in each, 36/34 distinct nonblank stored slices). They are **already ASCII**. B72A does these substitutions at render time:

```text
20→00 space    23→26 #    25→97 copyright key    2C→25 comma    2E→98 period
41..5A→01..1A  30..39→1B..24
otherwise >=41 subtract 40, below 41 subtract 15 (8-bit, BNE fallthrough at zero)
```

Some glyph slots are repainted, e.g. 0:844A loads X=41/46, and EU B4; `Z` is the stored key for the stroke at 01A0, not a literal Z in `COINZIT`. `Q` at 0110 in the EU credit can select the new slash. 0:82C8 treats ranking names differently (`20→0`, letters −40, add highlight $1E). 0:835C–83B5 / 1:FF0C–FF65 default names are fixed width, not NUL. Standard UI glyphs `BE51+8*i` for A–Z, `BF21+8*i` for 0–9; raw copyright and period glyphs BD77–BD86. Example:

```asm
; Standard UI tile numbers, not stored ASCII screen entries
MarbleUiTileMap
.byte "PRACTICE RACE" ; 10 12 01 03 14 09 03 05 00 12 01 03 05
MarbleUiAsciiMap
```

### Overlay and sprite text in bank 0

9544/94D6 selects `($53)=word(9573+2*$48)` (EU 9505). 8038 copies a length-prefixed attribute prefix to $23xx; zero length still consumes one. 80FC then writes nonzero tile bytes, `00 n` = n blank tiles for n=1..7F, `00 00` next line, `00 80..FF` end. Line placement 98DE/9902, wrap at 30; the callback overlays are **not** ASCII. Separate OAM captions at A18F+2*ID (EU A172, valid for 06–11 except 09), plus phase words A0FC for READY/SET/GO. A1DF reads horizontal offset then tiles until FF per line; 00 skips a cell, FF in offset position ends. Sizes below count NT data plus prefix, and output including attribute writes, excluding sprites.


|ID|USA|EU|in|out|OAM USA|use|
|---|---|---|---|---|---|---|
|00|976B–97A6|96FD–9738|60|112|—|Practice|
|01|97A7–97E2|9739–9774|60|112|—|Beginner|
|02|97E3–9823|9775–97B5|65|112|—|Intermediate|
|03|9824–985E|97B6–97F0|59|112|—|Aerial|
|04|985F–98A0|97F1–9832|66|120|—|Silly|
|05|98A1–98DD|9833–986F|61|112|—|Ultimate|
|06|9734–974C|96C6–96DE|25|78|974D|out left|
|07|9734–974C|96C6–96DE|25|78|9716|out right|
|08|96DF–96F7|9671–9689|25|84|96F8|game over|
|09|95E3–9619|9575–95AB|55|103|—|Silly message|
|0A|968B–96A3|961D–9635|25|60|96B8|left player|
|0B|968B–96A3|961D–9635|25|60|96A4|right player|
|0C|965A–9676|95EC–9608|29|77|9677|time bonus left|
|0D|965A–9676|95EC–9608|29|77|9677|time bonus right|
|0E|961A–963A|95AC–95CC|33|208|963B|both bonuses|
|0F|95C2–95D6|9554–9568|21|60|95D7|pause|
|10|9597–95AB|9529–953D|21|55|95AC|extra left|
|11|9597–95AB|9529–953D|21|55|95AC|extra right|

The six NT intros expand to four 26-column rows, including `TIME TO FINISH` and the course name + `RACE`. To reproduce the **actual** tile bytes, start with A..Z at A6..BF (offset 00), then BF=C (3C). At X=05,14,19,1E,23,28 the FF-mode glyph lists above place the distinct letters of each name consecutively, starting at **8C,8D,8B,8E,8F,8C**. End after Y in Silly resets to 4E for EVRTHNGK, then 84 for OUW. Thus `95E3` contains `EVERYTHING YOU KNOW IS WRONG` (e.g. `4E 4F 4E 50 92 51 52 90 53 54`); 976B contains `8C 8D 8E 8F 90 91 8F 92 00 01 B7 A6 BF AA`. A5 follows `RACE`, 68 also follows in IDs 2–5; keep these suffix tiles literal. No single character map can yield two different codes for the C in `PRACTICE` and the C in `RACE`. A local exact ca65 fragment:

```asm
; Practice dictionary after the other font uploads
.charmap $50,$8C ; P
.charmap $52,$8D ; R
.charmap $41,$8E ; A
.charmap $43,$8F ; C
.charmap $54,$90 ; T
.charmap $49,$91 ; I
.charmap $45,$92 ; E
.byte "PRACTICE",$00,$01
.charmap $52,$B7
.charmap $41,$A6
.charmap $43,$BF
.charmap $45,$AA
.byte "RACE",$A5
MarbleUiAsciiMap
```

For all six intro names the byte mapping can also be generated by enumerating the seven-bit keys in the corresponding bank 2 dictionary above, starting at its indicated tile ID. The Silly message is `00 02` + `EVERYTHING` + `00 01` + `YOU` + `00 01` + `KNOW` + `00 01` + `IS` + `00 01` + `WRONG` + `00 01`. The OAM text uses *another* mixed alphabet: X=4B/50 load `90=L,91=P,92=Y` and `8D=B,8E=!,8F=D` (0:80F2/80F7; 2:BD37–BD66), with the A6-based letters for the rest. Examples at 96A4/96B8 are RIGHT PLAYER / LEFT PLAYER, and 96CB/96D3/96D9 are `READY` / `SET` / `GO!`. Treat alternate OAM tiles as keys, not as the ASCII input map.

The literal menu heading is `HIGH ROLLERS` (two references), not `HI-SCORE`. The ROM tail copyright and signature are plain bytes, not proof of on-screen text. Counts here are descriptors and exact byte slices, not a count of English sentences.

# Marble Madness — internal CPU RAM

This is a map of **uses**, not a claim that every address has one permanent type. The table is the index to `include/zp.inc` and `include/ram.inc`. Addresses and byte values are hexadecimal, sizes decimal. Two addresses mean **USA / Europe**; `VERSION_EU` selects the latter. An absent US address means a PAL-only use. Pairs are low first unless explicitly noted. Contextual aliases for shared zero-page and WRAM bytes are defined in the headers. CPU RAM mirrors every `$800` bytes; page-one staging shares `$0100` (`ram_page_one`) with the hardware stack.

## Reproduction and interpretation

Use the cases and frame convention in [cartography](cartography.md). The CLI's `observer.ram[a]` is an **access summary**, not final RAM. For each merged case a local probe replayed the same P1/P2 schedule from a zeroed power-on state, dumping the 2,048-byte internal CPU RAM slice after each frame to `build/traces/<region>-<case>.ram` and checking each frame's SHA-256 against `frames[i].planes.ram`. Thus frame *f*, address *a* is at `2048*(f-1)+a`. Additional single-variable controls used the same button masks. No ROM/RAM patches or savestate edits.

Each row below gives **one example writer and reader** per region, not necessarily a producer/consumer pair in one frame. They are instruction PCs, not return addresses. `†` means static evidence only, `—` no selected non-clear access. Ranges include initialization, scratch aliases and bus effects across **all bytes in the row**. For exhaustive observed site sets and extrema use `<region>-cdl-merged.json` → `ram[a]` → `writers`, `readers`, `min`, `max`, `writes`, `reads`; split each integer PC at bit 16. In particular do not infer a ZP scan from the reset `STA $4000,X` site (00:822F / 8228): wrapped bus accesses appear in the summaries. Bank 0's bulk clear (00:FBB3 / FBAC) also reaches most fields without owning them. RAM instruction fetches appear as reads, e.g. `00:0700` is internal RAM, not bank 0 PRG.

## Evidence keys

- **B — Boot/NMI.** Compare `attract` and `gameplay`. The mode byte becomes $FF at frame 5, $0A at 11/10, $04 at 304/414 in gameplay, $0E at 502, $12 at 632, $02 at 694/693. USA 00:850B increments $0A, sends A=2 to $4014 at 851D, resets SP and indexes the word table at 8532 using **byte** offset $03. Europe: 8495, 84A7, 84BC. Negative $03 bypasses that path; the short interrupt calls the audio engine. The counter is not absolute emulator time. The bank shadow ranges through $13; the trampoline saves it, keeps bit 4, ORs in Y and restores it. Some direct writes (e.g. split-screen $10) bypass the shadow. $01/$02 are reapplied after the two scroll writes, not authoritative during blanking. $10 = $80 is set once; PAL's return path uses $0F as scratch, so it need not still contain an export offset after return.
- **I — Idle/menu.** No input through frame 9000. USA 00:84E4 increments $13 and shifts the old low bit to alternate 825A and 844A. Boot copies 90 bytes from 00:835C (EU 01:FF0C) to $060C. The high-score renderer steps by 9; bank 3 reads the digits following six name characters. Presentation changes are not race simulation.
- **J — Controllers.** USA 00:FB7C / EU 00:FB75 strobes $4016, polls both ports eight times using `AND #3; CMP #1; ROL`, then stores `new` and `(old XOR new) AND new`. In `2p`, Select at 450 toggles $12; name/control input leaves `$0600..060B = 01 00 00 00 00 00 01 00 00 00 00 00`, `$41:42 = 00 01` at 850. At 1250, A+Down vs P2 Down+Left yields `$0B..0E = 84 84 06 06`, at 1270 `84 00 06 00` in both builds. Name entry uses held directions: a **single** Up frame at A wraps to V, then one Left selects END; a held direction can overshoot. Bank 1's control export uses $41,X to change the direction transform.
- **RNG — Feedback, not a constant seed.** Inspect 00:FC22 / FC15. Mask $04 by $48, ADC $38 immediate, shift twice, rotate $06/$05/$04, increment $04 and mix $0B,$0C,$07..0A and $0D immediate through carry. The mixed return byte is masked with $1F and biased by $30 after the surface restore (USA 00:BFF0). No nonzero fixed initial seed is assumed. The second player byte $0D is **not** the last addend.
- **P — Controlled steering and projection.** Run the solo setup, then no input (`play`) or just one direction from 1120 through 1259 (`di<button>`). The table below is frame 1150 in **both** builds, slot 0. `X`, `Y` are world integer.low-fraction in hex, not horizontal/vertical pixels. Upper integer bytes are zero here. Speed columns are unsigned 8.8 magnitudes; signs are separate. No input leaves both axes at $005C.00.

|Pad|$0B|X|Y|speed X/Y|subtract X/Y|screen X/Y|
|---|---|---|---|---|---|---|
|idle|00|5C.00|5C.00|0000/0000|0/0|80/34|
|Right|01|69.D8|4F.11|00E4/00C7|0/1|9A/34|
|Left|02|4F.11|69.D8|00C7/00E4|1/0|65/34|
|Down|04|69.DA|69.DA|00E5/00E5|0/0|80/42|
|Up|08|4F.13|4F.13|00C6/00C6|1/1|80/26|
|Right+Down|05|69.D7|5C.00|00E2/0000|0/0|8D/3A|
|Left+Down|06|5C.00|69.D7|0000/00E2|0/0|72/3A|

USA 00:B101 (EU B0DE) calls the Z integrator then selects add/subtract per horizontal axis. Each position is a **24-bit split value with eight fractional bits**. Z is screen-down, not conventional positive height. 02:EFD3 / EFF6 projects `X-Y+$80` modulo 256 with fractional borrow, computes depth by halving the sum, subtracts camera minus $C0 and adds integer Z. The page comparison is $80. At 1754 USA `gameplay` slot 0 has X=475, Y=529 and Z integer $8069; screen X=73 after fractional borrow. In `2p`, slot 1 screen X goes $90→$5E (EU $5C) between 1250 and 1300, while slot 0 remains $80. The update loop (00:B563 / B540) scans 7 down to 0; a nonzero state indexes a word by twice the ID. Slots 2 and 3 have states $16/$17 alongside both players at frame 1250. This proves shared actor storage, **not** a particular enemy species per slot.

- **F — Failure and re-entry.** `fall` holds A+Down from 900; state $01→$09→$0B→$01 at 1168/1169/1207 US, one frame earlier PAL. In `gameplay` the first such sequence is 1256/1257/1296 and 1255/1256/1295. USA 01:8060 sets $09 for player indices on a failed surface path. State 9 enters 00:BFCE, calls bank 1 checkpoint placement, increments a capped counter and sets $0B plus two countdowns in the sign arrays. The one-frame directional role is therefore not valid during respawn. Bank 1 divides both axes by eight, follows the per-course surface directory and selects a handler; $88,X can be replaced via a second course pointer. $07/$08 are separate phases that can lead to $09 (USA 00:C054/C012). Not every fall has the same cause.
- **T — Time/pause.** In `controls`, $44 reaches 60, then 59 at 1158/1157, 58 at 1230/1229. Start at 1650 sets $48=$0F; $44 remains 53 through 1800; normal mode returns at 1801. $43 reaches threshold $46 and the decrement waits for `$0A & 7 == 0`, then retains the remainder (00:A2C0 / A2A3). These are not exact seconds. `timeout` clears P1 participation at 5294/5293. Intro uses steps of five and caps time at 99. Course finish and timeout differ in $8D.
- **S — Finish and score.** `gameplay` changes $8B from 1 to 0 with $8D still 1 at 1754/1753. The displayed score at USA 1754 is represented by `00 0A 46` = 1,070; at 1846 it is `00 3D 46` = 6,170. 00:9D1A awards the remaining 51 timer units to digit index 1. 00:F99A / F993 selects player offset 0 or 3, propagates carry at 100 toward lower addresses and stops at the preceding field boundary. At USA 4800 `01 03 1E` = 10,330. Course progression uses `INC $34; LDA $34; CMP #6` (A03E / A021); $34 is also forced to zero by the name cursor builder.
- **V — Video.** Compare the name scene, race and `paused` screenshots with writers in `gameplay`. OAM starts at $0200 because $2003 is cleared and DMA uses page 2. At 2745/2740 `$63..68 = 00 00 12 10 01 50`: the indirect copy reads $0110, four bytes per iteration, writes $1200 onward, stops at Y=$50. Another upload pops data through a length-selected JMP vector. $0310 and $0330 feed the reverse 32-byte row and eight attribute writes (00:FDB0 / FDB9). Bank 2 initializes six pointers from 12 bytes per course; e.g. 02:92A8/92AC combine split tables. Bank 3 combines two digit nibbles into $02F0+Y with Y=$10..1F, producing $0300..030F, **not** OAM. In `campaign`, $03=$08 at 5259/5254 with $96=30 and $97=3. Uploads use $0110, four output bytes per count; the mode returns to $02 at 5291/5286. The split waits for sprite zero (00:FCA0); $066F and $06AF are uploaded with fixed high bytes $1F and $18. Some buffers are reused in other modes.
- **K — Executable WRAM.** The 93-byte copy from 01:CBAD / CBA5 is not just graphics. USA 01:CDFE/CE03 patch the first return to CE36, CF14/CF19 the second to CF5D. `JMP $0700` and `JMP $0728` at CE33/CF5A enter the loops; the RAM readers include the RAM PCs themselves. PAL returns to CE2E/CF55. Fetches there do not count as PRG opcodes.
- **A — Audio.** Compare `attract` with `gameplay` APU writers, $D3..D6 (EU $D1..D4) and $04A0..055F. The normal tick export **and** the short NMI reach 03:A5AC / A5A6. Setup at 03:A300 / A309 initializes four slots with X=0,4,8,12. Request polling consumes one of four bytes according to frame & 3; upper slots use X=$10,$14,$18,$1C. The tick loop advances by four up to $20. The indexed bands below describe the **addressing layout**, not proof every byte is used. Commands `$00`–`$12` (19 opcodes; `< $10` on the SFX path) dispatch via the `$B7` vector table. PAL adds `$33` to `$0560` at `03:A5AC` and performs an extra pass on carry. Bulk clear, initialization, polling and handlers disprove exclusive writes by one instruction. Across the 11 traces, bank 3 wrote 126 distinct bytes in $04A0..055F in USA, 127 in $04A0..0560 in Europe. The only other recorded writers in those intervals were the two bank 0 page-clear stores FBB9/FBBC and FBB2/FBB5 respectively. This is observed ownership, not a proof over all paths.

## Field index


### Frame and input

|Address|Symbol|Bytes|Meaning / test|USA W → R|Europe W → R|Range US / EU|
|---|---|---:|---|---|---|---|
|$00|`zp_bank_shadow`|1|Bank-call save/restore byte: bank in bits 0..1, CIRAM page in bit 4; not a live mapper readback. **B**|00:FF75 → 00:FF6B|00:FF8C → 00:FF82|00–13 / 00–13|
|$01|`zp_ppuctrl_shadow`|1|Restore value for $2000, not every temporary write. **B**|00:FC51 → 00:FC8B|00:FC44 → 00:FC7E|00–98 / 00–98|
|$02|`zp_ppumask_shadow`|1|Restore value for $2001. **B**|00:FC53 → 00:FC90|00:FC46 → 00:FC83|00–1E / 00–1E|
|$03|`zp_nmi_mode`|1|Negative selects audio-only; otherwise byte offset into NMI handler words. **B**|00:FC55 → 00:FF9D|00:FC48 → 00:FFA5|00–FF / 00–FF|
|$04|`zp_rng_state`|3|Rotate chain $06 to $05 to $04, with feedback and input mixing into $04. **RNG**|00:FC2E → 00:FC22|00:FC21 → 00:FC15|00–FF / 00–FF|
|$0A|`zp_frame_counter`|1|8-bit main NMI counter, also initialized/adjusted by game logic. **B**|00:850B → 00:850B|00:8495 → 00:8495|00–FF / 00–FF|
|$0B|`zp_p1_held`|1|Current serial sample; A B Select Start U D L R from bit 7 down. **J**|00:FBA1 → 00:C130|00:FB9A → 00:C107|00–8A / 00–8A|
|$0C|`zp_p1_pressed`|1|Newly set P1 bits only. **J**|00:FBA5 → 00:84C7|00:FB9E → 00:8451|00–84 / 00–84|
|$0D|`zp_p2_held`|1|Second port, same order. **J**|00:FBAC → 00:FBAA|00:FBA5 → 00:FBA3|00–80 / 00–80|
|$0E|`zp_p2_pressed`|1|Newly set P2 bits only. **J**|00:FBB0 → 00:856B|00:FBA9 → 00:9ACB|00–80 / 00–80|
|$0F|`zp_bank_target_lo`|1|Export CPU address low; EU also saves return Y here. **B**|00:FF69 → 01:FF84|00:FF80 → 00:FF9E|00–21 / 00–FF|
|$10|`zp_bank_target_hi`|1|Initialized to $80 and used by indirect bank dispatcher. **B**|00:821C → 01:FF84|00:8219 → 01:FFA1|80–80 / 80–80|
|$12|`zp_two_player`|1|Player-count selector: 0 solo, 1 two-player. **J**|00:84D1 → 00:84B8|00:845B → 00:8442|00–01 / 00–01|
|$13|`zp_attract_phase`|1|Incremented on menu timeout; old low bit alternates scores and credits. **I**|00:84E6 → 00:84E4|00:8470 → 00:846E|00–08 / 00–08|
|$14|`zp_scratch`|2|Shared temps; e.g. score add saves Y and X here. Not persistent. **S**|00:F99C → 00:F9A3|00:F995 → 00:F99C|00–FF / 00–FF|
|$1C|`zp_name_key`|1|Name grid index at aligned cursor; shared scratch elsewhere. **J**|00:90EA → 00:9151|00:9075 → 00:90DC|00–FF / 00–FF|
|$1E|`zp_input_scratch`|1|Name write cursor; also current actor input before axis mapping. **J**|00:C133 → 01:CB69|00:C10A → 01:CB61|00–FF / 00–FF|
|$20|`zp_scroll_x`|1|First $2005 write (zero observed). **B**|00:FC09 → 00:FC81|00:FBFC → 00:FC74|00–00 / 00–00|
|$21|`zp_scroll_y`|1|Second $2005 write, distinct from world scroll. **B**|00:83BB → 00:FC86|00:8355 → 00:FC79|00–EF / 00–EF|
|$22|`zp_pad_shift_p1`|1|ROL accumulator during P1 read; also reused as scratch pointer low. **J**|00:FB8E → 00:FB8E|00:FB87 → 00:FB87|00–FF / 00–FF|
|$23|`zp_pad_shift_p2`|1|ROL accumulator during P2 read; also scratch high. **J**|00:FB97 → 00:FB97|00:FB90 → 00:FB90|00–F0 / 00–F0|
|$26|`zp_src_lo`|1|Shared indirect source pointer low, including PPU streams. **V**|00:8D36 → 00:8D51|00:8CC0 → 00:8CDB|00–FF / 00–FF|
|$27|`zp_src_hi`|1|Shared indirect source high. **V**|00:8D3B → 01:811A|00:8CC5 → 01:8112|00–FF / 00–FF|
|$28|`zp_dispatch_lo`|1|Shared JMP vector low; reused for PPU destination low. **B**|00:8528 → 00:852F|00:84B2 → 00:84B9|00–F4 / 00–FE|
|$29|`zp_dispatch_hi`|1|Shared JMP vector high; reused for PPU destination high. **B**|00:852D → 00:852F|00:84B7 → 00:84B9|00–FE / 00–FE|
|$2A|`zp_oam_cursor`|1|OAM byte offset, advanced by emitters; zero also terminates output. **V**|00:949D → 00:9B02|00:942C → 00:9AD9|00–FC / 00–FC|
|$2D|`zp_chr_mode`|1|Bank 2 descriptor mode $00/$FF/$01; also sprite/overlay temp. **V**|02:BB9D → 02:BBC6|02:BBB3 → 02:BBDC|00–FF / 00–FF|
|$2E|`zp_cursor_x`|1|Name screen X, also sprite X scratch. **J**|00:9053 → 00:90D4|00:8FDB → 00:905F|00–F8 / 00–F8|
|$2F|`zp_cursor_y`|1|Name screen Y, also sprite Y scratch. **J**|00:9055 → 00:90DB|00:8FDD → 00:9066|00–FF / 00–FF|

### Race, display and courses

|Address|Symbol|Bytes|Meaning / test|USA W → R|Europe W → R|Range US / EU|
|---|---|---:|---|---|---|---|
|$30|`zp_camera_lo`|1|Vertical world scroll low; feeds row selection and projection. **P**|00:93B4 → 00:92B6|00:9340 → 00:923C|00–FF / 00–FF|
|$31|`zp_camera_hi`|1|Vertical world scroll high. **P**|00:93B6 → 00:92BA|00:9342 → 00:9240|00–05 / 00–05|
|$34|`zp_course`|1|Zero-based index; compare with 6 after increment. **S**|00:A03E → 00:A03E|00:A021 → 00:A021|00–02 / 00–02|
|$35|`zp_attr_dest`|1|Low destination for attribute row in $23xx. **V**|00:A347 → 00:FDF8|00:A32A → 00:FE01|00–F8 / 00–F8|
|$36|`zp_row_index`|1|Tile row derived from scroll plus offset. **V**|00:A349 → 02:93CF|00:A32C → 02:93D8|00–1D / 00–1D|
|$37|`zp_row_dest_lo`|1|Nametable row PPU address low. **V**|00:93B8 → 00:FDB5|00:9344 → 00:FDBE|00–E0 / 00–E0|
|$38|`zp_row_dest_hi`|1|Nametable row PPU address high. **V**|00:93E2 → 00:FDB0|00:936E → 00:FDB9|00–23 / 00–23|
|$39|`zp_split_addr_lo`|1|Mid-frame $2006 low. **V**|00:93BA → 00:8D88|00:9346 → 00:8D12|00–E0 / 00–E0|
|$3A|`zp_split_addr_hi`|1|Mid-frame $2006 high. **V**|00:FA14 → 00:FA37|00:FA0D → 00:FA30|00–23 / 00–23|
|$3B|`zp_split_tile`|1|Mid-frame $2007 byte at that address. **V**|00:FA28 → 00:FCC0|00:FA21 → 00:FCC3|00–EA / 00–EA|
|$3C|`zp_actor_index`|1|Saved X for slot dispatch; player index on name screen. **P**|00:B570 → 00:B57F|00:B54D → 00:B55C|00–04 / 00–04|
|$3D|`zp_pattern_ptr_a`|2|First little-endian indirect pattern source used by bank 1. **V**|01:DE60 → 01:CE50|01:DE65 → 01:CE48|00–E9 / 00–ED|
|$3F|`zp_pattern_ptr_b`|2|Second little-endian pattern pointer in same builder. **V**|01:DE65 → 01:CE58|01:DE6A → 01:CE50|00–F0 / 00–F5|
|$41|`zp_control_type`|2|One byte per player: 0 for 90 degrees, 1 for 45 degrees. **J**|00:8576 → 01:CB65|00:8232 → 01:CB5D|00–01 / 00–01|
|$43|`zp_timer_phase`|1|Counts active updates toward next timer tick. **T**|00:A2CD → 00:A2CD|00:A2B0 → 00:A2B0|00–4E / 00–4E|
|$44|`zp_p1_time`|1|Binary timer units for P1. **T**|00:A2EB → 00:A2EB|00:A2CE → 00:A2CE|00–46 / 00–46|
|$45|`zp_p2_time`|1|Binary timer units for P2. **T**|00:A2EB → 00:A2EB|00:A2CE → 00:A2CE|00–41 / 00–41|
|$47|`zp_hud_tile_dest`|1|Low PPU address for $1Cxx digit tile. **V**|03:AC47 → 00:FF02|03:AC50 → 00:FF28|00–F0 / 00–F0|
|$48|`zp_overlay`|1|$FF for normal play, $0F pause, $0C solo finish, 0/1 first two intros. **T**|00:9544 → 00:FE14|00:94D6 → 00:FE21|00–FF / 00–FF|
|$49|`zp_overlay_step`|1|Transition step; negative selects steady overlay processing. **T**|00:9555 → 00:FE18|00:94E7 → 00:FE25|00–FF / 00–FF|
|$4A|`zp_p1_score`|3|Three base-100 digits, most significant first. **S**|00:F9B4 → 00:F841|00:F9AD → 00:F82D|00–5A / 00–5A|
|$4D|`zp_p2_score`|3|Same format at +3 (selector table 0,3). **S**|00:F9B4 → 03:AB0E|00:F9AD → 03:AB17|00–3C / 00–3C|
|$50|`zp_time_award`|1|Intro countdown transferred in steps to player time. **T**|00:A264 → 00:9F82|00:A247 → 00:9F5D|00–FF / 00–FF|
|$51|`zp_intro_scroll`|1|Nonzero requests initial scrolling, cleared at $00F8. **P**|00:93C4 → 00:949F|00:9350 → 00:942E|00–3E / 00–3E|
|$63|`zp_upload_gate`|1|Zero enables indirect PPU copy; nonzero skips it. **V**|00:93F1 → 00:9A16|00:937D → 00:99A8|00–FF / 00–FF|
|$64|`zp_upload_dest_lo`|1|$2006 low for indirect copy. **V**|00:F484 → 00:9A1F|00:F46F → 00:99B1|00–A0 / 00–A0|
|$65|`zp_upload_dest_hi`|1|$2006 high for indirect copy. **V**|00:F48F → 00:9A1A|00:F47A → 00:99AC|00–12 / 00–12|
|$66|`zp_upload_src_lo`|1|CPU upload pointer low; $10 in static setup. **V**|00:F472 → 00:9A26|00:F45D → 00:99B8|00–10 / 00–10|
|$67|`zp_upload_src_hi`|1|CPU upload pointer high; $01 in static setup. **V**|00:F47B → 00:9A26|00:F466 → 00:99B8|00–01 / 00–01|
|$68|`zp_upload_length`|1|End offset for unrolled four-byte copy; $50 in static setup. **V**|00:F497 → 00:9A3E|00:F482 → 00:99D0|00–50 / 00–50|
|$69|`zp_row_lo_table`|2|Pointer to table of row pointer low bytes. **V**|02:805A → 02:92A8|02:8063 → 02:92B1|00–F2 / 00–E4|
|$6B|`zp_attr_table`|2|Pointer to interleaved attribute pointers. **V**|02:805A → 02:93C6|02:8063 → 02:93CF|00–DF / 00–DF|
|$6D|`zp_row_sprite_lo_table`|2|Low-byte table pointer used by row sprite pass. **V**|02:805A → 02:923B|02:8063 → 02:9244|00–FD / 00–E0|
|$6F|`zp_scroll_events`|2|Pointer to scroll-event stream indexed by event offset. **V**|02:805A → 02:B2EF|02:8063 → 02:B2F8|00–E2 / 00–EB|
|$71|`zp_row_hi_table`|2|High-byte counterpart to $69. **V**|02:805A → 02:92AC|02:8063 → 02:92B5|00–FC / 00–D3|
|$73|`zp_row_sprite_hi_table`|2|High-byte counterpart to $6D. **V**|02:805A → 02:923F|02:8063 → 02:9248|00–E0 / 00–E0|
|$75|`zp_visible_last`|1|Last visible-list index; $FF empty. **P**|00:9C58 → 02:F03D|00:9C33 → 02:F060|00–FF / 00–FF|
|$76|`zp_camera_bias`|2|Little-endian camera minus $C0 used for Y projection. **P**|02:EFD8 → 02:F023|02:EFFB → 02:F046|00–FF / 00–FF|
|$78|`zp_menu_delay`|1|Title/menu delay decremented on masked frame boundaries; reused. **I**|00:82C0 → 00:8400|00:82B4 → 00:8389|00–14 / 00–19|
|$7C|`zp_draw_last`|1|Last queued slot index; $FF empty. **P**|00:B565 → 00:EE16|00:B542 → 00:EE01|00–FF / 00–FF|
|$88|`zp_checkpoint`|2|Saved surface/checkpoint selector per player. **F**|01:8807 → 01:D05B|01:87FF → 01:D053|00–28 / 00–28|
|$8B|`zp_racing`|2|Per-player race-active flag, decremented at finish and cleared on timeout. **S**|00:B40B → 00:B40B|00:B3E8 → 00:B3E8|00–01 / 00–01|
|$8D|`zp_in_game`|2|Player participation; unlike $8B retained across finish, cleared on timeout. **T**|00:94ED → 00:8B76|00:947F → 00:8B00|00–01 / 00–01|
|$96|`zp_pattern_step`|1|Countdown for NMI mode 8 upload, negative ends the stream. **V**|00:9E6A → 00:C51A|00:9E45 → 00:C4F9|00–FF / 00–FF|
|$97|`zp_pattern_group`|1|Group selector for mode 8 pattern source/destination tables. **V**|00:9E64 → 00:C51E|00:9E3F → 00:C4FD|00–03 / 00–03|
|$98|`zp_stack_upload_vector`|2|Alternate indirect JMP to unrolled PLA to $2007 sequence. **V**|00:8D25 → 00:9A55|00:8CAF → 00:9A1D|00–9A / 00–9A|
|$9A|`zp_stack_upload_count`|1|Accumulated transfer count tested before stack upload. **V**|00:8D31 → 00:8D2F|00:8CBB → 00:8CB9|00–0B / 00–0B|
|$AF|`zp_course_surface_ptr`|2|Little-endian bank 1 surface directory pointer. **F**|01:9EC3 → 01:80EC|01:9EBB → 01:80E4|00–C4 / 00–C4|

### Audio and other shared state

|Address|Symbol|Bytes|Meaning / test|USA W → R|Europe W → R|Range US / EU|
|---|---|---:|---|---|---|---|
|$B1|`zp_track_index`|1|Track selection on entry, scaled/advanced during setup. **A**|00:F8F9 → 03:A304|00:F8E5 → 03:A30D|00–58 / 00–58|
|$B2|`zp_audio_phase`|1|Tick phase, compared with $B3 on ordinary path. **A**|03:A302 → 03:A523|03:A30B → 03:A527|00–03 / 00–03|
|$B3|`zp_audio_period`|1|Period selected from track table. **A**|03:A309 → 03:A5C9|03:A312 → 03:A5D2|00–03 / 00–03|
|$B4|`zp_audio_stream`|2|Little-endian temporary stream pointer in bank 3. **A**|03:A336 → 03:A345|03:A33F → 03:A34E|00–FF / 00–FF|
|$B6|`zp_audio_scratch`|1|Request ID or saved slot X during opcode dispatch. **A**|03:A2D9 → 03:A35B|03:A2E2 → 03:A364|00–F2 / 00–FB|
|$B7|`zp_audio_vector`|2|Little-endian audio handler vector, also setup pointer. **A**|03:A6A5 → 03:A6AE|03:A6AE → 03:A6B7|00–F9 / 00–C4|
|$D3/$D1|`zp_sound_requests`|4|Four request bytes polled by frame low bits; consumed by audio code. **A**|00:9B18 → 03:A2D5|00:8AA2 → 03:A2DE|00–14 / 00–14|
|$D7/$D5|`zp_event_offset`|1|Offset into scroll-event stream. **P**|02:8065 → 02:B2ED|02:806E → 02:B2F6|00–4C / 00–4C|
|$D8/$D6|`zp_event_index`|1|Index into event flags. **P**|02:8067 → 02:B2FC|02:8070 → 02:B305|00–0A / 00–0A|
|$D9/$D7|`zp_marble_chr_dest`|1|PPU low address for 64-byte $1Fxx marble upload. **V**|01:DD8D → 00:FD28|01:DD8E → 00:FD31|00–C0 / 00–C0|
|$DA/$D8|`zp_marble_aux_dest`|1|PPU low address for 32-byte $18xx companion upload. **V**|01:DD92 → 00:FD6E|01:DD93 → 00:FD77|00–20 / 00–20|
|$EA/$E8|`zp_checkpoint_remap`|2|Bank 1 pointer for checkpoint selector remapping. **F**|01:9ECD → 01:D051|01:9EC5 → 01:D049|00–D3 / 00–D3|

### DMA and scroll staging

|Address|Symbol|Bytes|Meaning / test|USA W → R|Europe W → R|Range US / EU|
|---|---|---:|---|---|---|---|
|$0200|`ram_oam`|256|OAM DMA page: 64 `OamEntry` records of Y (`+0`), tile (`ram_oam_tile`), attr (`ram_oam_attr`), X (`ram_oam_x`). **V**|00:FC18 → 00:851D|00:FC0B → 00:84A7|00–FF / 00–FF|
|$0300|`ram_hud_tile`|16|Digit pattern staging, two groups of eight bytes (also `ram_result_x_frac` during results). **V**|03:ACD0 → 00:FF09|03:ACD9 → 00:FF2F|00–FF / 00–FF|
|$0310|`ram_scroll_row`|32|Reverse-order nametable row; USA also uses it for overlay readback. **V**|02:92B7 → 00:FDE6|02:92C0 → 00:FDEF|00–FF / 00–FE|
|$0330|`ram_scroll_attributes`|8|Eight output attribute bytes for current scroll row. **V**|02:93F7 → 00:FDFF|02:9400 → 00:FE08|00–FF / 00–FF|
|$0338|`ram_attr_shadow`|64|8×8 nametable attribute shadow grid (`$0338..$0377`), indexed by `(row>>2)*8`; overlaps results particle state when inactive. **V**|02:93E5 → 02:93DC|02:93EE → 02:93E5|00–FF / 00–FF|
|$0378|`ram_split_chr`|16|16-byte 2-plane CHR tile captured for sprite-0 raster split (`$0378..$0387`); plane 1 (`ram_split_plane1` at `+8`) gets bit 7 marked. **V**|00:FA4E → 00:FA72|00:FA47 → 00:FA6B|00–FF / 00–FF|

> **Phase-shared staging:** `$0100..$01FF` (`ram_page_one`) shares stack growth from `$01FF` down with `ram_crush_p1`/`ram_crush_p2` (`$0108`/`$0128`) and `ram_pattern_buffer` (`$0110+`, RLE pattern decode / rectangle queue / wave patches / rankings staging). On the results screen, `$0300..$047F` is reused as 32 bouncing particles across two axes at `RESULT_AXIS_STRIDE` (`+$A0`): `ram_result_x_frac`/`x`/`x_dir`/`x_vfrac`/`x_vint` (`$0300..$039F`), `ram_result_y_frac`/`y`/`y_dir`/`y_vfrac`/`y_vint` (`$03A0..$043F`), `ram_result_attr` (`$0440..$045F`), and `ram_result_tile` (`$0460..$047F`).

### Actor structure of arrays (eight slots; names refer to race use)

|Address|Symbol|Bytes|Meaning / test|USA W → R|Europe W → R|Range US / EU|
|---|---|---:|---|---|---|---|
|$0388|`ram_x_frac`|8|World X fractional byte. **P**|00:B06D → 00:8A22|00:B04A → 00:89AF|00–FF / 00–FF|
|$0390|`ram_x_lo`|8|World X integer low. **P**|00:B076 → 00:8A28|00:B053 → 00:89B5|00–FF / 00–FF|
|$0398|`ram_x_hi`|8|World X integer high. **P**|00:B07E → 00:8A2E|00:B05B → 00:89BB|00–03 / 00–03|
|$03A0|`ram_y_frac`|8|World Y fractional byte. **P**|00:B0AF → 00:8A4B|00:B08C → 00:89D8|00–FF / 00–FF|
|$03A8|`ram_y_lo`|8|World Y integer low. **P**|00:B0B8 → 00:8A51|00:B095 → 00:89DE|00–FF / 00–FF|
|$03B0|`ram_y_hi`|8|World Y integer high. **P**|00:B0C0 → 00:8A57|00:B09D → 00:89E4|00–03 / 00–03|
|$03B8|`ram_z_frac`|8|Vertical position fraction. **P**|00:B0EC → 00:B0C9|00:B0C9 → 00:B0C2|00–F8 / 00–F8|
|$03C0|`ram_z_lo`|8|Vertical position integer low, added to screen Y. **P**|00:B0F5 → 00:A7D8|00:B0D2 → 00:A7B7|00–FF / 00–FF|
|$03C8|`ram_z_hi`|8|Vertical position high; projected visibility uses $80 bias. **P**|00:B0FD → 00:A7E3|00:B0DA → 00:A7C2|00–81 / 00–81|
|$03D0|`ram_vx_frac`|8|X speed fraction. **P**|00:8AF6 → 00:B06A|00:8A80 → 00:B047|00–FF / 00–FF|
|$03D8|`ram_vx_int`|8|X speed integer magnitude. **P**|00:8AEF → 00:B073|00:8A79 → 00:B050|00–08 / 00–08|
|$03E0|`ram_vy_frac`|8|Y speed fraction. **P**|00:8AFA → 00:B0AC|00:8A84 → 00:B089|00–FF / 00–FF|
|$03E8|`ram_vy_int`|8|Y speed integer magnitude. **P**|00:8AFE → 00:B0B5|00:8A88 → 00:B092|00–08 / 00–08|
|$03F0|`ram_vz_frac`|8|Z speed fraction. **P**|00:9522 → 00:B0E9|00:94B4 → 00:B0C6|00–FC / 00–FC|
|$03F8|`ram_vz_int`|8|Z speed integer magnitude. **P**|00:9525 → 00:B0F2|00:94B7 → 00:B0CF|00–04 / 00–04|
|$0400|`ram_actor_phase`|8|State-specific phase/counter, e.g. states 7 and 8. **F**|00:9528 → 00:C025|00:94BA → 00:BFFA|00–FD / 00–FD|
|$0408|`ram_actor_state`|8|Nonzero dispatch ID. Players 0/1 normally state 1. **F**|00:BFED → 00:B56B|00:BFC2 → 00:B548|00–1E / 00–1E|
|$0410|`ram_x_subtract`|8|Nonzero subtracts X speed; respawn countdown and name X delta in other modes. **P**|00:8A8F → 00:B104|00:8A1C → 00:B0E1|00–FF / 00–FF|
|$0418|`ram_y_subtract`|8|Nonzero subtracts Y speed; second countdown and name Y delta in other modes. **P**|00:8A9A → 00:B112|00:8A2F → 00:B0EF|00–57 / 00–57|
|$0420|`ram_z_subtract`|8|Nonzero subtracts Z speed. **P**|00:9513 → 00:B0C4|00:94A5 → 00:B0A1|00–01 / 00–01|
|$0428|`ram_contact_handler`|8|Contact dispatch index; negative skips. **F**|00:B25E → 00:B274|00:B23B → 00:B251|00–FF / 00–FF|
|$0430|`ram_draw_id`|8|Drawing selector read by projected actor renderer. **P**|00:EE13 → 02:F0CC|00:EDFE → 02:F0EF|00–FF / 00–FF|
|$0438|`ram_draw_param`|8|State-dependent draw parameter passed to $2D. **P**|00:C442 → 02:F0E7|00:C422 → 02:F10A|00–2A / 00–2A|
|$0440|`ram_screen_x`|8|Projected horizontal byte. **P**|02:EFFF → 01:CC8D|02:F022 → 01:CC85|00–F8 / 00–F8|
|$0450|`ram_screen_y`|8|Projected vertical low byte. **P**|00:9480 → 00:B5AD|00:940F → 00:B58A|00–FF / 00–FF|
|$0458|`ram_screen_y_hi`|8|Projected high byte, $80 in visible page. **P**|00:947A → 00:B5B1|00:9409 → 00:B58E|00–81 / 00–81|
|$0460|`ram_depth_lo`|8|Half sum of X and Y integer low. **P**|02:F00F → 01:CC67|02:F032 → 01:CC5F|00–FF / 00–FF|
|$0468|`ram_depth_hi`|8|Half sum high. **P**|02:F019 → 01:CC78|02:F03C → 01:CC70|00–03 / 00–03|
|$0470|`ram_visible_slots`|8|Visible entity indices, then reordered for drawing. **P**|02:F042 → 02:F058|02:F065 → 02:F07B|00–04 / 00–04|
|$0478|`ram_draw_slots`|8|Actor indices queued for projection. **P**|00:EE1B → 02:EFEA|00:EE06 → 02:F00D|00–04 / 00–04|

### Audio (`Voice*` structs; four-byte stride)

|Address|Symbol|Bytes|Meaning / test|USA W → R|Europe W → R|Range US / EU|
|---|---|---:|---|---|---|---|
|$04A0|`ram_audio_slots`|32|Eight `VoiceSlot` records: kind/status, timer (`ram_audio_timer`), stream PC lo/hi (`ram_audio_pc_lo`/`hi`). **A**|03:A324 → 03:A5E0|03:A32D → 03:A5E9|00–FF / 00–FF|
|$04C0|`ram_audio_regs`|32|Eight `VoiceRegs` records: control, sweep (`ram_apu_sweep`), period lo/hi (`ram_apu_period_lo`/`hi`; rebased SFX high at `ram_fx_period_hi` `+19`). **A**|03:A3A7 → 03:A508|03:A3B0 → 03:A50C|00–FD / 00–FD|
|$04E0|`ram_audio_return`|32|Eight `VoiceReturn` records: repeat return lo/hi, count (`ram_audio_repeats`), phrase lo (`ram_audio_phrase_lo`) / SFX cursor (`ram_audio_fx_cursor`). **A**|03:A777 → 03:A7AE|03:A780 → 03:A7B7|00–F2 / 00–FB|
|$0500|`ram_audio_cmd`|32|Eight `VoiceCommand` records: duration mode, level (`ram_audio_level`), param (`ram_audio_level_param`), pending SFX (`ram_audio_pending_sfx`). **A**|03:A362 → 03:A5D3|03:A36B → 03:A5DC|00–FF / 00–FF|
|$0520|`ram_audio_vibrato`|16|Four music `VoiceVibrato` records: extent, half-cycle left (`ram_vib_half_left`), reload (`ram_vib_reload`), clock (`ram_vib_clock`). **A**|03:A329 → 03:A3DB|03:A332 → 03:A3E4|00–04 / 00–04|
|$0530|`ram_audio_mod`|16|Four music `VoiceMod` records: vibrato delta, bend reload (`ram_bend_reload`), level clock (`ram_level_clock`), bend clock (`ram_bend_clock`). **A**|03:A47E → 03:A450|03:A487 → 03:A459|00–F8 / 00–F8|
|$0540|`ram_audio_bend`|16|Four music `VoiceBend` records: steps left, delay (`ram_bend_delay`), signed delta (`ram_bend_delta`), inversion count (`ram_bend_invert_left`). **A**|03:A811† → —|03:A81A† → —|00–00 / 00–00|
|$0550|`ram_audio_envelope`|16|Four music `VoiceEnvelope` records: target/step, tremolo left (`ram_tremolo_left`), level mode (`ram_level_mode`), reload (`ram_level_reload`). **A**|03:A847 → 03:A4DE|03:A850 → 03:A4E7|00–1F / 00–1F|
|—/$0560|`ram_pal_audio_phase`|1|EU only, add $33 each tick for extra sequencer pass on carry. **A**|—|03:A5B2 → 03:A5AC|— / 00–FF|

### Regional workspace and persistent data

|Address|Symbol|Bytes|Meaning / test|USA W → R|Europe W → R|Range US / EU|
|---|---|---:|---|---|---|---|
|$059D/$059E|`ram_pattern_select`|12|Twelve selector bytes cleared in bank 1 and used for RAM code patching. **V**|01:CC3B → 01:CE0E|01:CC33 → 01:CE06|00–FF / 00–FF|
|$05A9/$05AA|`ram_event_flags`|16|Scroll-event flags, cleared at course initialization. **P**|00:C169 → 02:B2FE|00:C140 → 02:B307|00–FF / 00–FF|
|$05C9/$05CA|`ram_pattern_1840_index`|1|Index into pattern source table for $1840 upload. **V**|00:92F6 → 01:DD3F|00:927C → 01:DD37|00–32 / 00–32|
|$05CA/$05CB|`ram_race_music_gate`|1|Nonzero enables US music APU writes; zero suppresses during pause. Followed by `ram_wand_timer` (`+1`), `ram_wand_race_budget` (`+2`), `ram_wand_course_budget` (`+3`), and `ram_probe_continue_fall` (`+4`, bank 1 fall-clamp result). **A/T/F**|00:857E → 03:A48F|00:8508 → 03:A498|00–0F / 00–0F|
|—/$05D1|`ram_pal_ppu_row`|32|EU-only overlay readback and replay via $2007. **V**|—|00:81A6 → 00:81BF|— / 00–FF|
|$0600|`ram_player_names`|12|Two six-byte names, letters 1..26, $24 during editing. **J**|00:91AB → 00:90A4|00:8483 → 00:902C|00–24 / 00–24|
|$060C|`ram_high_scores`|90|Ten `ScoreRow` records: six name bytes then three base-100 score bytes (followed by 11th bubble-sort slot `ram_score_candidate` at `$0666`). **I**|00:8249 → 00:827E|01:FF05 → 00:8272|00–59 / 00–57|
|$066F|`ram_marble_chr`|64|PPU pattern staging for $1Fxx; also name cursor. **V**|01:CE55 → 00:FD31|01:CE4D → 00:FD3A|00–FF / 00–FF|
|$06AF|`ram_marble_aux_chr`|32|Companion pattern staging for $18xx. **V**|01:CFEC → 00:FD77|01:CFE4 → 00:FD80|00–FF / 00–FF|
|$06CF|`ram_actor_aux`|8|State-specific auxiliary byte/cursor per actor. **F**|00:C017 → 00:C017|00:BFEC → 00:BFEC|00–FF / 00–FF|
|$0700|`ram_pattern_kernel`|93|Two copied, patched executable loops at $0700 and $0728. **K**|01:9EB4 → 00:0700|01:9EAC → 00:0700|00–FF / 00–FF|
|$0760|`ram_overlay_seed`|32|Copied during course upload and read when building overlay graphics (shares base with 108-byte `ram_aerial_tiles`). **V**|03:D884 → 03:ABE8|03:D88D → 03:ABF1|00–F7 / 00–F7|
|$07CC|`ram_score_glyphs`|14|Two 7-tile HUD/results score glyph strips: P1 (`$07CC..$07D2`) and right-aligned P2 (`ram_p2_score_glyphs`, `$07D3..$07D9`). **V**|03:AB64 → 00:9C18|03:AB6D → 00:9BF3|00–CB / 00–CB|
|$07F2|`ram_respawn_count`|2|Per-player counter incremented in state 9 up to $14. Followed by `ram_pattern_actor` (`$07F4`) and four 2-player captor target coordinate columns `ram_capture_target_x_lo/hi`, `ram_capture_target_y_lo/hi` (`$07F6..$07FD`). **F**|00:BFD9 → 00:BFD2|00:BFAE → 00:BFA7|00–14 / 00–14|

# Raw region extraction (survey of 2026-10-13)

Task tracker for this work; tick items as they land. No commit until the
user verifies and says so.

## User requirements (apply to every item)

- Extract as much as possible into editable sources (JSON / PNG) that the
  build turns back into exact bytes; `make verify` after each item.
- A pointer table and the strings/records it points at come from ONE JSON:
  the generator emits both the data and the table (e.g. calendar).
- Derive what can be derived instead of storing it (e.g. month/weekday
  abbreviations = first 3 letters in capitals, stored only if different;
  card sort rank computed from names). Keep JSON shapes simple: a list when
  entries have no properties (weekdays), an object keyed by name when they
  do (`"January": {"days": 31}`).
- Text: a plain string, or a list of lines when it contains "#n" (the line break); `gxda.strtab.join_lines`/`split_lines`.
- Every duplicate copy of the same data (e.g. second weekday copy in
  system_string.S) is generated from the same JSON too.
- Tokens: like cards, one `tokens.json` holding all token info (names,
  stats, art reference), used to build every place token data appears.
- Event scripts: work out the VM fully, then build an event DSL with named
  commands and export each event (script) as its own file; the build
  compiles them back. Text referenced by id should be readable in the DSL.
- ROM-derived JSON is gitignored and written by `export_<name>.py`
  (`JSON_DATASETS` in the Makefile); names/registries that are authored
  are committed.

## Items

- [x] 1. Card alphabetical rank table `0xF59558` (generated from `card.json` names; `card_sort_rank.S`)
- [x] 2a. Calendar: month lengths + month/weekday name tables `0x17F3B34` -> `calendar.json` (both weekday copies)
- [x] 2b. Other string pointer tables: friend-duel accept/decline lines `0x17F31F0`/`0x17F3210`; character bios `0x17F3360` (+AM/PM/Night); password messages `0x17F37F0`; effect messages `0x17D9664`; staff credits `0x17F387C..0x17F3A18` (nested section tables); JP debug name list `0x17F468C` (strings at `0x17D77C0`)
- [x] 3. Tokens: `tokens.json` (names, stat records `0x10A053E`, art table `0x10A0610`) + 80x80 art PNGs
- [x] 4. Small booster-pack images `0x14C3598` (49 x 48x72 8bpp, palettes `0x14ECB18`)
- [x] 5. Boot bitmaps `0x5F8D20`, `0x602348` (240x160 8bpp)
- [x] 6. Name-entry keyboard layouts `0x1453978` -> JSON
- [x] 7. JP story-duel list `0x17F4738` (71 x 516 B) -> JSON
- [x] 8. Sound lookup tables `0x5E66C0..0x5EF660` -> labeled tables
- [x] 9. Location backgrounds `0x12A45D0` (26 locations x 9 variants; tiles/map/palette)
- [x] 10. Background sets `0x173E920` (map/palette/tiles triplets)
- [x] 11. Duel-field backgrounds `0x10BDE20` (19, palettes `0x11049D0`)
- [x] 12. Tile sheets `0x1106818` (12, palettes `0x1112848`, maps `0x1106368`)
- [~] 13. Event scripts `0x13EB200` (u16 offsets, 1224) / `0x13EBB90` (stream) -> event DSL, one file per event
- [x] 14. UI asset table `0x142CA90` (76 slots -> 39 distinct blobs, `0x142CBC0` used by 35 slots as a
      placeholder): mixed 32-byte palettes, 4bpp tiles and 1280-byte maps, some size-prefixed;
      needs each slot's loader traced (`_F_0809D650`, `_F_080A3F08`..`_F_080A6038`)
- [x] 15. Effect region `0x118E2D8` (`_F_08083BA8`/`_F_08084104`): golden creature as an 8bpp OBJ
      sheet (`0x118ED38`, 512 tiles, 224-color palette `0x118EB78`; arrangement comes from the
      `_F_080835E4` state machine, not traced), BG maps `0x1196D38`/`0x11A4144`/`0x11A8A0C`/`0x11AE700`,
      scanline scroll/blend tables `0x11BD5A8`/`0x11C8EA8` (`_F_08083DF0`)

## Event script VM notes (so far)

- Script n = `0x13EBB90 + 2 * u16[0x13EB200 + 2n]`; `F_0809FEE8(n)` returns it,
  callers store it at `0x03001820 + 12` (current script pointer).
- Command = u16 header + params: bits 0-10 opcode, bit 11 "run immediately /
  continue", bits 12-15 length in halfwords (header included). Stream parses
  cleanly to `0x13F6012`.
- Commands with bit 11 clear are "step" commands: the stepper in `roomUiUpdate`
  skips bit-11 commands and runs the next step command through `F_0809E280`
  (handler table `0x17D6FAC` = `0x17D6F98` + 5 entries); a handler returning 0
  waits (rerun next frame), step opcode 0 ends the script. Bit-11 ("immediate")
  commands use the table at `0x17D6F98` directly (only opcodes 1, 2, 3 occur) and
  run as a block via `RoomScriptExecutor` (called from `RoomMenuTransitionUpdate`).
- 1224 table entries, 1042 distinct starts (script 0 shared by 183 = empty event).
  Scripts are not all terminated (e.g. script 10 ends with step op 14 and runs into
  script 11), so events are cut at every distinct start; files rebuild in ROM order.
- Step opcode 5 (`DialogShowWithDuelistPortrait`): first param is a text id (all 1895 uses valid); text id ->
  `ui_string_offsets_en` (u32 offsets from `EVENT_DATA`) -> string
  (`GameUiStringById`, ids 1..0x11AA). So the event dialogue already in
  `event_data.S` is what the scripts display.

### Event DSL plan
- [ ] E1. Name every opcode + params from its handler -> committed `src/data/event_opcodes.jsonc`
      (all used opcodes named; still "?": card_mark, npc_fade, timed_duel(_end), pick_gift_card, appointment,
      name_entry, graduation, op_39/45 screens, op_57, if_cards(_else); packed params + enums done)
- [x] E2. `export_events.py`: one `.evt` file per event start (gitignored, ROM-derived),
      one command per line, registry names, dialogue text shown with its id
- [x] E3. `format_events.py`: compile back to the stream + offset table (byte-identical)
- [x] E4. Inline editable text: `say [id] "text"`; the text pool and its offset table are generated
      (`format_text_pool.py`), event texts from the .evt files, the rest from `text_pool.json`

## Round 2 survey (2026-10-14, after commit 3398d70; 96.71% decoded, 1.10 MB raw)

Method: every copy call in the function sources (LoadDataInWordChuncks,
F_080E1CBC, F_080E3D74, F_080DC76C, ...) with its tracked dst/src/size,
mapped onto the remaining raw regions (sizes and kinds are exact where the
call has constants).

- [x] R1. Songs `0x191970..0x1EE230` (379 KB, biggest item): format solved (gxda/music.py);
      needs a per-track command text form that rebuilds byte-exactly (like the event DSL),
      MIDI stays an export.
- [ ] R2. OBJ sprite sheets + palettes still raw (~60, F_080E3D74 w x h tiles + 32-byte
      palettes) in 0x1112FA8, 0x1270450, 0x1279440, 0x129A9E0, 0x1453D00, 0x145C338,
      0x14F34C4, 0x14F59D8, 0x150C144, 0x150EC74, 0x1511EA4, 0x1529BA8, 0x1532B1C,
      0x1538B54, 0x1119DAC: add to ui_gfx.jsonc (names from the loading screens).
- [ ] R3. BG screens: tile block + palette + 30x20 map(s) drawn by F_080DC76C (title
      screen 0x172950C..0x17368BC incl. EN/JP variants; 0x11E10D8 special-win BG;
      0x1141354/0x1142E24/0x1143CB4; 0x1144708 + maps; 0x114C38C; 0x1521A48 + 3 maps;
      0x150F9F4; 0x1532FCC; 0x15352CC; 0x152B138; 0x1453D00; 0x1511EA4; 0x144E1EC ...):
      new registry + tool that composes them through their maps (tile base from the
      VRAM destination).
- [ ] R4. AI duel quotes `0x17D80C0..0x17D948C`: records {u16 card ordinal / u16 ?,
      text pointer} -> duelist lines ("It's my turn!  C'mon, no whammies..."); JSON with
      the strings.
- [ ] R5. Written exam questions `0x1430BE0` (offset table) / `0x1430F10` (28-byte
      records, RE/written_exam_structure.md) + `0x142C75C` index table -> exam JSON.
- [ ] R6. JP token names `0x10A01C4..0x10A0490` (user-glyph kana) -> tokens.json name_jp.
- [ ] R7. Misc tables near the end: `0x17F3BE4` (u16 pairs of card ordinals),
      `0x17F4578` (cumulative u16 table, many refs), `0x17D643E` (duel-field sprite
      positions), `0x17EC6F0` / `0x17ED434` / `0x17ED590` (field layouts), `0x17EFA54`,
      `0x17F2B44` (before pack data), `0x17D9678` card_type_category_lut.
- [ ] R8. Sound: wave shapes `0x5E66C0` (GB wave channel), volume table, PSG fine steps;
      boot table `0x5EF650` + tiles after it (`0x5EF658..0x5F8D20`).
- [ ] R9. Font side tables `0x1435478` (narrow glyph data?) and `0x1440954` (all 0x0C).
- [ ] R10. Location-background extras `0x13E9130..0x13EB200` (overlay set + animated tiles),
      `0x13F6012..0x13F6DF0` after the event stream (referenced by _F_080CC45C).
- [ ] R11. Code: ~50 functions still raw (pool outside range, ARM code incl. crt0);
      literal naming 29% (RAM addresses mostly unnamed).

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

# Decode backlog

Living list of ROM regions and structures that can still be decoded. Tick items (`[x]`) as they land; add new findings at the end of the ranked list.

## Context

The function import is committed (`44d3bd3`, coverage 40.78% → 43.57%). You asked me to look through our assembly for data locations and structures, check what the yugiohgx-da repo and wiki decode, and keep a running file of what can be handled. On approval, this list goes into the repo as `docs/superpowers/plans/2026-10-09-decode-backlog.md`. That is a living backlog; tick items off as they land.

Method:
- Ran a scan of every `=0x08xxxxxx` / `.word 0x08xxxxxx` literal in `src/asm/func/*.S` against the raw `.incbin` slices of `main.S`, so each raw region shows which functions reference it.
- Took byte statistics and header probes of the largest raw regions from `tools/coverage.py`.
- Compared against the reference repo (`registry.py`, `rom.py`, `sound.py`, `japanese_encoding.py`, `tests/baselines`) and its wiki (commit e974a03).

Sizes are file offsets; % is of the 32 MiB ROM.

## Items, ranked by gain ÷ effort

### [x] 1. ROM tail filler, 0x17FD8D0–0x2000000: 8,398,640 B, **25.03%** (confirmed)
- These bytes are MSVC `rand()` seeded with 1: `s = s*214013 + 2531011; byte = (s >> 16) & 0xFF`. I checked every byte of the tail against the generator: exact match.
- The same stream appears in Ultimate Masters (`0x1ED51DC`) and GX Mezase (`0x18286A4`). It's Konami's mastering padding, starting wherever the data ends.
- How to handle:
  - Add `tools/gen_filler.py`, about 10 lines, writing `tmp/generated/rom_filler.bin`. Generation takes about 3 s. Or emit it on the fly with `.rept`-free Python into a bin.
  - In `main.S`: `.incbin "rom_filler.bin"`, and add a Make rule with a stamp.
  - Note it in `RE/research/data_policy.md`. This is generated from a formula, not extracted from the ROM.
- Done: `tools/gen_filler.py` + `rom_filler.bin` rule; coverage 43.570% → 68.600%.

### [x] 2. Thumb function-pointer tables in raw data
- Pointer tables that sit in raw data regions:
  - `0x17FD89C`: 12 thumb pointers just before the filler (`0x080ED461`…)
  - `card_effect_table` `0x17DA800`: 887 × 28 B records containing handler pointers (wiki)
  - `room_interaction_table` `0x17EDA00`
  - `0x17D8054–0x17DFE78` (32 KB) and `0x17EDD44–0x17F0BC8` (12 KB): many small tables referenced by 20+ functions
- Handle: a one-time scan for words equal to `function+1` or a known label inside raw slices, then rewrite those slices as labeled `.word Name+1` tables. Structured records (the effect table's 28 B layout) get a per-field `.hword`/`.word` macro.
- Gain: semantic links (code xrefs from data), not much coverage.
- Done (data-table area 0x17D54A0..0x17FD8D0 only): 2146 pointers as `.word Name+1`, 58 `D_XXXXXXXX` labels where code loads the table; `card_effect_table` in 7-word records. Coverage 68.600% -> 68.680%. Pointer-like words in graphics/sound regions were left alone (likely coincidental).

### [x] 3. Tiled-scene graphics: ~4 MB (confirmed same format)
- Format (`RE/research/card_pile_backgrounds.md`): u16 pal_n + 6 B filler + BGR555 palette, u16 tile_count + filler + 4bpp tiles, u16 pairs + filler + {src, dst} map pairs.
- `0x14EEF58–0x1772E14` (2.6 MB, 158 code refs from menu/UI functions such as `_F_080BF110` and `_F_080C4838`) starts with exactly this header (`10 00 ×4`, then 16 colors).
- `0x12515F4–0x13F6DF0` (1.7 MB) holds the 8 card piles (~160 KB) followed by more scenes (62 code refs).
- The earlier skip was about re-encoding (tile dedup and map synthesis). A lossless editable form avoids that: one PNG tile sheet per scene (tiles in ROM order, palette embedded) plus JSON holding the map pairs and filler bytes. The rebuild packs them back verbatim, with no dedup needed. The reference decoder `rom.py::_decode_card_pile` covers the parse side.
- Coverage up to about +12 pts. Needs an exporter, a formatter and Make rules, using the same pattern as `export_duelists.py`/`format_duelists.py`.
- Attempt reverted (d1af52d): the 558 "scenes" were byte-exact but most rendered as garbage. The triple-repeat header check accepts things that are not tiled scenes, or the format differs per screen. Next attempt is reviewer-in-the-loop: render each candidate (composed screen and raw tile sheet) into a contact sheet keyed by offset; the user labels which are real, what they are, and what looks wrong; only confirmed formats get an exporter.
- Review tool landed: `tools/review_gfx.py`. Composed renders (map pairs applied, palette banks, flips) look correct for the first samples (UI card frame at `0x14EEF58`, duel card-pile background at `0x1251614`), so the reverted extraction was probably right about the format; the misleading part was the PNG form (raw deduplicated tile sheet with a 16-color preview palette). The next export should keep an image the user can recognise: the composed screen as the editable PNG, plus the tile order/map in JSON.
- Done (reviewed): 41 named scenes + card-back and 42 card-front rotation animations (546 images) via `export_scenes.py`/`format_scenes.py`, registry `src/data/scenes.jsonc`, review verdicts in `src/data/gfx_review.jsonc`. Coverage 74.978% -> 81.592%. Remaining scene-format candidates stay raw until reviewed.

### [ ] 4. UI graphics bank, `0x10BD7B8–0x11F24DC` (1.26 MB, 153 refs, 67 functions)
- Mixed small assets: 4bpp tiles and 32 B palettes, and 1bpp 8×8 fonts (`0x10BDC58`: digit glyphs `70 50 50 50…`).
- Handle: walk the code-referenced boundaries (the literal table already gives each asset's start). Size each asset from the loader's length argument (CpuSet/DMA count in the caller) and export it as PNG + `.gbapal`, reusing `tools/bintopng`.
- Coverage up to +3.8 pts. Medium effort; it's per-loader analysis.

### [x] 5. Japanese card names: offsets `0xF59EBC`, strings `0xF5B180–0xF61183`
- Encoding is SJIS plus the F0–F2 user pages: kana sit at F1/F2 by formula (`japanese_encoding.py`), and `ー`/`・` are at F0.
- Handle:
  - Register the kana pages in `src/data/sjis_ext.json`, or teach `gxda.textcodec` the formula.
  - Add `name_jp` to the `card.json` extraction.
  - Have `format_cards.py` emit `card_names_jp`/`card_name_offsets_jp` like the English ones.
- Also: `0xF59558–0xF59EBC` is a per-card u16 table (1201 entries, starts `ffff`). Its meaning is unknown; probe it next to the JP data.
- Small coverage gain (~30 KB), but it makes the JP strings editable.
- Done: `card.json` `name_jp` + `card_names_jp.S`; coverage 75.922% -> 76.010%. Follow-ups: identify the 883 non-kana glyph pairs (likely via the font, item 7); the u16 table at `0xF59558` (1202 entries) is still raw.

### [ ] 6. Sound remainder: `0xF26AC–0x1EE230` (1 MB) and `0x5E66C0–0x7A8620` (1.8 MB)
- In the first region, the bytes after the last function hold a pointer table at `0xF2D50`, referenced by `SoundNoteInit` (about 650 KB of data behind it), and a block at `0x191970` (379 KB, `_F_080F0BEC`).
- The second region is 58% zeros. It holds wave/sample data (`SoundLoadWaveData`) plus small lookup tables at `0x5ECCCC`/`0x5EF50C…` (frequency/volume LUTs).
- Handle: extend `gxda/sound.py` the same way the MATRIX archive was done (labeled slices first, then decoded blocks). Small LUTs become labeled `.hword` tables.
- Coverage up to +8 pts. Needs real format work; investigate first.
- Done (part 1): `0xF26AC` memcpy decoded; the pre-archive PCM bank (pointer table `0xF2D50`, 37 samples `{0x800, len, -1}` + signed 8-bit PCM, to `0x191970`) is exported as `src/audio/direct/direct_NN.wav` and rebuilt by `format_sound.py` (`sound_direct.S`). Coverage 72.780% -> 74.718%. Left:
  - `0x191970..0x1EE230`: second song bank read by `_F_080F0BEC`: 46 records x 36 B (`u32` sequence pointer, often odd/unaligned, + 16 `u16` track offsets) at `0x191970`, sequence bytes from `0x191FE8`. Next step: check whether the MATRIX tracker parser (`sound.parse_song_events`) reads these, then export MIDI like the archive songs.
  - Post-archive `0x5E66C0..0x5EF650` (~36 KB): sound LUTs (`0x5ECCCC` note/frequency table used by `SoundNoteInit`, wave data at `0x5E70CC`, small index tables to `0x5EF650`).
  - The rest of `0x5EF650..0x7A8620` is NOT sound: boot/UI tables (`0x5EF654`, `0x5F8D20`, `0x602348` read by `_F_08000230`/`_F_08000E88`), a pointer table at `0x60BA48` (`_F_08001B44`/`_F_08001C78`), and 8bpp character art tiles (`0x640100..0x790000`; faces visible in a tiled render). Belongs to item 4. Note: the words at `0x17ED690` that look like pointers into this area are `{x, y, u16}` grid records, not pointers.

### [x] 7. Font: `0x14345A4` glyph index (3792 B, SJIS codes `8140 8141…`) + glyph data `0x1435474` (95 KB)
- Handle: export to a PNG sheet plus a code list. The SJIS index is regenerated from the list.
- About +0.3 pts; good for translation work.
- Done: code list (1895 + 0 terminator) -> `src/data/font_codes.json`; 10-px and 12-px 1bpp fonts (u16 rows, bit 0 = rightmost pixel; sizes/bases from descriptors at `0x17F3D14/24/34`) -> `src/png/font/font10.png`/`font12.png`. Coverage 74.718% -> 74.978%. `textcodec.decode` no longer crashes on undecodable SJIS pairs (NEC 0x87xx).
- Left: small tables `0x1435478..0x1437548` (192 B of {5,10} pairs, two 2112-B tables pointed to by `0x17F3D3C`, and a block that starts with what looks like half-width glyph rows) and the 0x0C-filled table at `0x1440954` (widths?). The F0-F2 user glyphs (JP pool) map to glyph index `(code & 0x7F) | ((code & 0xF00) >> 1)` in `F_080DE640`, which collides with normal indices, so they are probably drawn from one of those smaller tables; identifying them is the route to naming the 883 unknown JP pairs.

### [ ] 8. Text-side tables
- UI string offsets at `0x14280B0` (raw; the strings are already `event_data.S`). Generate them from labels, the same way `card_name_offsets` is.
- Exam database: offset table `0x1430BE0` (0x330 B) and records at `0x1430F10` (wiki layout: type, card id, answer ids, template offset). Turn them into `exam.json` alongside the existing `exam.S` strings.

### [x] 9. Card-display graphics: `0xF61184–0x10A0490` (1.25 MB)
- A BGR555 gradient palette is followed by small-index bitmap data. It's loaded by `LoadCardDisplayToVram` and `LoadDuelParticipantCardDisplay`.
- Handle: trace the loader's stride and dimensions, then use the same PNG + bitcorr path as card art.
- Done: these are per-card thumbnails, 1201 x (64 B palette at `0xF61184`, 32x32 8bpp at `0xF73DC4`), now `src/png/card_thumbs/<passcode>.png` via `export_card_art.py`. Coverage 76.010% -> 79.904%. Left raw: 716 B after the bitmaps (`0x10A01C4..0x10A0490`).

### [ ] 10. Code fix-ups left from the import
- 52 functions still raw (48 with a pool outside the map boundary, 4 ARM, including crt0 at `0xC0`).
- 341 raw `b.n` mark Ghidra mis-splits. Merge each mis-split pair into one file.
- ARM code: decode with `objdump -marm` using the same import style.
- Not much coverage, but `gen_split_functions_plan.py` reaches an empty backlog.
- Partly done: 177 missed entry points labeled inside their owning files (raw `bl`/`b` targets), 29 mis-split groups merged; raw cross-file branches 341 -> 91; coverage 68.680% -> 68.798%.
- Left: 17 functions with a pool outside their range (merging failed or would cross a non-function include), 3 ARM blocks, 91 raw conditional branches to farther files.
- `gen_split_functions_plan.py` now over-reports: it expects a `_F_X.S` per `bl` target and does not see global entry labels inside other files. Teach it to accept any defined label.

### [ ] 11. RAM naming (semantic, ongoing)
- 5606 unnamed RAM literals. The top ones are `0x03000040` (885 uses), `0x02019F00` (418), `0x0200A2A0` (388) and `0x02028160` (378).
- Checked our notes: the cheats file is empty, and `RE/RE.txt` only has the 7 addresses already in `const.inc`. New names will have to come from tracing code (or emulator RAM watching), and any new `.equ` needs your OK, per the earlier LifePoints mix-up.

### [ ] 12. Derive hardcoded counts in older exporters
- `export_card_art.py` (`NUM_CARDS = 1200`), `export_locations.py` (`NUM_LOCATIONS = 26`), pack slot count in `gxda.shop`: read from card.json / locations.jsonc / ROM tables instead (same rule as the duelist refactor).

## Suggested order
1 (the big win, small effort), then 2, then 10, then 3, then 5, then 4/7/9, then 6. 8 and 11 are opportunistic.

## Verification (every item)
- `make verify`: byte-identical.
- `python3 tools/coverage.py`: report before and after numbers in the commit message.
- `make check-tools` when `tools/gxda` changes.

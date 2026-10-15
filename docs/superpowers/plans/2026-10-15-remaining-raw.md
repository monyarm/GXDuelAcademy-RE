# Plan: the last raw regions (round 4)

**Status 2026-10-15: done, 100.000% covered (no original.gba slices left).**
A-E and G are done; see "Results" at the end. Open items: the meaning of
the `table_<OFFSET>` tables (D), and the review of tmp/review/round4/.

State 2026-10-15: 99.967% decoded, 11 032 bytes raw in 199 `.incbin` slices
(`python3 tools/coverage.py`). Survey method: `coverage.py --json` regions,
literal references from the function sources (`=0x08xxxxxx` / `=0x09xxxxxx`),
and the bytes themselves. Same rules as before: a ROM-derived source per item
(JSON / PNG / formula), names in registries, `make verify` after every item,
nothing committed before review.

The work splits into 6 groups. The order: cheap mechanical items first (A),
then the remaining graphics (B, C), then tables that need reader analysis (D),
then the leftovers (E, F).

## A. Mechanical: padding, size words, pointer pairs (~1.2 KB, 159 tiny slices)

80% of the slices are under 16 bytes. They follow three patterns:

- **A1. Location thumbnails (0x17748A4..0x17D5420).** 63 `u32 0x1800` size
  words (0x1800 = one 96x64 8bpp thumbnail) and 64 runs of 12 zero bytes that
  pad each blob to 16 bytes. `tools/format_locations.py` emits each blob
  without them; make it write `.word <byte size>` before each blob and
  `.balign 16` after it (both derived from the image). This removes ~127
  slices at once.
- **A2. duel_text pointer pairs (0x111AA8C, 0x111E294, 0x112B370, 0x112F378,
  0x112F8C0, 0x11328C8, 0x1139F2C, 0x113DB34).** 8 bytes each: `{tiles,
  layout}` (or tiles, tiles+N) pointers in front of each duel_text sheet.
  Emit them from `format_ui_gfx.py` as a `"header": "pointers"` option on
  those entries, or as `.word` lines in main.S with the existing labels.
  Find the reader first (likely a table walked by the duel-text code) so the
  field meaning goes into the comment.
- **A3. Other zero padding (4 / 8 / 2-byte runs).** Each one is alignment
  in front of a generated include: replace it with `.balign N` in main.S where
  the next object needs it, or let the generator emit the alignment. Check
  that each one is really alignment (the run ends on an N-byte boundary) and
  not data.
- **A4. Odd small words.** `0x17EDAB4` (a Thumb function pointer
  0x0809FB75 + 0), `0x5EF52C` (sound_channel_map, 8 bytes),
  `0x147EBAE` (u16 0x24), `0x17DA7FC` (0xFFFFFFFF), `0x17F0DC0` (12 bytes),
  `0x008B4A8` (pointer pairs inside the code region). Read the code
  that uses each and write it as labelled `.word` / `.hword` lines with a
  comment. These are too small for a tool.

## B. Graphics with a missing owner (~3.4 KB)

- **B1. Duel HUD maps 0x1106368 (+ 0x20 bytes before it) and 0x1112A18**,
  30x20 each, copied by `_F_0809A1E0` (the first with +1 per entry and tile 0
  skipped, the second as is into 0x06001800). Their tiles belong to other
  assets: `number_glyphs` (VRAM tile 2+) and the room frame tiles (VRAM tile
  64+). Extend `bg_screens.py` with `"tiles_from": [{"asset": <ui_gfx key or
  table>, "vram_tile": n}, ...]`: the screen owns only its maps (and no tile
  block), and the composed PNG is display-only for tiles it does not own (a
  changed pixel in a foreign tile is an error, like hidden tiles). The 0x20
  bytes at 0x1106348 need their reader identified first (palette?).
- **B2. Unreferenced tiles: 0x150E5E4 (0x2A0, before the PDA call dialog
  scene) and 0x1539C14 (0x100, between the password swirl tiles and its
  palettes).** Render them with the neighbouring palettes. If 0x1539C14
  continues the swirl sheet, extend `swirl` to 0x400. Otherwise add them as
  `ui_gfx` sheets with `view_palettes`.
- **B3. 0x1105A98 (0xF0)**: 120 u16 with bank 8 set, right before the
  `number_glyphs` tiles. Probably an unused map over those glyphs. Compose
  it with `number_glyphs` once B1's `tiles_from` exists. Otherwise it stays a
  labelled `.hword` table.
- **B4. 0x1467938 (0x248)**: mostly zeros, with what looks like a palette at the
  end. Split it into zero fill and a palette, then attach the palette to the
  sheet it belongs to (the deck sort_keys buttons come right before it).

## C. Palette-only data (~1.5 KB): palette steps as animation frames

- **C1. destiny_board_palette_steps (0x11D79B4, 24 palettes)**: BG palette
  animation stepped over `scene_destiny_board` (`_F_080846FC`).
- **C2. Password palettes 0x1539754 (14 palettes)**: `_F_080D6404` loads them
  into OBJ banks 3-7; some are gradient steps.
- **C3. 32-byte palettes: 0x153DD54, 0x15352AC, 0x1504478 (`_F_080C22F0`),
  0x14F4E64, 0x1142DE4 (`_F_0808C658`), 0x1112898; and 0x10BB778 (7 palettes,
  `_F_080DD7C4`).**

Form (decided 2026-10-15): palette steps become **animation frames** where
the image already has an animation file, otherwise **extra copies of the
sheet**:
- Scenes (C1): a scene option `palette_steps` {at, count, bank}. The exported
  APNG gets one frame per step (frame 0 = the scene's own palette, frame k =
  step k in that bank), using the per-frame palettes the scene APNGs already
  support. The rebuild takes each step palette from its frame and requires
  the pixels of every frame to match frame 0 (only the palette may change).
- OBJ sheets (C2, C3 where the sheet is known): the steps are extra palettes
  of the sheet (`ui_gfx` palette lists), i.e. extra stacked copies. If the
  sheet has a darkFunction layout, also add one animation per step so the
  effect can be previewed in the editor.
- BG screens: `palette_sets` (side-by-side copies, as final_countdown /
  gray_panels already do).
- A palette whose user stays unknown after tracing its reader is attached to
  the nearest sheet loaded by the same function, and the comment says so.

## D. Tables that need their reader analysed (~3.3 KB)

Each one: read the function(s), name the fields, then emit a JSON dataset
(`JSON_DATASETS`) or derive the table from existing data. Items, largest first:

| Offset | Size | Readers | First guess |
|---|---|---|---|
| 0x17F358C | 612 | `_F_080D5B0C`, `_F_080D5B88`, `_F_080D583C` | records starting with a Thumb function pointer (0x080D197D): a screen/state table |
| 0x17D5F3A | 586 | `replaceMonsterOrSpellInTemplate`, `_F_08004334`, `_F_08009EE8` ... | card-text template / duel rule data |
| 0x17D9520 | 324 | `_F_0804D3FC` | starts with zeros; AI or duel table |
| 0x17FD75C | 320 | `_F_080EA740`, `_F_080EAD10` | 79 pointers into the text area at 0x0946Dxxx: a string table (strtab) |
| 0x17F322C | 308 | `_F_080C29F4`, `_F_080C2BD0`, `_F_080C2D40` | ascending u32 (1, 2, 3, 4, 5, 7, ...): PDA id list |
| 0x17D621C | 288 | `_F_08012460` | duel table (values 200 ...) |
| 0x17F33C4 | 276 | `_F_080C4E78` | u16 pairs / coordinates (PDA layout) |
| 0x17D7BD4 | 256 | `_F_080026DC`, `_F_080028F0` | 256 bytes starting 0..23: check for a permutation / formula |
| 0x17FD6A8 | 164 | `_F_080E96FC` ... `_F_080EA084` | ascending u16 offsets: a string offset table |
| 0x17EF8DC | 128 | `_F_080B7790`, `_F_080B7DEC` ... | deck-edit bit flags |
| 0x17EDD44 | 112 | `_F_080A95EC`, `_F_080AE0C0`, `_F_080AE5A8` | Shift-JIS text then u16 coordinates |
| 0x17EF960 / 9A8 / 9F0 | 68 each | none found | Shift-JIS screen titles ("デッキ編集画面"), padded: unused JP strings; emit with `.sjis` |
| 0x17ED9F4 | 68 | `_F_08092210` | 12 pointers |
| 0x17EDE10 | 64 | `_F_080B0D7C` | small header table before related_cards |
| 0x17F0D50 | 56 | `getRankTitle` | 14 pointers to rank-title strings: give the strings labels, emit the table from those labels (`gxda.strtab`) |
| 0x17F3D14 | 48 | font code | the font descriptors `gxda/font.py` already reads: generate them from the font registry in `format_font.py` |
| 0x17F3B04 | 48 | `_F_080DBC70`, `_F_080DC120` | small u16 table |
| 0x17F3808 | 16 | `_F_080D62F0` | u16 ramp (0x6D8 ... 0x3FFF): look for a formula |
| 0x17DDAF8 / 0x17DCDD8 | 28 each | none found | record headers next to deck data (pointers to 0x0803xxxx): check against the decks tools |
| 0x17E15F0 | 24 | `_F_08077544` | 5 pointers |

Strings: wherever a table points into the system string pool, the strings
move into the dataset that owns the table, as was done for calendar /
help_texts.

## E. Sound leftovers (20 bytes)

`sound_noise` (12 bytes, 0x5E70C0) and `sound_channel_map` (8 bytes): read
the PSG noise setup in `_F_080EFA64` to get the fields. Then write them as
`.hword` / `.byte` with comments in `format_sound_tables.py`, or as a formula
if one shows.

## F. Raw by choice

- Nothing beyond the MSVC rand() filler at the ROM end (already generated,
  not counted). The card-pile backgrounds are extracted (scene table
  `card_list_background`); the old AGENTS.md note saying otherwise was stale.

## G. Review folder

After A-E, copy every image extracted or changed in round 4 into
`tmp/review/round4/` (keeping its `src/png` subpath), with an `index.html`
that shows each one at 4x with its ROM offset, its reader functions and its
palette, and the APNGs animated, for a visual check before the commit.

## Verification

Same as the earlier rounds: `make verify` after each item; for each new
source type, a clean regeneration (delete the extracted output, `make
verify`) and one edit test. Also `make check-tools`, and
`tools/coverage.py` before and after each group. Tick the items in
`docs/superpowers/plans/2026-10-14-raw-region-extraction.md` and update
AGENTS.md.

Expected end state: A, B, D and E bring raw down to the palette group C plus
whatever D shows to be unreadable. That is about 1.5 KB before C and close
to 0 after it, out of 32 MiB.

## Appendix: the deleted function files

`git status` shows 113 deleted `src/asm/func/_F_*.S` files and 9 new ones.
They come from the R11 code pass. The one-time bulk import had split some
functions in the middle (a literal pool in the next file, branches into
another file). Each such function was regenerated from the ROM as one file
following its control flow, and the fragments were removed. For example,
`F_08012460` came from 59 files and `F_08027D3C` from 38; others are
`F_0800C090`, `F_08023D6C`, `F_080652C0`, `F_080674DC` and `F_08077544`.
`crt0.S` is the hand-written ARM reset/IRQ code. The bytes are unchanged
(`make verify`).

## Results

- A: location thumbnails write their size words and alignment; duel_text
  JP/EN pointer pairs as labelled words; zero runs as `.balign` or table
  terminators; small words written out; `card_total_number` derived from
  card.json.
- B: `duel_hud` (bg_screens `tiles_from`); unused 30x4 box map as a labelled
  `.hword` table; unidentified tile blocks under `ui/unused/`.
- C: Destiny Board steps as APNGs (scene_palette_steps.py); password,
  card-type BG and other single palettes attached to their sheets.
- D: lesson titles and chapter tables (strings labelled in place), rank
  titles, font descriptors (format_font.py), deck screen records with their
  Shift-JIS names, toupper table (format_math_tables.py), room interaction
  texts, tribute prompts; the rest as `table_<OFFSET>` labelled tables
  (not traced: 0x17F358C, 0x17D5F3A..0x17D6184, 0x17D9520, 0x17F322C,
  0x17D621C, 0x17F33C4, 0x17EDD44.., 0x17EF8DC, 0x17ED9F8, 0x17F3B08..,
  0x17EDE10).
- E: sound noise settings and channel map written out.
- Also: the deck_edit_boxes / help_texts / tutorial / npc_schedules datasets
  were missing from JSON_DATASETS (clean builds failed); bg_screens watched a
  stale folder.
- G: tmp/review/round4/index.html (built by a scratch script).

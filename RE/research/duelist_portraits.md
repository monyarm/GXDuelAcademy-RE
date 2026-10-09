# Duelist portrait art

## ROM layout (verified byte-level; bus addresses, file = bus - 0x08000000)

- `0x091F24DC` — bitmap root: 29 words, one per character id 0..28.
  Each points at a 20-byte array of 5 expression-variant pointers
  (64x64 8bpp, 4096 bytes per variant).  Arrays sit interleaved with
  the bitmap blobs; blobs are deduplicated (94 distinct of 145
  pointers; e.g. slot 0 "player" shares Jaden's array and blobs).
- `0x09250780` — palette root: 29 words -> 128-byte 64-color BGR555
  palettes (28 distinct, contiguous, region ends `0x092515F4`).
  Palettes are shared across all 5 variants of a character.
- Region: `0x091F24DC..0x092515F4`.

## Semantics

- Slots 0..21 = character id (`src/data/characters.json` array order).
  Slot 0 is the player and shares Jaden's block (entries[0]==entries[1]).
- Slots 22..28 do NOT follow character ids; they follow the CPU
  duelist/deck slot order (deck 24 is also the Shadow Duelist).
  Identified visually: 22/23 Chazz's lackeys (Entourage A/B, JP
  取り巻きA/B), 24 Titan (character id 25 "Shadow Duelist"), 25 Sheppard
  (id 31), 26 the generic Proctor (id 35), 27 Pharaoh the cat, 28 a
  blacked-out Beauregard silhouette.  Which lackey is A vs B is a guess.
- Variants are expression frames; v0 is the neutral portrait.  The
  per-variant semantics (happy/angry/...) are not yet mapped.
- Code references: bitmap root loaded at `0x08098958`/`0x080BA690`,
  palette root at `0x08098954`/`0x080BA68C` (literal pools).

## Naming

`<slug>_v<k>.png` in `src/png/duelists/`; slugs from characters.json
`en` names (unique_slugs disambiguation, e.g. `blair`/`blair_1` for
ids 19/20), `player` for id 0; slots 22-28 use the explicit
`PORTRAIT_NAMES` in `tools/gxda/characters.py`.

Extraction: `tools/export_duelists.py` (--force/--verify);
generated `duelist_art.S` by `tools/format_duelists.py` reproduces
root tables, arrays, and blobs with original addresses preserved
(padding between blobs stays as original.gba incbin slices).

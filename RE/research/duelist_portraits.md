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
  取り巻きA/B), 24 Titan (masked), 25 the "Shadow Duelist" (Titan
  unmasked; keeps its characters.json name), 26 the generic Proctor,
  27 Pharaoh the cat, 28 a blacked-out Beauregard silhouette.  Which
  lackey is A vs B is a guess.
- Slot and variant counts are derived from the ROM (gxda.duelists):
  the root is immediately followed by the first variant array, and each
  array by its first bitmap.
- Variants are expression frames; v0 is the neutral portrait.  The
  per-variant semantics (happy/angry/...) are not yet mapped.
- Code references: bitmap root loaded at `0x08098958`/`0x080BA690`,
  palette root at `0x08098954`/`0x080BA68C` (literal pools).

## Naming

One spritesheet per character, `src/png/duelists/<slug>.png`: the
distinct portraits of its variant array side by side (frame k at x =
64 k), in its one palette.  Slugs from characters.json `en` names (or the
separate `"portrait"` key for slots whose portrait is not that
character).  `characters.json` `portrait_variants` lists the frame each
of the 5 expression variants shows; it sits on the owning slot (slot 0,
the player, borrows Jaden's array).  Two bitmaps of the ROM have
identical pixels but are stored separately; they stay separate frames.

Extraction: `tools/export_duelists.py` (--force/--verify);
generated `duelist_art.S` by `tools/format_duelists.py` reproduces
root tables, arrays, and blobs with original addresses preserved
(padding between blobs stays as original.gba incbin slices).

# Card Effect System (P7) — Research Notes

Last updated: 2026-08-26
Status: preliminary. Stats table solved (see card_matching_initial.md);
effect dispatch and handler-table semantics still open.

## Master card list (verified)

- **Ordinal table** @ `0x09FA8626`: exactly **1200 u16 entries**, ascending,
  dense index -> ordinal (`0x0FA7`=4007 .. `0x1943`). Entry [0] is `0x0000`.
- Count word `1200` (u32) immediately before at `0x09FA8624`.
- **Ordinal->index converter** @ `0x080DD72C` (Thumb): binary search over the
  ordinal table; literals at `0x080DD75C` (count ptr `0x087A2086`) and
  `0x080DD760` (array base `0x087A8624`). Returns dense index 0..1199 or 0.
  - NOTE: there appear to be two ordinal tables (the one above and one near
    `0x09FA8624`); verify which is canonical.
- **139 BL call sites** reference the converter, spread over
  `0x08005000-0x08070000` (deck loaders, duel engine, AI).

## Per-card string bases (used near converter call sites)

Literal-pool constants appearing within +/-60 bytes of converter calls:

| Constant       | Meaning                                        |
|----------------|------------------------------------------------|
| `0x08F25690`   | card name strings base                         |
| `0x08F2A68C`   | name offset table - 4 (1-indexed access form)  |
| `0x08F59EBC`   | third offset table (see below)                 |
| `0x08F5B180`   | third table target (encoded text)              |
| `0x02022250`   | duel state                                     |
| `0x02xxxxxx`   | misc work RAM                                  |

## Third offset table = Japanese text pool

@ `0x08F59EBC`: 1201 u32 offsets into `0x08F5B180`.
Target text uses **custom glyph codes, not Shift-JIS**: every character
is an `F0-F2` user-range pair (178 distinct codes observed across the
pool; see `sjis_extensions.md`). Earlier claim that this pool was
"Shift-JIS plus a few custom glyphs" is wrong — card [1] contains no
standard SJIS bytes at all. Strings null-terminated by `00 00`.

Card [1] (Blue-Eyes) runs 14 characters then terminator — sentence length,
so this is the **Japanese card descriptions/effect texts** (English
equivalents live in the plain-ASCII desc strings @ `0x08F2B950`).

## Packed per-card stats table (solved)

Fully documented in `card_matching_initial.md`: `CARD_STATS` @ `0x08F243CC`
(1201 u32 words, dummy entry 0): DEF/10 bits 0-8, ATK/10 bits 9-17,
category bits 18-19, type bits 20-24, level bits 25-28, attribute bits
29-31. Spell/trap subtype expands into bit 17 (ATK always 0 there).

## Byte-array cluster (per-card property arrays)

Region roughly `0x088CB000-0x08A00000+` (file offsets `0x8CB000+`): hundreds
of KB of bytes all `<= 0x3F`, 64 distinct values, skewed toward small values.
Contains the known level table @ `0x088D0D60` (byte per card, no dummy,
Blue-Eyes = 8) plus sibling tables at `0x088CFF4D`, `0x088D03FE`,
`0x088D08AF`.

- NOT referenced by any absolute literal anywhere in ROM => accessed
  PC-relatively from nearby code, or copied at boot.
- ATK/DEF searches ruled out here: plain u16/u32 sequences, interleaved
  pairs, u8 scaled by /10 /20 /25 /50 /100 — none present.
- Hypothesis: these are small enumerated properties (attribute, type,
  spell/trap category, effect class). Exact array boundaries not yet mapped.

## Handler pointer tables (engine, `0x09FD6F98+`)

Found while probing the pre-story region:

- 7-entry fn-ptr table @ `0x09FD6F98` (handlers `0x0809BE21..0x080A2FD1`)
- **60-entry table @ `0x09FD6FB8`** (handlers `0x0809C045..0x080A3DD9`)
- 7-entry @ `0x09FEDA38`, **24-entry @ `0x09FEDA58`**
  (`0x0809E37D..0x0809FB75`), 3-entry @ `0x09FEDABC`

All point into engine code `0x0809C000-0x080A4000`. No absolute references
to the tables themselves (PC-relative or double indirection). Given size and
grouping these look like **AI action / effect-category handler dispatch
tables**. Semantics unconfirmed.

## Known effect-related consumers (from decks research)

- Contact-fusion combine families consumer @ `0x0806E240` (scans
  dragon_cannon_materials/magnet_pair group rows; checks 11-entry field-zone
  array @ `0x02022250+0x5610`; requires all flags `cmp r3,#7`).
- Special-card bank consumer @ `0x0806FD38` (scans all 12 `{card,u8,u8}`
  records; caller keys duel-state `0x02022250` stride `0x50` by
  `{7-bit id, bit7}`); 6 call sites around `0x0806FD98-0x08070212`.
- AI pair-group builder `fcn.0807a560`: switches on AI tag >> 1 (16 classes).
- Banlist dispatcher @ `0x080B9D58` (storage still unknown).

## Open questions

1. Confirm semantics of the 60/24-entry handler tables; find their dispatcher.
2. Map exact boundaries of every parallel byte array in the cluster and their
   meanings (level/attribute/type/effect-class candidates).
3. Find the actual per-card effect dispatch (by effect id field?) used during
   duels.

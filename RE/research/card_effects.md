# Card Effect System (P7) — Research Notes

Last updated: 2026-08-26
Status: preliminary. Core data flow mapped; stats location and effect
dispatch still open.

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
Format of target text: **2 bytes per character**, first byte `0xF0-0xF2`,
second byte `0x80-0xA1+`. Interpreted as value `(hi & 0x03) << 8 | lo`
gives a ~10-bit symbol space (~640 distinct symbols) — consistent with a
kana+kanji subset. Strings null-terminated by `00 00`.

Card [1] (Blue-Eyes) decodes to 14 symbols then terminator — sentence length,
so this is most likely the **Japanese card descriptions/effect texts**
(English equivalents live in the plain-ASCII desc strings @ `0x08F2B950`).
Charset mapping to Shift-JIS/font indices not yet decoded.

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

1. Where are ATK/DEF stored? Not as plain/scaled integers adjacent anywhere
   obvious. Possibly inside the <=0x3F cluster in a packed form, or derived.
2. Decode the 10-bit JP text charset (build mapping via font glyph table).
3. Confirm semantics of the 60/24-entry handler tables; find their dispatcher.
4. Map exact boundaries of every parallel byte array in the cluster and their
   meanings (level/attribute/type/effect-class candidates).
5. Find the actual per-card effect dispatch (by effect id field?) used during
   duels.

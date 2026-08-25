# Forbidden/Limited Lists

Status: **ROM storage not yet located.** The game demonstrably has three
changing in-game eras (First/Second/Third Year) with Forbidden, Limited and
Semi-Limited categories, but the list data itself has resisted every
content scan attempted so far. This note records what IS known about the
surrounding systems and every encoding that has been definitively ruled
out, so future work does not repeat it.

## UI surface (located)

- Deck-construction warning strings are UI string indices 4/5/6 via the
  accessor `get_ui_string` @`0x080BB628` (offset table `0x094280B0`,
  4521 entries, string base `0x093F6DF0`):
  - idx 4: "There's a Forbidden Card in your Deck. Will you reconstruct your Deck?"
  - idx 5: "You have at least 2 copies of the same Limited Card …"
  - idx 6: "You have 3 copies of the same Semi-Limited Card …"
- Other F/L strings are referenced by direct literal pool:
  - "Current Forbidden/Limited Card List" → pool @file `0xC15A4`
  - tab labels "Forbidden Cards"/"Limited Cards"/"Semi-Limited Cards" →
    pools @`0xC15C0`/`0xC15C8`/`0xC163C` (switch at `0x080C157C..0x080C1636`
    renders the label per tab index 0/1/2)
  - "You have too many Forbidden/Limited Cards…" → pools @`0xB9DC0`,
    `0xC62C0`; shown as **error case 6** of the deck-editor message
    dispatcher at `0x080B9D58` (8-case jump table @`0x080B9D74`). No
    direct BL callers of `0x080B9D58` exist — reached indirectly.
- Era counter: save RAM halfword at `IWRAM 0x03000040+0x1F2`/`+0x1F4`,
  bits 6..13, indexes school-week/event progression (handlers around
  `0x080B0864+`, `0x080BB5C8`, config pointer table `0x097F0BB4`).
  Almost certainly selects the active banlist era; no list access traced.

## Encodings definitively ruled out

Scanned against exact expected contents (the lists' card sets are known
externally, giving precise anchor sets — Raigeki/Dark Hole/Monster Reborn/
Change of Heart/Yata-Garasu/CED/BLS-EotB etc.):

1. **u16 arrays**, any order, contiguous within ±120 entries: zero hits for
   number-space AND ordinal-space AND big-endian u16 AND u32 LE AND 0-based
   / ordinal-minus-base encodings. Interleaved-era strides also checked.
2. **Bitmaps**, 1 bit/card: number-space (150 B) and ordinal-space (308 B),
   LSB- and MSB-first, normal + inverted polarity — full-Hamming scans over
   all plausible ranges; best distance ≈12 bits out of 14 anchors = noise.
3. **Per-card counts**: byte-per-card (1200 B) and packed 2bpp, values
   {forbidden=0, limited=1, semi=2, unlimited=3}: best windows ~20/59
   mismatches = random.
4. **BIOS LZ77**: all valid blocks (34 with size 50–4000) decompressed;
   neither raw u16 lists nor bitmap interpretations match.

## Remaining approaches

- Decode BIOS Huffman blocks (`0x20`/`0x24` headers; ~1390 candidates).
- Resolve indirect callers producing error code 6 into dispatcher
  `0x080B9D58`, then trace backwards to the comparison loop.
- Dynamic analysis: run in mGBA, open the F/L screen or trigger a deck
  check, diff IWRAM/EWRAM snapshots to catch where lists materialize.
- Consider a third ID space: status may be keyed on a duel-engine internal
  index rather than card number/ordinal (would defeat all content scans
  until the mapping table is found).

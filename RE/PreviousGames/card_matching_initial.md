# Initial Card Data Matching

Date: 2026-08-24

## GX card list and stats

`src/data/card.json` supplies all 1200 card names, passcodes, and ordering. It
is not replaced by WCT06's card list. Statistics are looked up independently
from the YGOPRODeck database by GX passcode; 760 records currently resolve.

## GX packed table

The independent `yugiohgx-da` notes identify `CARD_STATS` at bus address
`0x08F243CC`, immediately before GX card names. Direct ROM inspection confirms
1201 little-endian 32-bit entries, including a dummy entry at index 0.

Decoded layout:

- bits 0..8: DEF / 10
- bits 9..17: ATK / 10
- bits 18..19: category
- bits 20..24: monster type, or 21/22 for Trap/Spell
- bits 25..28: level
- bits 29..31: attribute

First records decode correctly from GX data: Blue-Eyes `3000/2500/L8`,
Mystical Elf `800/2000/L4`, Baby Dragon `1200/700/L3`, and Ryu-Kishin
`1000/500/L3`.

This is the same bit-field family documented by Data Crystal for Worldwide
Edition, but GX uses 9-bit ATK/DEF fields and a 4-bit level field. Earlier probe
used incorrect widths and an incorrect GX-order external list; superseded.

## Chunk and variation tests

`tools/card_blob_match.py` now tests GX-owned data, not WCT06 ordering:

- packed words, chunks of 1/2/4/8/16/32/64/128 entries
- masked chunks for DEF, ATK, level, type, metadata, ATK+DEF, and all fields
- separate Reshef-style ATK/DEF `u16` arrays
- separate level, attribute, type, and category `u8` arrays
- byte-swapped words, halfword-swapped words, high halves, and low halves
- full-ROM searches, not only expected table starts

Results:

- Full packed table and every packed chunk of 2 through 128 entries match at
  file offset `0xF243CC` (bus `0x08F243CC`).
- Every masked first-32 test also matches there. This proves the GX table and
  provides a controlled baseline for searching transformed/partial layouts.
- No full separate ATK/DEF arrays or long separate metadata runs matched.
- Four-entry partial runs produced scattered false positives only; no long
  independent array match.
- Byte/halfword transformed 16-entry chunks did not match.

## Cross-game comparison

The Worldwide Edition reference stats array at file offset `0x832B84` shares
827 individual 32-bit words with GX, but no exact cross-ROM chunk longer than
four words. This supports shared encoding and differing card order/content,
not direct table reuse. Next step: align shared packed words by decoded fields,
then test Reshef's documented separate arrays and WCT06's documented `0xE`
record as partial-field candidates.

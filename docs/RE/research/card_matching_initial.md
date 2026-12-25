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

## GX stat word, in Data Crystal ROM-map style

Table: `0x08F243CC`–`0x08F2568F`, one 32-bit word per card, 1201 entries.
Entry 0 is a zero dummy entry (no card); cards are indexed from 1.

```
bitmap:
AAA BBBB CCCCC DD(D|E)E EEEEEEEE FFFFFFFFF
A - Attribute
    If card_type ≤ 0x14
     0 - No Attribute (unused by real cards)
     1 - LIGHT
     2 - DARK
     3 - WATER
     4 - FIRE
     5 - EARTH
     6 - WIND
     7 - ---
    If card_type ≥ 0x15
     0 - MAGIC
     1 - TRAP
B - Level (raw value; Blue-Eyes White Dragon = 8)
C - Card Type
    0 - [] (dummy/empty)
    1 - Dragon
    2 - Zombie
    3 - Fiend
    4 - Pyro
    5 - Sea Serpent
    6 - Rock
    7 - Machine
    8 - Fish
    9 - Dinosaur
    A - Insect
    B - Beast
    C - Beast-Warrior
    D - Plant
    E - Aqua
    F - Warrior
   10 - Winged Beast
   11 - Fairy
   12 - Spellcaster
   13 - Thunder
   14 - Reptile
   15 - Trap
   16 - Magic
   17+ - not present in the stat table (no Ticket or Divine-Beast entries
         observed; whether the engine still supports them is unverified)
D - Card category
    For card_type ≤ 0x14
     0 - Normal Monster
     1 - Effect Monster
     2 - Fusion Monster
     3 - Ritual Monster
    For card_type 0x15 and 0x16, a 3rd bit is used
     0 - Normal
     1 - Counter
     2 - Field
     3 - Equip
     4 - Continuous
     5 - Quick-Play
     6 - Ritual
     7 - [not observed]
E - ATK ÷ 10 (9 bits, max 5110)
F - DEF ÷ 10 (9 bits, max 5110)
```

### Changes vs the Worldwide Edition layout

Same encoding family and value assignments, four structural differences:

1. **ATK/DEF widened from 8 to 9 bits each.** WE packs ATK÷10 into bits 15–8
   and DEF÷10 into bits 7–0 (max 2550 each); GX gives both fields 9 bits
   (DEF 0–8, ATK 9–17). Required because GX includes monsters above 2550 ATK
   (Blue-Eyes 3000 cannot fit WE's field).
2. **Level widened from 3 to 4 bits and stored raw.** WE stores level−1 in
   3 bits at bits 28–26 (caps at 8 stars); GX stores the raw level in 4 bits
   at bits 28–25.
3. **Type field narrowed from 7 to 5 bits with a separate category field.**
   WE uses a single 7-bit type nibble region (bits 25–19) holding race plus
   Trap/Magic/Ticket/Divine codes; GX splits that into a 5-bit type field
   (bits 24–20, values 0x00–0x16) and a 2-bit monster category field
   (bits 19–18), which WE does not store per-card at all. Spell/trap subtype
   still expands into a third bit exactly like WE, overlapping bit 17 —
   safe because spells/traps always have ATK = 0.
4. **Attribute block shifted to the top three bits (31–29) unchanged in
   meaning**, including MAGIC=0/TRAP=1 for non-monsters.

Empirical cross-check: GX shares 827 individual words with WE's array but no
aligned run longer than 4 words, consistent with re-packed data rather than a
copied table.

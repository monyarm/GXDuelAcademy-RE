# Fusion Recipe Table

Status: decoded structure; extraction/generation deferred.

## Location

File offset `0x17DFE78` (immediately after CARD_SPECIFIC_EFFECTS, which ends
at `0x17DFE78`); 12 records × 8 bytes; ends `0x17DFED8`. Referenced from code
via literal pools pointing at the table start (same pool sites that reference
the effects table base).

## Format

    struct fusion_recipe {
        u16 result_ordinal;   // ordinal of the fused monster
        u16 material1;        // ordinal of first material
        u16 material2;        // ordinal of second material
        u16 zero;
    }

All ordinals in the same space as CARD_NUMBER_TO_ID / pack data.

## Contents (12 "special" self-fusions)

| Result | Material A | Material B |
|---|---|---|
| Y-Dragon Head | X-Head Cannon | X-Head Cannon |
| Z-Metal Tank | X-Head Cannon | Y-Dragon Head |
| Pitch-Dark Dragon | Dark Blade | Dark Blade |
| ordinal 5583 (not shipped) | Dark Blade | Dark Blade |
| Zombie Tiger | Decayed Commander | Decayed Commander |
| ordinal 5587 (not shipped) | Giant Orc | Giant Orc |
| Des Dendle | Vampire Orchis | Vampire Orchis |
| ordinal 5590 | ordinal 5591 | ordinal 5591 |
| ordinal 5591 | ordinal 5590 | ordinal 5590 |
| Koitsu | Aitsu | Aitsu |
| Protective Soul Ailin | Indomitable Fighter Lei Lei | Indomitable Fighter Lei Lei |
| Doitsu | Soitsu | Soitsu |

Notes:
- Two entries reference ordinals absent from card.json (master-DB leftovers,
  same phenomenon as the effects table).
- 5590/5591 form a mutual pair.
- This covers only the *specific* two-material fusions. The generic fusion
  results (Flame Swordsman, B. Skull Dragon, …) must be resolved elsewhere —
  either a larger table or computed from card data. Not yet located.

## What follows

`0x17DFED8`: array of Thumb pointers (`0x08061F15`, `0x08206203D`, …) —
next unknown table; not yet analyzed.

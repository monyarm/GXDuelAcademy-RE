# Fusion Recipe Tables

Status: structures decoded; extraction/generation deferred.

GX Duel Academy does **not** use type-based fusion (that was the early DM
games) — all specific material-pair → product mappings live in explicit
tables.

## 1. Main pair→products table

- File range: `0x1433CC2` .. ~`0x14343D2` (64 groups; last `0x1231` tag at
  `0x14343A6`). Referenced from code via literal pools pointing at group
  starts / interior entries (`0x1433CC2`, `0x143411C`, …).
- Each group:

      u16 marker;        // always 0x1231 (4657)
      u16 mat1_ordinal;
      u16 mat2_ordinal;
      u16 0;
      u16 0;
      u16 result1;       // exactly THREE product ordinals follow
      u16 result2;
      u16 result3;
      u16 pad0s;         // zero padding up to the next marker

- Every one of the 64 groups carries exactly **three** products. Example:
  `Gaia The Fierce Knight + Curse of Dragon → Gaia the Dragon Champion,
  Swift Gaia the Fierce Knight, Master of Dragon Soldier`.
- Products are not always "real" TCG fusions of the pair (M-Warrior #1 +
  #2 offers Karbonala Warrior / Kamionwizard / Armaill); the game presents
  or selects among the three candidates.
- All 64 groups' ordinals are valid shipped-card ordinals.

## 2. Special self-fusion table

- File offset `0x17DFE78` (immediately after CARD_SPECIFIC_EFFECTS);
  12 records × 8 bytes, ends `0x17DFED8`.

      struct fusion_self {
          u16 result_ordinal;
          u16 material1;
          u16 material2;    // usually == material1
          u16 zero;
      }

- Contents: Y-Dragon Head, Z-Metal Tank, Pitch-Dark Dragon, Zombie Tiger,
  Des Dendle, Koitsu, Protective Soul Ailin, Doitsu (+ two mutual entries
  5590/5591 and two master-DB leftovers 5583/5587 not shipped in card.json).
- Followed at `0x17DFED8` by an array of Thumb pointers (next unknown table).

## Open questions

- How the engine picks among a group's three products (menu choice vs
  automatic) — needs the duel-side consumer traced.
- Whether any additional pair tables exist for the remaining classic
  fusions not covered by the 64 groups (the pool refs at `0x14345A4`,
  `0x1434900` point at ascending-u16 lookup tables of unknown purpose;
  `0x1433078` is text data).

# Fusion Pair Table & Union Partner Table

Status: **byte layout decoded; slot semantics not fully understood — no
export/generation yet** (deliberately, see §3).

## 1. Main pair table

- File range: `0x1433CC2` .. `0x14343C2`, 64 groups on a fixed 28-byte
  stride. Referenced via literal pools (e.g. pointers to `0x143411C`,
  `0x14345A4` nearby).

      struct group {
          u16 tag;        // always 0x1231 (4657)
          u16 card_a;
          u16 card_b;
          u16 0;
          u16 0;
          u16 slot1;
          u16 slot2;
          u16 slot3;
          u16 0; u16 0; u16 0; u16 0; u16 0; u16 0;   // zero padding
      }

- `card_a`/`card_b` are always a sensible material pair.
- **slot1 is always the real TCG-correct fusion product of the pair**
  (Sangan+Witch→Sanwitch; Dark Blade+Pitch-Dark Dragon→Dark Blade the
  Dragon Knight; Barrel Dragon+Blowback Dragon→Gatling Dragon; Elemental
  Hero Avian+Burstinatrix→Flame Wingman; Cyber Dragon×2→Cyber Twin
  Dragon).
- **slot2/slot3 semantics UNKNOWN.** They are never duplicates of slot1,
  are sometimes other real fusions sharing a material (Charubin /
  Darkfire Soldier #1 next to Flame Swordsman), but often completely
  unrelated cards (`Sangan + Witch → [Sanwitch] Master of Oz, Winged
  Kuriboh`; `Barrel+Blowback → [Gatling] XYZ-Dragon Cannon, Ancient Gear
  Golem`).

### Leading hypothesis: exam question data

The Practical Exam includes a "Fusions" quiz where the player must name
the correct fusion result. The three slots look exactly like a multiple-
choice question bank: slot1 = correct answer, slot2/slot3 = decoys
(29 of 64 slot2 values and 19 of 64 slot3 values are themselves slot1
answers of *other* groups, i.e. plausible-looking wrong options). The
duel-time fusion resolution table has NOT been found yet.

## 2. Union equip-partner table

- File offset `0x17DFE78` (immediately after CARD_SPECIFIC_EFFECTS);
  12 records × 8 bytes, ends `0x17DFED8`.

      struct union_partner {
          u16 union_monster;
          u16 equip_target1;
          u16 equip_target2;   // == target1 when only one legal target
          u16 zero;
      }

- These are the Union monsters and their legal equip targets (matches all
  printed effects): Y-Dragon Head→X-Head Cannon; Z-Metal Tank→X-Head
  Cannon or Y-Dragon Head (only two-target record); Pitch-Dark Dragon→
  Dark Blade; Zombie Tiger→Decayed Commander; Des Dendle→Vampire Orchis;
  Koitsu→Aitsu; Doitsu→Soitsu; Protective Soul Ailin→Indomitable Fighter
  Lei Lei. Four records reference unshipped master-DB ordinals (5583,
  5587, mutual pair 5590↔5591).
- Followed at `0x17DFED8` by an array of Thumb pointers (unknown).

## 3. Why there is no export

The pair table's meaning beyond slot1 is unresolved (exam data vs fusion
options vs something else), so exporting it as "fusion recipes" would
encode wrong semantics. When the exam-question hypothesis is confirmed
(or refuted) — e.g. by tracing the practical-exam code or finding the
actual duel-time fusion lookup — this note should be extended and an
export added with correct field names.

Contact fusions (XYZ-Dragon Cannon family) are separate mechanics; their
data, if any, has not been located either.

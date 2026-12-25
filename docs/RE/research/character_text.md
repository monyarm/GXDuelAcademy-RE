# Character-bound text inventory

Status: surveyed 2026-08-26. What is character-owned, where it lives,
and the proposed migration.

## 1. Character bios (EN) — migrate

- Location: 7 hand-written strings inside `system_string.S`
  ("The ace of Slifer Red…", …), consumed via a **7-entry pointer
  table at file offset `0x17F3360`** (bus `0x097F3360`) sitting in the
  final ROM region after the pack blob (`0x17F2B44..EOF`). Verified by
  scanning the ROM for pointers at each string's address; the table is
  exactly 7 words followed by unrelated UI strings (AM/PM/Night).
- Table order: Jaden, Syrus, Chumley, Bastion, Alexis, **Zane, Chazz**
  (last two swapped relative to characters.json array order).
- Plan: `characters.json` gains `"bio"` on those seven entries;
  `format_characters.py` emits `roster_en_bios.S` (labeled strings,
  included by `system_string.S` at the original position) and
  `roster_en_bio_ptrs.S` (the 7-word table, included by `main.S`
  between two incbin slices). Emit order fixed by an explicit list
  mirroring the ROM.

## 2. JP duelist names — partial duplicates, keep hand-written

- `src/asm/data/text/duelist_names.S`: 45 `.sjis` strings; 25 match
  `characters.json` `jp` modulo fullwidth-space differences
  (json `遊城十代` vs rom `遊城　十代`). The remaining 20 are non-roster
  (examiners, Pharaoh, NPCs, menu terms).
- Generating only the matching subset would interleave generated and
  hand-written strings in one blob with alignment-sensitive gaps
  (`.space 2`, `.balign 4`). Not worth the churn now; revisit if/when
  JP text becomes an edit surface.

## 3. Not character-bound (checked, excluded)

- Fusion recipe display strings before the bios (`%c4426＋…`) — recipe data.
- Deck descriptor rows / story decks — already keyed off roster slugs by
  filename convention (`format_decks.py`), no duplicated strings.
- Attribute/type strings near the bios — covered by the extracted type-CSV registries.

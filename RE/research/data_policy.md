# Data Classification Policy: curated vs extracted

Every build input in this repo is either **curated** (hand-maintained,
committed to git) or **extracted** (byte-derivable from `original.gba`,
generated at build time into ignored paths and never committed). The rule:

> If the bytes can be reproduced from `original.gba` alone, they are never
> committed. A fresh clone plus `original.gba` must always build.

Rationale:

- Committed derivatives drift silently from the ROM; extraction makes
  drift impossible (`make verify` fails loudly instead).
- Contributors only curate what is genuinely semantic (names, text, deck
  lists, type metadata), never raw bytes.
- The project goal stays a byte-identical rebuild; extracted data is
  trivially identical by construction.

## Inventory

| Artifact | Class | Committed form | Build-time source |
|---|---|---|---|
| Card EN names/descriptions, passcodes | curated | `src/data/card.json` | — |
| Card stat words (packed u32 table) | extracted | *(nothing)* | `extract/card_tables.json` ← ROM `0x7AA24C` |
| Card ordinals (u16 table) | extracted | *(nothing)* | `extract/card_tables.json` ← ROM `0x7A8624` |
| Card password keys (hashed u32 table) | extracted | *(nothing)* | `extract/card_tables.json` ← ROM `0x7A8F88` |
| Monster-type icons (tiles/palettes/PNG/bitcorr) | extracted | *(nothing)* | `extract/icons/` ← ROM slices + bintopng |
| Type/attribute/category code registry | curated | `src/data/types.json` | — |
| SJIS user-glyph table | curated | `src/data/sjis_ext.json` | — |
| Booster-pack card-list blob | extracted | *(nothing)* | `extract/pack_lists.bin` ← ROM (curated strings/metadata stay in `shop.json`) |
| Shop pack names/descriptions/metadata | curated | `src/data/shop.json` | — |
| Roster names/bios | curated | `src/data/characters.json` | — |
| CPU decks / pools / story decks | curated | `src/data/decks/*.ydk` | — |
| Union partners, AI groups | curated | `unions.json`, `ai_groups/*.jsonc` | — |
| JP card name/desc pools | extracted (for now) | *(nothing)* | exporter dumps (optional future task) |

## Cross-checks

Curated files may *overlap* extracted data only when a generator asserts
agreement on every build:

- `format_cards.py` asserts `pack_card_stats(card.stats)` equals the
  extracted stat word per card (semantic JSON ↔ ROM bytes).
- `format_shop.py` asserts its emitted pack blob equals the extracted
  blob (curated card lists ↔ ROM bytes).

A mismatch is a build error listing the offending entries — edits to
curated data that would break identity cannot land silently.

## Layout

- `extract/` (git-ignored): build-time extraction output. Safe to delete;
  regenerated from `original.gba` as needed.
- `.baseline/` (git-ignored): frozen snapshots used by `make diff-generated`
  to prove tooling refactors regenerate identical content.

## Adding new data

When a region of the ROM becomes understood:

1. Decide which parts are semantic (curate into `src/data/...`) and which
   are verbatim (extract).
2. Write an `export_*.py` using `gxda.rom` for anything verbatim; wire it
   behind a stamp rule like the other generators.
3. Add a cross-check if a curated file mirrors extracted data.
4. Record offsets/evidence in an `RE/research/*.md` note.

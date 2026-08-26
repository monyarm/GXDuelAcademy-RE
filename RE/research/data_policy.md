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
| Card EN names/descriptions/passcodes/ordinals/stats | extracted | *(nothing)* | `extract/card_tables.json` + `extract/cards.json` ← ROM |
| Booster-pack blob incl. pack names/descriptions | extracted | *(nothing)* | `extract/pack_lists.bin` + `extract/shop.json` ← ROM |
| Monster-type icons (tiles/palettes/PNG/bitcorr) | extracted | *(nothing)* | `extract/icons/` ← ROM slices + bintopng |
| Type/attribute/category code registry | curated | `src/data/types.json` | — |
| SJIS user-glyph table | curated | `src/data/sjis_ext.json` | — |
| Roster names/bios | curated | `src/data/characters.json` | — |
| CPU decks / pools / story decks | curated | `src/data/decks/*.ydk` | — |
| Union partners, AI groups | curated | `unions.json`, `ai_groups/*.jsonc` | — |
| JP card name/desc pools | extracted (for now) | *(nothing)* | exporter dumps (optional future task) |

Note: `characters.json`, decks, unions and AI groups are *also* ROM-derivable
(the original `export_*.py` scripts prove it); they stay committed for now
because they double as hand-edit surfaces. Applying full extraction to them
is a deliberate follow-up decision, not an accident of drift.

## Cross-checks

Because the committed tree carries no card/shop game data, generators
self-check every build:

- `export_cards.py` derives semantic stats from ROM words and re-packs
  them; any field that does not round-trip is a build error.
- `format_shop.py` asserts its emitted pack blob equals the extracted
  blob byte-for-byte.

A mismatch means the extraction model (offsets, codecs, code tables) no
longer explains the ROM — fix the model, never paper over it.

## Editing extracted data

Extracted files are regenerated, so they are not an edit surface. Until
the ~99%-disasm milestone flips generators back to semantic sources,
text/stat changes are made by updating the exporter's model or applied
as post-extract patches in the generator — with `make verify` as the
arbiter.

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

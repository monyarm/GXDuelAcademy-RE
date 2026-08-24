# Plan: Match Reused Yu-Gi-Oh! GBA Duel Code

## Goal

Use documented disassemblies of related Konami Yu-Gi-Oh! GBA games to identify
the shared duel-engine data structures and routines in GX Duel Academy. The
immediate goal is reliable symbol/table matches, not yet replacing code. Every
match must be checked against `original.gba` and expressed using GBA bus
addresses (`0x08000000 + ROM file offset`).

The target is a 32 MiB ROM. The comparison games are mostly older 16 MiB
releases, while Ultimate Masters is 32 MiB. Addresses must therefore be treated
as per-ROM locations, never copied directly.

## Corpus Collected Before Matching

All comparison material is saved under `RE/PreviousGames/`. Matching work is
deliberately deferred until this corpus is available.

### Data Crystal

Saved HTML pages and source URLs are in `RE/PreviousGames/datacrystal/` and
`RE/PreviousGames/datacrystal/SOURCES.md`. HTML was saved because Data Crystal
returned HTTP 403 for `action=raw` requests.

- The Sacred Cards: main page, ROM map, RAM map, Notes
- Reshef of Destruction: main page, ROM map, RAM map, Notes, CPU data, CPU decks, CPU drops
- Worldwide Edition: Stairway to the Destined Duel: main page, ROM map, RAM map, Notes
- Ultimate Masters: World Championship Tournament 2006: main page, ROM map, RAM map, Notes, TBL
- Duel Monsters 6: Expert 2: main page, ROM map, RAM map
- The Eternal Duelist Soul: main page, ROM map, RAM map, Notes

No Data Crystal pages were found for World Championship Tournament 2004, 7
Trials to Glory, Day of the Duelist, Duel Monsters GX, or GX Duel Academy.

### Forum

The PokéCommunity thread [Yu-Gi-Oh! Game Boy ROM Hacking](https://www.pokecommunity.com/threads/yu-gi-oh-game-boy-rom-hacking.527990/)
is saved at `RE/PreviousGames/forums/pokecommunity-yu-gi-oh-game-boy-rom-hacking.html`.
Its claims about Reshef, Ultimate Masters, HMA TOMLs, and Eternal Duelist Soul
work are leads only and require ROM verification.

### Research repositories

Repositories are cloned under `RE/PreviousGames/repos/`; URLs and pinned commits
are recorded in `RE/PreviousGames/repos/SOURCES.md`.

- [testyourmine/ygowct06](https://github.com/testyourmine/ygowct06) at `5d6ef0c60639fc20cdbb158c3db6da5b2364b42f`: Ultimate Masters disassembly, card data, constants
- [papielguapo/ygodm8](https://github.com/papielguapo/ygodm8) at `62b6d706ea04e225e308fc098be78269633249a0`: Reshef decompilation and `CardInfo` definitions
- [coolstuffinc/yugiohgx-da](https://github.com/coolstuffinc/yugiohgx-da) at `4c594e5361d719b098fa842496aa2d0cfa66c23f`: independent RE of this exact GX USA ROM
- [ryosbsk/yugioh-card-search](https://github.com/ryosbsk/yugioh-card-search) at `b123ab42def46b723052966ea5d3dfaa53e16e29`: Expert 2006 card data

`yugiohgx-da` is a reference, not a source to copy into this repository. Use
its findings later, credit them in `README.md`, and keep the commit pinned so
future upstream discoveries are visible as diffs. Do not duplicate research
already completed there.

### Reference ROMs

Reference ROMs are saved under ignored directory `RE/PreviousGames/ref_roms/`;
their source is not linked or redistributed here (obtain and verify them
independently). SHA-1 values:

- Sacred Cards USA: `a06735f9c3d10be9339657026981aef77af34b27`
- Reshef English: `dad3aa7dd470c9b475236fed2ea867b04ab1b089`
- Worldwide Edition USA: `53d4ae06d1b605f8925c53d6c585478d73ff55c0`
- Ultimate Masters multilingual: `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`
- Duel Monsters 6 Expert 2 Japanese: `e5ee6fb7a6a4eb0e33197549fd30f8fe402b595f`
- Eternal Duelist Soul English: `e092d4d30f79c9f458790af9942cfd796716cfcd`
- GX Mezase Duel King Japanese: `ed6d8a33599ef5bfc27b54830116316acc811018`

The GX USA dump used for comparison matches project `original.gba` by md5
`f62c47cbe08e1e3bcfcf9f1b84841a76`; it is not duplicated in `ref_roms/`.

### Source credit rule

Every external source actually used in analysis must be added to the Sources
section of the root `README.md`, with URL and repository commit or page
revision where applicable. Corpus provenance manifests remain under
`RE/PreviousGames/`.

## Evidence Collected

Related pages reviewed:

- [The Sacred Cards ROM map](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_The_Sacred_Cards/ROM_map)
- [The Sacred Cards Notes](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_The_Sacred_Cards/Notes)
- [Ultimate Masters ROM map](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_Ultimate_Masters:_World_Championship_Tournament_2006/ROM_map)
- [Ultimate Masters Notes](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_Ultimate_Masters:_World_Championship_Tournament_2006/Notes)
- [Reshef ROM map](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_Reshef_of_Destruction/ROM_map)
- [Reshef Notes](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_Reshef_of_Destruction/Notes)
- [Worldwide Edition ROM map](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_Worldwide_Edition:_Stairway_to_the_Destined_Duel/ROM_map)
- [Duel Monsters 6 ROM map](https://datacrystal.tcrf.net/wiki/Yu-Gi-Oh!_Duel_Monsters_6:_Expert_2/ROM_map)

Most useful transferable observations:

- Reshef loads one card by indexing separate ATK, DEF, cost, attribute, level,
  type, color, effect, and description arrays through a pointer table.
- Worldwide Edition uses a compressed per-card word. Its routines mask card
  type and level fields, then use the card ID to index the stats array.
- Ultimate Masters converts internal card IDs to card IDs, then uses card-ID
  indexed name-pointer tables. This is a useful model for distinguishing
  gameplay IDs from display IDs.
- Sacred Cards documents duel routines for life-point damage, field handling,
  card effects, deck restrictions, and card-ID tests. These are better targets
  for code matching than its RAM addresses.
- Notes pages provide useful enumerations, especially card type, attribute,
  color, field, and language IDs. They do not prove that GX uses identical
  numeric values.

GX-specific evidence already present in `RE/`:

- Card names and descriptions have known bases and offset tables around
  `0x08F25690` through `0x08F59558`.
- A byte-per-card level table begins at `0x088D0D60`; known cards verify its
  interpretation.
- Other byte-per-card tables occur immediately before the level table, but
  their meanings are unresolved.
- `0x08096F04` is an existing code/base-pointer investigation point.
- ATK/DEF searches have produced many false positives but no confirmed flat
  contiguous arrays.
- GX card ordering differs from at least Reshef's documented ordering. Never
  map card indexes by name position without an explicit card-ID crosswalk.

Initial byte probes against GX found no exact occurrences of representative
documented function prefixes or complete short signatures. This is expected:
the games use different revisions, inserted features, language data, and
relocated literals. Matching must use normalized instruction structure and
data relationships, not exact addresses or short prologues alone.

## Matching Workflow

### 1. Establish ROM and address tooling

- Confirm ROM header, size, code/data boundaries, and file-offset to bus-address
  conversion.
- Run `make disassemble` when the shell toolchain is available. The generated
  `tmp/rom.s` is a byte baseline, not a semantic disassembly.
- Use Ghidra's checked-in project for Thumb function boundaries and cross-
  references. Keep raw byte offsets separate from bus addresses.
- Add a small local analysis script only if repeated searches justify it; keep
  generated reports under `tmp/`.

### 2. Build a cross-game signature catalogue

Extract from each ROM map:

- Function entry bytes, normalized to Thumb halfwords.
- Instruction-shape patterns: prologue, register movement, shifts, indexed
  loads, masks, loops, calls, and return sequence.
- Literal constants and table roles, marked as relocatable.
- Known input/output semantics and card-ID assumptions.

Prioritize routines with strong structural fingerprints:

- Card-load routine.
- Card-ID validity/conversion routine.
- ATK/DEF/level/type/attribute accessors.
- Card name/effect text pointer lookup.
- Deck count, restricted-card, and field-effect checks.
- Life-point damage and win-condition routines.

Do not use two-byte prologues as signatures. Require a longer normalized block,
multiple literal/table references, or a matching caller/callee relationship.

### 3. Locate GX card tables from known anchors

- Treat `src/data/card.json` as the authoritative GX card list and ordering.
  Other games' card lists may provide statistics or a name/passcode crosswalk,
  but must never supply GX indexes.
- Test documented layouts separately: Worldwide Edition's packed word, Reshef's
  separate arrays and RAM card format, Sacred Cards' documented card arrays,
  Ultimate Masters/DM6 ID conversion tables, and WCT06's fixed card record.
- Test complete chunks, partial field chunks, masked packed words, endian/stride
  variations, and single-card candidates. A failed full-blob search is not a
  failed format match.

- Verify all existing name/description bases and offset-table lengths against
  the ROM bytes.
- Trace code references to the level table at `0x088D0D60`.
- Inspect the three preceding byte tables for values against the Reshef/Notes
  enumerations: type, attribute, color, and category.
- Test candidate strides of 1, 2, 4, and packed words across the same card
  ordering. Validate each candidate with at least 20 known cards, including
  monsters, spells, traps, and GX-era cards.
- Search for pointers to candidate tables, not only raw stat-value sequences.
  A code instruction loading a table base is stronger evidence than repeated
  values.
- Determine whether GX has a packed card word like Worldwide Edition. If so,
  identify masks by comparing known card type and level values, then locate
  ATK/DEF bit fields through the card display and duel routines.

### 4. Match code by normalized structure

Function matching starts only after importing function names and analysis
metadata from the pinned `yugiohgx-da` repository. That repository is an
independent analysis of the same ROM; use its names and findings as references,
credit it, and compare future pinned-commit diffs instead of duplicating its
research.

For every candidate GX function:

- Disassemble in Thumb mode and mark literal pools separately from code.
- Replace absolute addresses and branch displacements with wildcards or
  symbolic references.
- Compare instruction sequences to the catalogue using opcode classes and
  operand roles: `ldrb/ldrh/ldr`, shifts, masks, indexed adds, loops, and calls.
- Score a candidate only when it also references a GX table or RAM object with
  the expected role.
- Record function start, end, evidence, confidence, and unresolved assumptions
  in a dedicated RE note before editing assembly.

The best first target is the card-load routine. Reshef's separate-array loader
and Worldwide's packed-stat accessor give two hypotheses. Once one is found,
its callers should reveal the duel card structure and make ATK/DEF searches
tractable.

### 5. Use cross-game data as validation, not replacement

- Convert documented card IDs to GX IDs by matching card names already present
  in `src/data/card.json`.
- Compare shared cards such as Blue-Eyes White Dragon, Mystical Elf, and common
  GX monsters. Track missing, renamed, alternate-art, and token entries.
- Use type/attribute/color values as hypotheses and test them against code
  branches and known UI behavior.
- Use documented deck, banlist, field, and life-point routines after card data
  matching, since their control flow is more likely to survive reuse than their
  absolute locations.

### 6. Prove matches in Ghidra and the rebuild

- Confirm each candidate with incoming and outgoing references, literal-pool
  ownership, and at least one semantic data check.
- Rename only proven functions/tables in the Ghidra project and corresponding
  source notes.
- When reconstructing a range, preserve `.incbin` boundaries, alignment, and
  exact size in `src/asm/main.S`.
- Run `make verify`; binary identity remains the acceptance test. A semantic
  match that changes bytes without a controlled source replacement is not a
  successful decompilation result.

## Suggested First Investigation

1. Trace reads around the existing level table and the code near
   `0x08096F04`.
2. Identify whether the adjacent byte tables are type, attribute, color, or
   another card field using 20-card cross-checks.
3. Find the routine that receives a card ID and reads level plus at least one
   neighboring field.
4. Follow that routine's other table references to locate ATK/DEF or a packed
   stats word.
5. Compare its normalized Thumb flow against Reshef's card loader and
   Worldwide's compressed-stat accessors.
6. Only then search for effect, deck, life-point, and card-restriction routines.

## Deliverables Per Match

Each confirmed match should add:

- GX bus address and file offset.
- Function/table name and confidence level.
- Evidence bytes or normalized instruction pattern.
- Referenced table bases and inferred entry size/field offsets.
- Cross-game source URL and original documented address.
- Known-card validation results.
- Any required `src/asm` or `RE/` change, followed by `make verify` output.

## Risks

- Shared engine does not imply identical card IDs, field IDs, packed layouts, or
  language behavior.
- Literal pools can make unrelated functions look similar.
- Data Crystal annotations are community analysis and may contain errors; ROM
  bytes and cross-references take precedence.
- GX's 32 MiB layout and later card pool may include engine revisions rather
  than a simple relocation of older code.
- Exact-byte rebuild constraints mean exploratory labels and edits must remain
  separate from proven reconstruction changes.

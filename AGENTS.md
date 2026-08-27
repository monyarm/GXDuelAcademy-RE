# Agent Guide

## Project Goal

- This is a GBA reverse-engineering/decompilation project. The target is a binary-identical rebuild of `original.gba`, not merely a ROM that runs.
- Start analysis from the original ROM: use the checked-in Ghidra project in `RE/GX.gpr` and `RE/GX.rep` for interactive code/data analysis, then use `make disassemble` to generate the raw assembly baseline at `tmp/rom.s`.
- `RE/` also contains reverse-engineering notes, address/table analysis, and `imhex.pattern`; consult them before repeating already-recorded analysis, but verify heuristic conclusions against the ROM.
- Addresses in `RE/tables.txt` are GBA bus addresses with ROM base `0x08000000`; distinguish them from file offsets when editing `.incbin` ranges.
- `src/asm/main.S` reconstructs the ROM by combining edited assembly/data with `.incbin` ranges from `original.gba`; preserve offsets, sizes, labels, and alignment when replacing ranges.

## Build And Verify

- Required commands are `arm-none-eabi-as`, `arm-none-eabi-gcc`, `arm-none-eabi-ld`, and `arm-none-eabi-objcopy` from DEVKITARM, plus Python 3 and Nim with the `trick` and `nimPNG` packages.
- Run `make disassemble` before the first reconstruction when `tmp/rom.s` is needed. It converts the ROM into byte-emitting assembly; it is not a semantic disassembler and is not an automatic prerequisite of the normal build.
- Run `make` or `make verify` for the acceptance check. It builds `rebuilt.gba` and fails unless it is byte-for-byte identical to `original.gba`.
- Use `make reassemble` to build without the comparison, and `make clean` to remove ignored ROM/intermediate output.
- There is no test, lint, or typecheck suite; `make verify` is the primary regression test. `make check-tools` runs unittest coverage of the shared tooling library.
- Multi-output generators (cards, shop, decks, characters, ai_groups) run once behind a `tmp/stamps/<name>.stamp` rule; their outputs depend on the stamp. Do not convert them back to plain multi-target rules.

## Shared Tooling Library

- `tools/gxda/` is the shared Python package for build/export tools: `paths` (repo layout), `jsonc`, `slug` (GAS label slugs), `textcodec` (Shift-JIS + `\xNN` escape codec, `{{name}}` user-glyph tokens validated against `src/data/sjis_ext.json`, and GAS escaping), `cards` (card.json indexes), `types` (type CSV registries), `asmout` (emitters), `rom` (ROM slicing).
- New tools must import from `gxda` instead of reimplementing SJIS encoding, slug generation, or card lookups. Run scripts directly (`python3 tools/x.py`) or with `PYTHONPATH=tools`; tests live in `tools/selftest.py`.

## Generated Data

- Data classification policy: bytes reproducible from `original.gba` alone are never committed; they are extracted at build time into gitignored files at their natural `src/data` / `src/png` paths (see `RE/research/data_policy.md`). Extracted today: `card.json`, `shop.json`, type registries (`races.csv`, `attributes.csv`, `categories.csv`, `spelltrap_subtypes.csv`), icon PNGs/bitcorr, card-artwork PNGs/bitcorr, booster-pack PNGs/bitcorr (named from `shop.json`), location-thumbnail PNGs/bitcorr (`src/data/locations.csv` is the authored id→name registry), duelist-portrait PNGs/bitcorr (named from `characters.json` ids 0..28). Once byte-identity no longer matters, these are ordinary editable files for rom hacks; re-run the exporter for a vanilla reset — `make` never overwrites existing ones.
- Edit `src/data/card.json` and `src/data/shop.json`, not generated assembly. Make rules regenerate `tmp/generated/card_names.S`, `card_descriptions.S`, and `shop_strings.S` through `tools/format_cards.py` and `tools/format_shop.py` (which also emits `pack_art.S`).
- Type codes, display names, and icons come from the extracted CSVs via `gxda.types`; `tools/format_types.py` generates the icon blocks, race/attribute/subtype name runs, and assembler equates from them.
- SJIS user-defined glyphs (`F0–F2` pairs) must be registered in `src/data/sjis_ext.json`; text tooling accepts `{{name}}` tokens and hard-fails on unknown pairs. See `RE/research/sjis_extensions.md`.
- `tmp/`, `rebuilt.gba`, and other build artifacts are ignored. Do not add generated output unless the task explicitly requires it.
- ROM coverage: `python3 tools/coverage.py` walks the `.include` graph and reports what fraction of the ROM is still raw `.incbin` slices, listing the largest undecoded regions (the work queue). `python3 tools/find_refs.py --known` finds literal-pool code references to the known asset tables.

## Graphics

- Extracted graphics are stored as PNG + `.bitcorr` mask (MSB of every palette byte, replayed by `tools/pngtobin`); assembler-ready raw bins (`.4bpp`/`.8bpp` + `.gbapal`) are derived per image by grouped-target Makefile pattern rules, so editing one PNG reconverts only that image. Delete a bin pair to refresh it after editing.
- Type icons: `tools/export_icons.py` extracts 20 icons (16x16 4bpp) from `original.gba` into gitignored `src/png/icons/`; never overwrites existing files (`--force` to redo, `--verify` to compare against the ROM).
- Card artwork: `tools/export_card_art.py` extracts 1201 slots (80x80 8bpp; palettes at file `0x7AA24C`, bitmaps at `0x7CFACC`, dummy slot 0) into gitignored `src/png/cards/<password>.png`, named after the zero-padded card passwords from `card.json`; same never-overwrite/`--force`/`--verify` semantics. The generated `card_palettes.S`/`card_bitmaps.S` incbin the derived bins in ROM order with no alignment between entries. A fresh clone needs one bootstrap `make` run before the card-art dependency graph is visible.
- Booster-pack art: `tools/export_card_packs.py` extracts 49 slots (64x88 8bpp; pointer table at `0x147EBB0`, palettes at `0x14C2274`) into `src/png/packs/<pack-name-slug>.png` (`_extra` = generic pack-pile slot 48); `format_shop.py` emits `pack_art.S`.
- Location thumbnails: `tools/export_locations.py` extracts 26 ids x 3 times-of-day (96x64 8bpp; root table at `0x1772E14`, layout in `RE/research/location_thumbnails.md`) into `src/png/locations/<slug>_<morning|afternoon|night>.png`; `src/data/locations.csv` is authored (id→name mapping proven in the research note); `tools/format_locations.py` emits `location_thumbs.S` (interiors share one blob across periods — labels are aliased).
- Duelist portraits: `tools/export_duelists.py` extracts 29 character ids x 5 expression variants (64x64 8bpp; roots at `0x11F24DC`/`0x1250780`, layout in `RE/research/duelist_portraits.md`) into `src/png/duelists/<slug>_v<k>.png`; `tools/format_duelists.py` emits `duelist_art.S` (heavily deduplicated blobs — labels aliased).
- Sound archive: `tools/gxda/sound.py` parses the 172-block MATRIX1 archive (`tools/export_sound.py` CLI: info/blocks/midi/samples/instruments/sfz/sf2; MIDI export uses a built-in writer, no midiutil needed). `tools/format_sound.py` emits `sound_archive.S`, splitting the region into labeled per-block incbin slices — the bytes stay raw until blocks are decoded.
- Card-pile backgrounds use a tiled-scene format (palette + deduped 4bpp tiles + sparse screen map) and are deliberately NOT extracted; see `RE/research/card_pile_backgrounds.md`.
- `tools/bintopng.nim <bin> <width> [bpp]` renders PNGs (padding the palette to full depth so out-of-range indices survive); `tools/pngtobin.nim <png> [bpp] [palSize]` re-encodes and reapplies `.bitcorr`. Both disable nimPNG's auto color conversion — do not reintroduce it or round-trips stop being byte-exact.
- For a focused lossless check, run `python3 tools/roundtrip_check.py <path-to-bin-or-4bpp> <width>`; the input needs a matching `.gbapal` and optional `.bitcorr`.
- `tools/round_robin_gfx.sh <directory> <width>` performs the same conversion loop over `.bin` files; verify the resulting binaries before using them in a rebuild.

## Assembly Preprocessing

- `.S` sources are piped through `tools/preprocessor.py`, then `arm-none-eabi-gcc -E -P -x assembler-with-cpp` with include paths `src/asm` and `src`. Other assembly/include/header files are symlinked into `tmp/preprocessed/asm`.
- The custom preprocessor converts `.sjis` strings to Shift-JIS `.byte` data with a null terminator, aligns `.asciz` strings, expands `.c_snippet` includes, and handles custom header commands if they are added to `header_commands`.
- Files under `src/asm/original_code/*.c` are not compiled as C. `tools/c_snippet.py` serializes their source text into assembly strings included by `.c_snippet`.
- Keep generated/preprocessed paths out of manual edits; change the source assembly or tool that owns them.

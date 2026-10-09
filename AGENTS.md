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

- Data classification policy: bytes reproducible from `original.gba` alone are never committed; they are extracted at build time into gitignored files at their natural `src/data` / `src/png` paths (see `RE/research/data_policy.md`). Extracted today: `card.json`, `shop.json`, type registries (`races.csv`, `attributes.csv`, `categories.csv`, `spelltrap_subtypes.csv`), icon PNGs/bitcorr, card-artwork PNGs/bitcorr, booster-pack PNGs/bitcorr (named from `shop.json`), location-thumbnail PNGs/bitcorr (named from the committed `src/data/locations.jsonc` registry), duelist-portrait PNGs/bitcorr (named from `characters.json` ids 0..28). Once byte-identity no longer matters, these are ordinary editable files for rom hacks; re-run the exporter for a vanilla reset — `make` never overwrites existing ones.
- Edit `src/data/card.json` and `src/data/shop.json`, not generated assembly. Make rules regenerate `tmp/generated/card_names.S`, `card_descriptions.S`, and `shop_strings.S` through `tools/format_cards.py` and `tools/format_shop.py` (which also emits `pack_art.S`).
- Type codes, display names, and icons come from the extracted CSVs via `gxda.types`; `tools/format_types.py` generates the icon blocks, race/attribute/subtype name runs, and assembler equates from them.
- SJIS user-defined glyphs (`F0–F2` pairs) must be registered in `src/data/sjis_ext.json`; text tooling accepts `{{name}}` tokens and hard-fails on unknown pairs. See `RE/research/sjis_extensions.md`.
- `tmp/`, `rebuilt.gba`, and other build artifacts are ignored. Do not add generated output unless the task explicitly requires it.
- ROM coverage: `python3 tools/coverage.py` walks the `.include` graph and reports what fraction of the ROM is still raw `.incbin` slices, listing the largest undecoded regions (the work queue). `python3 tools/find_refs.py --known` finds literal-pool code references to the known asset tables.
- Decode backlog: `python3 tools/gen_split_functions_plan.py` scans the function sources for `bl F_XXXXXXXX` targets, finds those still emitted as raw `.incbin` slices (no `_F_XXXXXXXX.S` yet), and writes the next "split referenced functions" plan (`--out docs/superpowers/plans/split-referenced-functions.md`, or `--json` for the machine list). Re-run it after each decode pass to refresh the backlog — each pass reveals further referenced raw functions. (The repo-root `PLAN.md` is the unrelated cross-game duel-code analysis; do not confuse it with this generator's output.)

## Graphics

- Extracted graphics are stored as PNG + `.bitcorr` mask (MSB of every palette byte, replayed by `tools/pngtobin`); assembler-ready raw bins (`.4bpp`/`.8bpp` + `.gbapal`) are derived per image by grouped-target Makefile pattern rules, so editing one PNG reconverts only that image. Delete a bin pair to refresh it after editing.
- Type icons: `tools/export_icons.py` extracts 20 icons (16x16 4bpp) from `original.gba` into gitignored `src/png/icons/`; never overwrites existing files (`--force` to redo, `--verify` to compare against the ROM).
- Card artwork: `tools/export_card_art.py` extracts 1201 slots (80x80 8bpp; palettes at file `0x7AA24C`, bitmaps at `0x7CFACC`, dummy slot 0) into gitignored `src/png/cards/<password>.png`, named after the zero-padded card passwords from `card.json`; same never-overwrite/`--force`/`--verify` semantics. The generated `card_palettes.S`/`card_bitmaps.S` incbin the derived bins in ROM order with no alignment between entries. A fresh clone needs one bootstrap `make` run before the card-art dependency graph is visible.
- Booster-pack art: `tools/export_card_packs.py` extracts 49 slots (64x88 8bpp; pointer table at `0x147EBB0`, palettes at `0x14C2274`) into `src/png/packs/<pack-name-slug>.png` (`_extra` = generic pack-pile slot 48); `format_shop.py` emits `pack_art.S`.
- Location thumbnails: `tools/export_locations.py` extracts 26 ids x 3 times-of-day (96x64 8bpp; root table at `0x1772E14`, layout in `RE/research/location_thumbnails.md`) into `src/png/locations/<Area> (<Location>) [<Period>].png`; `src/data/locations.jsonc` is the committed ordered location hierarchy; `tools/format_locations.py` emits `location_thumbs.S` (interiors share one blob across periods — labels are aliased).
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

## Assembly Functions

- Function sources belong in `src/asm/func/`, with one file per logical function. Use a semantic filename and a matching global label.
- Begin with the original ROM and Ghidra. Determine each function's exact ROM file-offset range, including any literal pool, padding, or inline data that belongs to that function.
- Each byte in a decoded range must have exactly one source owner. Do not include a function separately if its bytes are already emitted as raw bytes by another function file. Split the existing file first, then give the function its own include.
- A function file must emit exactly the bytes in its assigned range. Preserved `.byte`/`.word` data is acceptable for undecoded portions, but a file must not silently absorb the next function or unrelated data.
- Replace the matching `.incbin` in `src/asm/main.S` with the function include at the original ROM cursor position. Preserve all surrounding offsets, labels, alignment, and range sizes. If a function is not yet independently extracted, leave its include disabled rather than duplicating bytes.
- Put shared assembler constants in `src/asm/const.inc` using `.equ`. Add known RAM addresses and shared limits there instead of repeating magic numbers in function files.
- RAM locations in `const.inc` should use their GBA memory addresses. ROM locations used for source boundaries, `.incbin`, or analysis should be documented as file offsets unless explicitly marked as GBA bus addresses. A ROM bus address is the file offset plus `0x08000000`.
- Use named constants for known RAM locations and values. For unknown or function-local values, use a descriptive local symbol or a comment rather than adding an unverified global constant.
- Use `.ltorg` deliberately. A literal pool is part of the emitted ROM layout, so place `.ltorg` where the original pool occurs and include its bytes in the owning function's range. Do not add or move `.ltorg` merely for convenience, and do not allow a pool to move into a neighboring function or data region.
- Use the correct `.arm` or `.thumb` mode, preserve the original calling convention and register behavior, and use local labels for internal control flow. Create global labels only for confirmed callable functions or data symbols.
- Use four-space indentation for instructions and directives, matching the surrounding function sources. Keep labels at column zero.
- Use `.L_*` for internal labels. The custom preprocessor namespaces `.L_*` labels by source filename, so do not generate address-per-instruction labels such as `.L_0808XXXX`.
- Add short semantic `#define` register aliases only when a register has a stable role throughout the function; leave ordinary temporaries, prologue moves, and helper arguments as `rN` operands.
- For confirmed calls to functions that remain raw elsewhere, use `F_XXXXXXXX` symbols. Define those symbols as labels at the actual ROM positions by splitting the owning `.incbin` in `src/asm/main.S`; do not use `.equ` address aliases or insert duplicate bytes.
- Decode executable halfwords into assembler instructions whenever GAS can reproduce the original encoding. If an unusual encoding cannot be emitted by a mnemonic, retain a `.hword` with an instruction comment rather than hiding it in a `.byte` run.
- Represent identified literal pools and tables with labeled `.word`/`.hword` entries and concise comments. Use `.ltorg` only when it corresponds to the original assembler literal-pool placement; do not use it for indexed tables or jump tables.
- Mark uncertain boundaries, partial decodes, preserved raw regions, and known accidental overlaps in a nearby comment or `RE/` note.
- The Thumb code region `0x0000C0..0x0F26AC` was bulk-split once from yugiohgx-da's Ghidra function-start map (pinned commit, see `README.md`): named functions use the map's names in PascalCase/camelCase files, the rest are `_F_XXXXXXXX.S`. That import was a one-time pass; the source files are now authoritative and the map is not a build input. Its boundaries are heuristic: raw `b.n`/`bl` `.hword`s mark branches into the middle of another file (a likely mis-split), and the remaining `.incbin` slices note why they were left raw (pool outside range, ARM code). Register `#define`s and meaningful `.L_*` names are added by hand during semantic passes.
- Run `make verify` after every function or layout change. It rebuilds all affected prerequisites and is the acceptance check for exact byte identity.

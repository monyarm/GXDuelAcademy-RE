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

- `tools/gxda/` is the shared Python package for build/export tools: `paths` (repo layout), `jsonc`, `slug` (GAS label slugs), `textcodec` (Shift-JIS + `\xNN` escape codec, `{{name}}` user-glyph tokens validated against `src/data/sjis_ext.json`, and GAS escaping), `cards` (card.json indexes), `asmout` (emitters), `rom` (ROM slicing).
- New tools must import from `gxda` instead of reimplementing SJIS encoding, slug generation, or card lookups. Run scripts directly (`python3 tools/x.py`) or with `PYTHONPATH=tools`; tests live in `tools/selftest.py`.

## Generated Data

- Data classification policy: bytes reproducible from `original.gba` alone are never committed; they are extracted at build time into ignored `extract/`. See `RE/research/data_policy.md` before adding new data files.
- Edit `src/data/card.json` and `src/data/shop.json`, not generated assembly. Make rules regenerate `tmp/generated/card_names.S`, `card_descriptions.S`, and `shop_strings.S` through `tools/format_cards.py` and `tools/format_shop.py`.
- Card data emits assembly string/offset tables; shop strings are converted to explicit Shift-JIS bytes. Literal `\\xNN` escapes in shop data represent raw bytes.
- `tmp/`, `rebuilt.gba`, and other build artifacts are ignored. Do not add generated output unless the task explicitly requires it.

## Graphics

- Icon tiles/palettes/bitcorr masks are extracted from `original.gba` by `tools/export_icons.py` into gitignored `src/png/icons/`; the build generates them on demand and never overwrites existing files.
- To edit icons: run `tools/export_icons.py --png` to render viewable PNGs (via compiled `tools/bintopng`), edit, then re-encode with `tools/pngtobin.nim`, which reapplies the `.bitcorr` mask to palette-byte MSBs.
- For a focused lossless check, run `python3 tools/roundtrip_check.py <path-to-bin-or-4bpp> <width>`; the input needs a matching `.gbapal` and optional `.bitcorr`.
- `tools/round_robin_gfx.sh <directory> <width>` performs the same conversion loop over `.bin` files; verify the resulting binaries before using them in a rebuild.

## Assembly Preprocessing

- `.S` sources are piped through `tools/preprocessor.py`, then `arm-none-eabi-gcc -E -P -x assembler-with-cpp` with include paths `src/asm` and `src`. Other assembly/include/header files are symlinked into `tmp/preprocessed/asm`.
- The custom preprocessor converts `.sjis` strings to Shift-JIS `.byte` data with a null terminator, aligns `.asciz` strings, expands `.c_snippet` includes, and handles custom header commands if they are added to `header_commands`.
- Files under `src/asm/original_code/*.c` are not compiled as C. `tools/c_snippet.py` serializes their source text into assembly strings included by `.c_snippet`.
- Keep generated/preprocessed paths out of manual edits; change the source assembly or tool that owns them.

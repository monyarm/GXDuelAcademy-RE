---
name: gxda-card-effects
description: Use when tracing, naming, typing, or lifting GX Duel Academy card-effect functions and the duel/effect structures they touch. Covers the card-text-to-args analysis loop, naming batches, struct/field workflows, and safe lift/apply/cleanup batches.
---

# Card-Effect Tracing, Naming, and Lift Workflow

This repo's GOAL is a byte-identical GBA rebuild. `AGENTS.md` (especially "C Decompilation" and "Generated Data") is authoritative for tooling and layout. Load `.claude/skills/agbcc-matching/SKILL.md` when codegen changes do not match.

Use this skill when a task improves a card-effect function or the structs, fields, enums, and helpers around it.

## 1. Identify What the Function Is For

1. Map the function to its card(s):
   - Card-effect sources live under `src/asm/func/card_effects/<slot>/` and `src/c/card_effects/<slot>/`, with slots `handler`, `condition`, `can_target`, `cost`, `select_target`.
   - `tmp/generated/card_effects.S` (generated from `src/data/card.json` / `cut_cards.json`) gives the slot pointers per effect index.
   - `RE/research/effect_function_names.md` records the established names and which cards share an implementation. Update it only for real findings; don't invent meaning for unconfirmed names.
   - `cut_cards.json` holds cards the code references that `card.json` lacks.
2. Read the card's actual text in `src/data/card.json` (`name`, `text`/effect text) and check whether several cards share the implementation. The code must make sense for all of them.
3. Trace the function before renaming:
   - Identify every argument and return value.
   - Follow every callee in the function, including call sites in other files with `rg`.
   - Check the table entries that call it and the event/condition data passed by the dispatcher.
   - Use `RE/research/` notes for already-decoded systems instead of re-deriving them.

## 2. Give Code Real Domain Types and Names

- Prefer the project's real headers:
  - `structs/CardEffectArgs.h` and its `CARD_EFFECT_ARGS_*` macros for effect arguments.
  - `structs/EffectContext.h` for chain/handler state.
  - `game/duel.h` for `OPPONENT`, `PLAYER_MASK`, `Zone`, `ZoneMask`, `CardStateMask`, `Action`.
  - `game/card.h` for card stats/category helpers.
  - `card_ids.h`, `characters.h`, `rooms.h`, and the other generated enum headers instead of numbers.
  - `game/*.h` for existing game helpers and repeatable small idiom templates. Use `static inline` only when old_agbcc produces identical code; check with `lift.py --diff`.
- Use the macros of `global.h` for bits: `MASK_BIT(n)` for a bit as a mask (also in enums of flags), `BIT(x, n)` to test one, `FIELD(x, start, width)` to read a field. Do not write `1 << n`.
- When the card text states a concrete amount, express the arithmetic using that amount and the value the original code actually computes. Replace raw shifts/masks with named fields, enums, masks, and getters where the operation is clear.
- Name parameters, locals, fields, and functions when the behavior is certain. Do not leave `a0`, `unk_*`, or `F_*` names on things already understood in the same pass.
- Avoid comments that just restate a name (e.g. `u16 checksum; /* checksum */`). Keep comments that record evidence, caveats, or non-obvious math.
- Do not add speculative helper macros just to shorten code. Add a shared helper/macro when the same concept recurs and the representation is settled; verify byte identity.
- New per-card data belongs in `card.json` as a property of the card (or `cut_cards.json` for cut cards), never hardcoded in a tool or source array.
- **Data-to-C generation for hardcoded game data:** when a function is largely a hardcoded list/table of cards or subtypes (e.g. `IsUnionMonster`, Toon/Spirit/Effect deck marks, once-per-turn lists), the AI agent **must suggest** generating the C/predicate from card data (for example a `subtypes` property on the cards in `card.json` plus generated C/header code) and **ask the user for approval before implementing it**. Do not silently hand-code the data or implement the generator without asking.

### Naming review batches

New names for functions, struct fields, RAM, and parameters are reviewed by the user in batches with evidence before being applied widely:

- Gather the readers/writers, offsets/widths, and what the callers do.
- Ask via the `question` tool (OpenCode) with one clear name proposal per item and the evidence. Apply only approved names.
- Existing names may already be settled in `RE/research` or headers; don't reopen them without new evidence.
- Use `python3 tools/rename_symbol.py` for mechanical renames when appropriate, then verify.

## 3. Struct and Field Work

- RAM/table struct headers live in `src/include/structs/*.h`, included by `src/include/ram.h` when they describe RAM.
- old_agbcc rounds every struct size up to a multiple of 4; modern gcc's DWARF (used for offsets) does not. Any struct whose C layout size is not a multiple of 4 needs explicit padding (see `CardEffectArgs.unk_A`).
- After adding/renaming fields, regenerate the tracked offsets/masks with the repo tools:
  - `python3 tools/name_literals.py --fields`
  - `python3 tools/name_literals.py --masks`
- Follow the field bitfield names generated in `tmp/generated/struct_offsets/<Struct>.inc`; do not hand-write offsets the DWARF generator owns.
- A bitfield that crosses a halfword or word (`DuelCard.zone`, `Duelist.hand_count`) is one field with the original's type plus `__attribute__((packed))`, never `_lo`/`_hi` halves; see `agbcc-matching` section 6c.
- A field that holds enum values gets the enum as its type, not an integer with a comment naming the enum. If that changes the code of a `u8` field, put `__attribute__((packed))` on the enum; see `agbcc-matching` section 6c-2.
- A record repeated inside a block gets its own struct header (e.g. `DuelCard` inside `Duelist`).

## 4. Lift -> Apply -> Cleanup Loop

Work in bounded batches. Do not start a multi-hour background lift/permuter, and never run a lift/permuter alongside another heavy job or more than `-j4` build jobs.

1. Pick a small group of functions (prefer card-effect families with known behavior).
2. Use `python3 tools/lift.py --only NAME,...` or a bounded targeted run. Check `tmp/lift/results.json` for `status: "match"` and inspect `tmp/lift/<stem>/out.c` or `tmp/lift/best/<stem>.c`.
3. For a matched draft, read it critically before applying:
   - Lift/permuter output often has `Struct0` pseudo-structs, `a0`/`a1` params, raw shifts, temporary variables, or `a0++` hacks.
   - Replace those with real headers/types, `CardEffectArgs`, enums, masks, and named fields/args.
   - Test each cleanup with `python3 tools/lift.py --diff STEM path/to/file.c`; it must still score 0. Then run `make -j4 verify`.
4. Apply confirmed matches with `python3 tools/lift.py --apply` (or edit the same way by hand when appropriate). If a results entry looks stale/anomalous, verify it separately by diff/compile before moving it.
5. After applying, clean up the new `src/c` files, regenerate coverage, and verify:
   - `make -j4 verify`
   - `python3 tools/coverage.py`
   - after tool changes: `make check-tools`
   - format only C with `make format` / `make format-check`; never run clang-format over `.S`, `.ld`, or `.inc` files.
6. Commit verified logical groups with an `Assisted-by` trailer naming harness and model (`Assisted-by: Claude Code (Claude Opus 5.6) <noreply@anthropic.com>`) (unsigned, no `Co-Authored-By`), never before verification passes. If the user is reviewing visual/ambiguous work, wait for their go-ahead before committing.

### Codegen cautions

- old_agbcc is sensitive to declaration order, type widths, expression shape, macro expansion, and `static inline` vs macro. A readability edit that changes instructions is not acceptable.
- A `static inline` predicate returning 0/1 is not folded into the caller's branch by old_agbcc: it materializes the result (`movs r1,#0; cmp; bne; movs r1,#1; cmp r1,#0`) instead of a direct `cmp r0,#0`. Small zero-count predicates (e.g. `HasEmptyFieldSlots`/`NoEmptyFieldSlots`, `HasCardsInZones`) are therefore macros; `static inline` is fine for pure expression getters or void helpers.
- old_agbcc folds struct-member addresses differently from pointer arithmetic. A small local overlay struct over `&Duelist` can emit a base symbol plus a separate offset literal pool word where a cast or `TargetSelect.field` access emits one folded word and shrinks the function. Keep the cast shape that matches the original relocation pool, with a comment; do not drop a "fake" overlay merely for style.
- Read the event through the fields: `args->event == X`, `args->origin == ORIGIN_X && args->event == X` (old_agbcc merges adjacent fields into one mask itself), `args->negated`. Where the original shifts the event out (`lsl #13; lsr #26`) instead of masking it, the source was a `switch (args->event)`.
- Use `make -j4 verify` as the final gate; `lift.py --diff` score 0 is necessary but not a replacement for the full build.
- Do not decode `CardStats` words with narrow bitfields if the original masks the whole word; use the `CARD_STATS_*` getters in the headers.
- Pending raw data or `.hword` bytes stay untouched unless the task is decoding that region.

## 5. Card-Effect Family Ordering

When choosing the next batch, prefer small, well-understood functions and higher-leverage families:

1. `condition` (small predicates, many still asm)
2. `can_target`
3. `select_target`
4. `cost`
5. `handler` (often larger; do after args/fields/helpers are established)

For each function: map to the card text/data, trace behavior, propose naming/struct updates, then lift/convert in bounded batches. Re-run `python3 tools/coverage.py` after each batch to track functions, fields, args, and locals.

## 6. Tooling Notes

- `python3 tools/coverage.py` reports decoded ROM coverage and name coverage; use it before/after naming passes.
- `python3 tools/name_literals.py` rewrites raw address literals; review naming changes through the batch workflow.
- `python3 tools/gen_split_functions_plan.py` lists referenced raw functions still needing split sources.
- `python3 tools/rom_inventory.py` / `RE/research/ram_map.md` help for RAM blocks and relative findings.
- One heavy job at a time; cap make at `-j4`; do not use `pgrep` polling loops.
- Use the repo's existing `tools/gxda/` modules and JSON registries; no new hardcoded counts or entity names.

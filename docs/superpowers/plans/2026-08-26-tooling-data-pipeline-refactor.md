# Tooling & Data-Pipeline Refactor Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Consolidate the duplicated Python tooling, make the Makefile parallel-correct, move strictly-ROM-derived data out of git (build-time extraction from `original.gba`), introduce a single monster-type registry consumed by icons/strings/packing, support the game's SJIS user-defined glyphs symbolically, and migrate character-bound text into `characters.json`.

**Architecture:** A new shared Python package (`tools/gxda/`) becomes the single implementation of text encoding, slugs, JSONC parsing, card indexing, and ASM emission; the seven `format_*.py` scripts shrink to thin drivers. A declared extraction policy splits repo content into *curated* (committed) vs *extracted* (gitignored, derived from `original.gba`). A `src/data/types.json` registry becomes the single source for monster-type codes, display strings, icon files, and assembler equates.

**Tech Stack:** GNU make, Python 3 (stdlib only — no new dependencies), existing Nim gfx tools (unchanged formats; now fed by ROM extraction), DEVKITARM binutils.

**Spec:** This document. Domain background: `AGENTS.md`, `RE/research/*.md`, `PLAN.md`.

## Global Constraints

- **Every task ends with `make verify` passing** (`rebuilt.gba` byte-identical to `original.gba`). This is the repo's only regression test; there is no pytest suite.
- Regeneration must be **deterministic**: running any `format_*.py` twice produces identical output; running it after the refactor must produce byte-identical output to before (except where a task explicitly changes the emission scheme, in which case `make verify` is the arbiter).
- `original.gba` remains a hard build input. Never commit ROM-derived bytes; never commit the ROM itself.
- No new third-party Python packages; stdlib only.
- Addresses in notes are GBA bus addresses (ROM base `0x08000000`); file offsets are bus address minus `0x08000000`. Preserve this distinction everywhere.
- Update `AGENTS.md` whenever a task changes the documented workflow.

## Current-State Findings (evidence for the tasks below)

These observations motivate the phases; each cites what was verified in the repo:

1. **Makefile multi-output rules are unsafe/wasteful.**
   - `$(CARD_NAMES_S) $(CARD_DESCS_S) ... : $(CARD_JSON)` (Makefile:113) lists 5 targets on one rule without `&:` — with GNU make < 4.3 the recipe runs once *per target* (up to 5 concurrent identical invocations under `-j`; racy), and even serially re-runs the script needlessly. Same pattern for shop (2 outputs, line 117), decks (3 outputs, line 126), roster (2 outputs, line 134).
   - `$(AI_GROUPS_POST_S)` is a prerequisite of `$(OUT_ROM)` (line 138) but **has no rule**; it only appears as a side effect of the `ai_groups_pre` recipe (line 130). Under `make -j` the link step can start before `format_ai_groups.py` has produced it. Real parallelism bug.
   - The icon rule `$(PNG_DIR)/%.4bpp $(PNG_DIR)/%.gbapal: %.png %.bitcorr` (line 93) is again a two-target single-recipe rule → double invocation of `pngtobin.nim` per icon on older make.
   - Preprocessing does not generate dependency files: editing a `.include`d file (e.g. `const.inc`, `main.h`) only triggers rebuilds for the files listed explicitly (`main.h` is a dep, `const.inc` is not — Makefile:78).
   - `clean` uses globstar globs with `rm -f` and misses dot-less files and directories (Makefile:161).
   - The `verify` failure reporter converts `cmp -l` octal back to hex with an awk octal-decoder (Makefile:147-158); a tiny Python differ is simpler and can print symbol/context hints.
2. **Python duplication** (verified by reading each script):
   - `_slugify`/`_make_slugs` re-implemented in `format_cards.py:196-222`, `format_shop.py:21-38`, `format_characters.py:45-62`, `format_unions.py:32-34`, plus a fifth inline variant in `format_decks.py:216-223`.
   - SJIS/`\xNN` mixed-text decoding re-implemented in `preprocessor.py:7-30` (errors='replace'!), `format_shop.py:41-62` (errors='strict'), `format_cards.py:157-193` (GAS-flavored), plus standalone `fix_sjis.py` and `string_fix.py`.
   - JSONC parsing re-implemented in `format_unions.py:22-29`, inline in `format_decks.py:428-430`, and ad-hoc regex parsing in `format_ai_groups.py:41-58`.
   - `pc_to_ord` (passcode→ordinal map over card.json) built independently in `format_shop.py:119`, `format_decks.py:199`, `format_unions.py:41`, `format_ai_groups.py`.
   - Scripts import constants from each other (`from format_cards import CARD_JSON, HEADER`) — implicit coupling, works only because CWD/sys.path happens to include `tools/`.
   - `preprocessor.py` decodes unknown escapes with `errors='replace'`, silently corrupting bad input instead of failing the build.
3. **Monster types are defined in four places** that must be kept in sync by hand:
   - `format_cards.py:47-53` `RACE_CODES` (packing),
   - `src/asm/main.S:39-81` icon sprite + palette `.incbin` blocks (hand-written label lists),
   - `src/asm/data/text/system_string.S:395-416` race-name string run,
   - `src/asm/data/text/system_string.S:909-930` a *second*, differently-ordered/subset race-like list (`Dragon, Spirit, Fiend, Sea Serpent, ... Ocean, Ancient, Vehicle, Flash`) used elsewhere in the UI.
4. **SJIS user extensions appear as raw `\xF0..\xF2` byte escapes** with no names or documentation:
   - In `card.json`: `\xf0\x80` (α, per user), `\xf0\xae` ×14, `\xf0\x9d` ×2, `\xf0\xf3` ×1, `\xf2\xa4` ×2.
   - `RE/research/card_effects.md:37` and `RE/tables.txt:94` note lead bytes `0xF0–0xF2` are the SJIS user-defined range ("NEC sel." row II custom codes).
5. **Character-bound text lives outside `characters.json`**: character bios are hand-placed in `system_string.S` (~lines 893–899, e.g. "Slifer Red boy who looks up to Jaden..."), JP names in `duelist_names.S` duplicate the `jp` field of `characters.json`, while EN full/short names are already generated (`format_characters.py`).
6. **Committed derivable assets**: `src/png/icons/*.{png,gbapal,bitcorr}` are committed although the 4bpp tiles + palettes exist verbatim inside `original.gba` (the whole `.bitcorr` MSB-correction machinery exists only because the palette/tiles were reconstructed out-of-band rather than sliced from the ROM).

---

## Phase 0 — Safety net (baseline)

### Task 0.1: Record pre-refactor baselines

**Files:**
- Create: `tmp/baseline/generated.sha256` (ignored)
- Create: `docs/superpowers/plans/` note is not needed beyond this file

**Interfaces:**
- Produces: a hash manifest of every file in `tmp/generated/` and every preprocessed artifact, used by later tasks to prove behavior-preserving refactors.

- [ ] **Step 1:** Build once with the current tree: `make` (must print "Perfect match!").
- [ ] **Step 2:** Snapshot outputs:
  ```bash
  mkdir -p tmp/baseline
  cp -r tmp/generated tmp/baseline/generated
  sha256sum tmp/generated/* | sed 's|tmp/generated/||' > tmp/baseline/generated.sha256
  cp tmp/preprocessed/asm/main.S tmp/baseline/main_preprocessed.S
  ```
- [ ] **Step 3:** Add a helper target used by later tasks:
  ```make
  .PHONY: diff-generated
  diff-generated:
      @python3 tools/check_generated.py tmp/baseline/generated
  ```
  `tools/check_generated.py` regenerates nothing; it compares `tmp/generated/` against a reference dir and reports first differing file/line. (~40 lines, stdlib `filecmp`/`difflib`.)

- [ ] **Step 4:** Commit: plan doc + baseline helper (`check_generated.py`, Makefile target). Baseline contents stay ignored (`tmp/`).

---

## Phase 1 — Makefile

### Task 1.1: Fix multi-output rules with stamp files (parallel-safe)

GNU make on some systems is < 4.3 (no `&:` grouped targets), so use the portable stamp idiom.

**Files:**
- Modify: `Makefile`

**Interfaces:**
- Produces: one stamp per generator script: `tmp/stamps/<name>.stamp`. Every real output depends on its stamp; the stamp rule runs the script once. All downstream rules keep using the real output paths, so `main.S` includes don't change.

- [ ] **Step 1:** Add a stamp pattern and rewrite the generator rules. Example for cards:
  ```make
  STAMP_DIR := tmp/stamps

  $(STAMP_DIR)/format_cards.stamp: $(CARD_JSON) $(FORMAT_CARDS)
      @mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
      python3 $(FORMAT_CARDS)
      @touch $@

  $(CARD_NAMES_S) $(CARD_DESCS_S) $(CARD_STATS_S) $(CARD_ORDINALS_S) $(CARD_PASSWORD_KEYS_S): $(STAMP_DIR)/format_cards.stamp
      @test -f $@ || { rm -f $<; $(MAKE) $<; }
  ```
  Do the same for `format_shop`, `format_decks`, `format_characters`, `format_unions`, `format_ai_groups` (the AI-group stamp must create **both** `AI_GROUPS_PRE_S` and `AI_GROUPS_POST_S`, fixing the missing-rule bug), and `c_snippet` (one output — plain rule is fine, leave as is).
- [ ] **Step 2:** Fix the icon rule the same way (per-icon stamp) — or skip if Task 3.2 lands first and deletes this rule entirely (preferred order: do 3.2 first; keep this step only if executing phases out of order).
- [ ] **Step 3:** Verify:
  ```bash
  make clean && make -j8    # must not fail on missing ai_groups_post.S
  make diff-generated       # must report zero differences
  ```
- [ ] **Step 4:** Commit: `make: parallel-safe multi-output rules via stamps`

### Task 1.2: Dependency tracking for preprocessed assembly

**Files:**
- Modify: `Makefile`
- Modify: `tools/preprocessor.py` (pass-through only)

**Interfaces:**
- Consumes: GCC `-MD` depfile support (already invoked via `arm-none-eabi-gcc -E`).
- Produces: `tmp/preprocessed/asm/*.d` files, `-include`d by make.

- [ ] **Step 1:** Change the preprocessing rule:
  ```make
  $(PREPROCESSED_ASM_DIR)/%.S: $(ASM_DIR)/%.S $(ASM_DIR)/main.h $(PREPROCESSOR)
      @mkdir -p $(dir $@)
      cat $< | $(PREPROCESSOR) | $(CC) -E -P -x assembler-with-cpp \
          -I $(ASM_DIR) -I $(GENERATED_ASM_DIR) -I src \
          -MD -MF $(PREPROCESSED_ASM_DIR)/$*.d -o $@
  ```
  Note: `.include` of *generated* files resolves at assemble time, but gcc -E also expands `.include`? It does not — `.include` is GAS, not CPP. So depfiles will only cover `#include`d headers. That still fixes `const.inc`/header drift if those are `#include`d; for `.include`d sources, add explicit prerequisites where known (document limitation in a comment).
- [ ] **Step 2:** Add near the top of the Makefile:
  ```make
  DEPFILES := $(shell find $(PREPROCESSED_ASM_DIR) -name '*.d' 2>/dev/null)
  ifneq ($(DEPFILES),)
  include $(DEPFILES)
  endif
  ```
- [ ] **Step 3:** Verify: touch `src/asm/const.inc`, run `make`, confirm the affected `.S` files rebuild and `make verify` passes.
- [ ] **Step 4:** Commit: `make: track #include deps of preprocessed assembly`

### Task 1.3: clean, verify-diff, phony hygiene

**Files:**
- Modify: `Makefile`
- Create: `tools/romdiff.py`

- [ ] **Step 1:** Replace `clean` with:
  ```make
  clean:
      rm -rf tmp rebuilt.gba
  ```
  (`tmp/` holds only generated/ignored content today; confirm with `git status` after running.)
- [ ] **Step 2:** Declare all pseudo-targets: `.PHONY: all clean verify reassemble disassemble diff-generated`.
- [ ] **Step 3:** Write `tools/romdiff.py` replacing the awk octal gymnastics: reads both ROMs, prints up to N differing regions as `FILE_OFFSET  orig_bytes  rebuilt_bytes` with bus addresses in comments, exits nonzero on any difference. Keep the awk version until this one is proven, then swap `verify` to call it.
- [ ] **Step 4:** Verify: intentionally flip one byte path (e.g. edit a string in card.json), run `make verify`, confirm readable diff output; restore, confirm "Perfect match!".
- [ ] **Step 5:** Commit: `make: simplify clean/verify diagnostics`

---

## Phase 2 — Shared Python library (`tools/gxda/`)

### Task 2.1: Create the package

**Files:**
- Create: `tools/gxda/__init__.py`
- Create: `tools/gxda/paths.py` — repo layout constants (`ROOT`, `DATA_DIR`, `GENERATED_DIR`, `ROM_PATH`, …) replacing the per-script `BASE = os.path.dirname(...)` boilerplate.
- Create: `tools/gxda/jsonc.py` — `load_jsonc(path)` (strip `//` full-line comments; extend to trailing comments like `… [-1], // note` which `event_ids.jsonc`/`unions.json` use).
- Create: `tools/gxda/slug.py` — `slugify(text)`, `unique_slugs(items, prefix='')` (single canonical implementation of the five variants; parameters for the `\xNN`-stripping behavior that cards/shop need and characters/unions don't).
- Create: `tools/gxda/textcodec.py` — **the** SJIS text codec:
  - `encode(text: str) -> bytes`: mixed literal text + `\xNN` escape tokens → Shift-JIS bytes; `errors='strict'` (fail the build on undecodable input — fixes `preprocessor.py`'s silent `replace`).
  - `decode(data: bytes) -> str`: inverse, for exporters (ROM → JSON).
  - `gas_asciz(text: str) -> str`: the `format_cards.gas_text` logic (escape for GAS, hex-escape non-ASCII, `\xNN` passthrough, octal-disambiguation fix).
  - Extension hooks for Phase 5 (named glyph tokens) live here so every consumer gets them at once.
- Create: `tools/gxda/cards.py` — card.json loader + indexes: `load()`, `by_passcode()` → `{passcode: card}`, `ordinal_of(passcode)`, `name_of(passcode)`; replaces the four independent `pc_to_ord` builds.
- Create: `tools/gxda/asmout.py` — emitters: `Writer` with `.label(name)`, `.bytes(...)`, `.hwords(...)`, `.words(...)`, `.asciz_aligned(text)`, `.string_offset_table(labels, base_label)`, and the shared `HEADER(toolname)` banner factory.
- Create: `tools/gxda/rom.py` — `open_rom()`, `slice(offset, size)`, `off(addr)` (bus→file offset) for exporters.

**Interfaces (consumed by every later task):**
- `from gxda import paths, jsonc, slug, textcodec, cards, asmout, rom`
- `textcodec.encode("Ａ\\xf0\\x80") -> b"\x81\x51\xf0\x80"`
- `slug.unique_slugs(["A B", "A B"], prefix="card") -> ["card_a_b", "card_a_b_1"]`

- [ ] **Step 1:** Write the modules exactly as specified above, porting logic verbatim from the existing scripts (source citations in module docstrings).
- [ ] **Step 2:** Add `tools/selftest.py`: a stdlib-`unittest` suite covering `textcodec` round-trips (including the `\xae`+'D' octal edge case from `format_cards.py:190-193`), `slug` uniqueness, `jsonc` parsing, and `pack_card_stats` vectors copied from `format_cards.py`. Run via `make check-tools`:
  ```make
  .PHONY: check-tools
  check-tools:
      python3 tools/selftest.py
  ```
- [ ] **Step 3:** `PYTHONPATH=tools python3 tools/selftest.py` — all pass.
- [ ] **Step 4:** Commit: `tools: add shared gxda library + selftests`

### Task 2.2: Migrate format scripts onto the library (one commit each)

For **each** of `format_cards.py`, `format_shop.py`, `format_characters.py`, `format_unions.py`, `format_decks.py`, `format_ai_groups.py`:

- [ ] Delete local `_slugify`/`_make_slugs`/JSONC/`pc_to_ord`/HEADER duplicates; import from `gxda`.
- [ ] Route all string→bytes conversion through `textcodec` (shop `_str_to_sjis_bytes` → `textcodec.encode`; cards `gas_text` → `textcodec.gas_asciz`).
- [ ] After each migration:
  ```bash
  make diff-generated     # zero differences
  make verify             # Perfect match!
  ```
- [ ] Commit per script: `tools/format_<name>: use shared gxda library`
- [ ] Finally update `AGENTS.md` build/tool descriptions.

Note: `format_shop.py` imports `CARD_JSON`/`HEADER` from `format_cards`; after migration nothing imports from `format_cards` anymore — scripts become order-independent.

### Task 2.3: Retire superseded one-off scripts

**Files:**
- Move: RE-only helpers to `tools/research/` with a one-paragraph README explaining they are analysis aids, not build inputs: `bytetoascii.py`, `nibbledecode.py`, `redundant_bytes.py`, `card_blob_match.py`, `string_fix.py`, `find_strings.py`, `gencorrection.py`, `extractbin.py`, `clean_asm.py`.
- Delete: `nibbledecode.py.bak`.
- Delete (after Task 2.2 proves out): `fix_sjis.py` (superseded by `textcodec`).
- Keep at top level: `disassemble.py`, `preprocessor.py`, `c_snippet.py`, `roundtrip_check.py`, all `format_*.py`/`export_*.py`, Nim tools.

- [ ] **Step 1:** Move/delete, ensure `make verify` still passes (none of these are build inputs).
- [ ] **Step 2:** Commit: `tools: separate research-only helpers`

---

## Phase 3 — Data policy: curated (committed) vs extracted (gitignored)

### Task 3.1: Write the policy down; inventory every artifact

**Files:**
- Create: `RE/research/data_policy.md`
- Modify: `AGENTS.md`, `.gitignore`

Content: a table classifying every build input:

| Artifact | Class | Committed form | Build-time source |
|---|---|---|---|
| Card EN names/descs, passcodes | curated | `card.json` (slimmed, Task 3.3) | — |
| Card stat words / ordinals / password keys | extracted | *(nothing)* | `extract/card_tables.json` ← ROM |
| Monster-type icons (4bpp+palettes) | extracted | *(nothing)* | sliced from ROM at offsets in `types.json` |
| Type/attribute/category code tables | curated | `types.json` | — |
| Pack card lists blob | extracted | *(nothing)* | `extract/pack_blob.bin` ← ROM (curated metadata stays in `shop.json`) |
| Roster names/bios, deck ydk, unions, ai-groups, shop strings | curated | respective JSON/ydk | — |
| JP card name/desc pools | extracted (for now) | *(nothing)* | exporter dumps (Task 6.x optional) |

Rule: **if the bytes can be reproduced from `original.gba` alone, they are never committed.** Curated files may *overlap* extracted data (e.g. semantic ATK in card.json) only when a cross-check task validates them (Task 3.3).

- [ ] **Step 1:** Write the doc with the final table and rationale.
- [ ] **Step 2:** Update `.gitignore` for the new `extract/` dir; update `AGENTS.md` summary.
- [ ] **Step 3:** Commit: `docs: data classification policy (curated vs extracted)`

### Task 3.2: Extract graphics from the ROM; un-commit derived icon sources

The graphics pipeline keeps its existing formats (4bpp tiles, GBAPAL, PNG, and the `.bitcorr` mask used by the PNG round-trip). What changes is the *source of truth*: instead of committing `png/gbapal/bitcorr` files, the raw tile + palette binaries are sliced straight out of `original.gba`, and the PNG view (plus its `.gbapal`/`.bitcorr` companions, which `bintopng.nim` derives during decode) is regenerated on demand as ignored artifacts.

**Files:**
- Create: `tools/export_icons.py` — reads icon tile/palette ranges (to be pinned once from the Ghidra project / current `main.S` layout: the block sits immediately before `L_080BD7B8`, i.e. around file offset `0x10B9xxx`; pin exact offsets during this task and record them in `types.json`), writes the raw `icons/<key>.bin` + palette into the ignored extract dir, then invokes `bintopng.nim` to produce `<key>.png` + `<key>.gbapal` + `<key>.bitcorr` alongside (all ignored) so contributors can view/edit exactly as today.
- Modify: `src/data/types.json` (created in Task 4.1 — if executing in order, land the JSON schema here with icon offsets and let Task 4.1 fill the rest).
- Modify: `Makefile` — replace the "committed PNG → 4bpp" build rule with a dependency on the extracted binaries produced by `export_icons.py` (stamped per Task 1.1). `pngtobin.nim` leaves the identity build path and becomes part of the *editing* loop only (edit PNG → `pngtobin` reapplies the `.bitcorr` mask → compare against extract).
- Modify: `src/asm/main.S` — `.incbin` the extracted tile/palette binaries (or via the Task 4.2 generated block).
- Un-commit: `src/png/icons/*.{png,gbapal,bitcorr}` (regenerable from the ROM at any time; add to `.gitignore`).
- Keep unchanged: `bintopng.nim`, `pngtobin.nim`, `roundtrip_check.py`, `round_robin_gfx.sh` — they remain the view/authoring loop, now fed by extraction instead of committed files.

**Why `.bitcorr` stays (as an output, not an input):** the PNG round-trip cannot represent the palette-byte MSBs the game actually stores; the mask captures that lossy edge so `pngtobin` can reapply it on re-encode. Since `bintopng.nim`/`gencorrection.py` already *derive* the mask by comparing real bytes against the round-trip result, the mask too is generated from ROM bytes at extraction time — nothing about it is authored or committed.

- [ ] **Step 1:** Pin the icon region offsets (Ghidra + current main.S arithmetic); record in `types.json` per entry: `"icon": {"tile_off": "0x...", "pal_off": "0x..."}`.
- [ ] **Step 2:** Write `export_icons.py`: slice tile + palette binaries from ROM, then run the existing `bintopng.nim` path to produce `<key>.png`, `<key>.gbapal`, `<key>.bitcorr` (all ignored, all derived from ROM). Prove equivalence against the current committed assets:
  ```bash
  cmp extract/icons/dragon.bin src/png/icons/dragon.4bpp   # naming TBD at implementation
  cmp extract/icons/dragon.bitcorr src/png/icons/dragon.bitcorr
  ```
  (If the old derivatives differ from ROM-derived ones, stop and investigate — identity would break.)
- [ ] **Step 3:** Prove the editing loop survives: regenerate PNG from the extract via `bintopng.nim`, re-encode via `pngtobin.nim`, confirm byte-identical back to the extract (`roundtrip_check.py`).
- [ ] **Step 4:** Switch `main.S`/Makefile to extracted blobs; `make verify` must pass.
- [ ] **Step 5:** `git rm --cached` the committed icon assets; add them to `.gitignore`; document "how to view/edit icons" in AGENTS.md (run `export_icons.py`, edit PNG, `pngtobin.nim`, diff against extract).
- [ ] **Step 6:** Commit: `gfx: slice icon tiles/palettes from ROM, un-commit regenerable PNG/pal/bitcorr`

### Task 3.3: Extract card-derived tables; slim card.json

`format_cards.py` currently synthesizes stat words, ordinals, and password keys from semantic fields. Under the new policy these three tables become ROM extracts (they are literally read back from fixed offsets), while `card.json` keeps only curated content.

**Files:**
- Create: `tools/export_card_tables.py` — writes `extract/card_tables.json`:
  ```json
  {"stats": ["0x00000000", "...1201 words"],
   "ordinals": ["0x0000", "..."], "password_keys": ["0x5209AB36", "..."]}
  ```
  sliced from file offsets `0x7AA24C` (stats), `0x7A8624` (ordinals), `0x7A8F88` (password keys) — the same offsets `main.S` incbins around today.
- Modify: `tools/format_cards.py` — emits `card_stats.S`/`card_ordinals.S`/`card_password_keys.S` from `extract/card_tables.json` verbatim; keeps generating `card_names.S`/`card_descriptions.S` from curated `card.json`.
- Modify: `src/data/card.json` — keep `name`, `description`, `passcode`, `ordinal` (needed as join key by decks/shop/unions until exports replace them), and `stats`. **Add a cross-check**: `format_cards.py` asserts `pack_card_stats(stats) == extracted_word[i]` for every card; on mismatch, fail with a per-card diff. This preserves PLAN.md's invariant that card.json stays semantically trustworthy while making the shipped bytes ROM-sourced.
- Modify: `Makefile` — new stamp rule chaining `export_card_tables.py` before `format_cards.py`.

- [ ] **Step 1:** Exporter + extraction; verify extracted ordinals equal `card.json` ordinals for all 1200 cards (sanity of offsets).
- [ ] **Step 2:** Rewire generators; `make verify` passes; semantic cross-check passes (it must — the packing formula was verified in `format_cards.py:126-131`).
- [ ] **Step 3:** Commit: `cards: ship ROM-extracted stat/ordinal/password tables, cross-check semantics`
- [ ] **Step 4 (follow-up, optional):** Same treatment for the pack blob: `tools/export_packs.py` writes `extract/pack_lists.bin`; `format_shop.py` continues to emit labeled `pack_data.S` from curated `shop.json` but asserts its hword stream matches the extracted blob byte-for-byte (guards curated edits that would break identity). Commit separately.

---

## Phase 4 — Monster-type registry

### Task 4.1: Define `src/data/types.json`

**Files:**
- Create: `src/data/types.json`

Schema (ordered arrays — numeric codes are implicit array indices unless `code` overrides):

```json
{
  "races": [
    {"code": 1, "key": "dragon",        "en": "Dragon",       "icon": {"tile_off": "0x...", "pal_off": "0x..."}},
    {"code": 2, "key": "zombie",        "en": "Zombie",       "icon": {...}},
    ...
    {"code": 20, "key": "reptile",      "en": "Reptile",      "icon": {...}}
  ],
  "attributes": [
    {"code": 1, "key": "light", "en": "LIGHT"},
    ...
  ],
  "monster_categories": [
    {"code": 0, "key": "normal"}, {"code": 1, "key": "effect"},
    {"code": 2, "key": "fusion"}, {"code": 3, "key": "ritual"}
  ],
  "spelltrap_subtypes": [
    {"code": 0, "key": "normal"}, {"code": 1, "key": "counter"}, ...
  ],
  "special_races": [
    {"code": 21, "key": "trap"}, {"code": 22, "key": "spell"},
    {"key": "divine", "en": "Divine Beast-Type"}
  ]
}
```

This is the single point where someone adding/removing a type edits. Codes match the current packed-word layout so today's output is unchanged.

- [ ] **Step 1:** Populate from `RACE_CODES`/`ATTRIBUTE_CODES`/`CATEGORY_CODES`/`SUBTYPE_CODES` (`format_cards.py:47-61`) + the icon table (`main.S:39-81`) + icon offsets from Task 3.2.
- [ ] **Step 2:** Selftest: assert codes are unique, contiguous where required, and every card.json `type` value resolves.
- [ ] **Step 3:** Commit: `data: monster-type registry`

### Task 4.2: Generate type artifacts

**Files:**
- Create: `tools/format_types.py` — emits into `tmp/generated/`:
  - `types_icons.S`: the `icon_sprites:`/`icon_palettes:` blocks (labels `<key>_icon`, `<key>_icon_palette`) exactly as `main.S:39-81` has them today;
  - `types_race_names.S`: the race-name string run with labels `type_name_<key>` covering `system_string.S:395-416`;
  - `types.inc`: `.equ TYPE_DRAGON, 1` style equates (via the preprocessor's `header_commands` extension point if we want a custom directive; otherwise plain `.equ` included by `const.inc`).
- Modify: `src/asm/main.S` — replace both icon blocks with `.include "types_icons.S"`.
- Modify: `src/asm/data/text/system_string.S` — replace lines 395–416 with `.include "types_race_names.S"` (the surrounding blob's byte layout must be preserved: the generated run must reproduce identical strings/order/alignment).
- Modify: `tools/format_cards.py` — delete the four hardcoded dicts; look up codes via `types.json`.
- Modify: `Makefile` — stamp rule; add outputs to `OUT_ROM` prerequisites.

Deliberately **out of scope for byte-identity**: the *second* list at `system_string.S:909-930`. It is a different UI table with a different order and extra entries (`Spirit, Ocean, Ancient, Vehicle, Flash`) and omissions (`Zombie, Pyro, Beast`). Add a task follow-up: once the consuming code is identified in Ghidra, model it as a second named sequence in `types.json` (e.g. `"ui_type_list_2"`) and generate it too. Until then it stays hand-written with a comment pointing at `types.json`.

- [ ] **Step 1:** Generator; `make diff-generated`-equivalent check by rebuilding and running `make verify` (string runs are inside hand-written blobs, so verify is the test).
- [ ] **Step 2:** Prove extensibility manually: temporarily add a dummy 21st race, confirm the build fails loudly (offset-table length assertions) rather than silently, revert. Document the intended post-disasm workflow ("change types.json → everything follows") in AGENTS.md.
- [ ] **Step 3:** Commit: `types: single registry drives icons, name strings, and stat packing`

---

## Phase 5 — SJIS user-space extension support

### Task 5.1: Survey every user-defined code in the ROM

**Files:**
- Create: `RE/research/sjis_extensions.md`

- [ ] **Step 1:** Scan all text pools for lead bytes `0xF0–0xF2` followed by a trail byte: EN desc pool (`0x08F2B950` base), JP desc/name pool (`0x08F5B180`), system strings, exam/event text, plus `card.json`/`shop.json` literals. Output: table of `lead trail → occurrence count → contexts`.
- [ ] **Step 2:** For each distinct code, determine the rendered glyph (mGBA + save states, or the font sheet in VRAM) and record: guessed meaning, evidence screenshot path, confidence. Known starting points: `\xF0\x80` renders α; `\xF0\xAE` appears 14× in card text (likely a bullet/line-break marker); `\xF0\x9D`, `\xF0\xF3`, `\xF2\xA4` unknown.
- [ ] **Step 3:** Commit: `docs: SJIS user-defined code survey`

### Task 5.2: Named glyph table + symbolic tokens

**Files:**
- Create: `src/data/sjis_ext.json`:
  ```json
  {
    "\\uf080": {"name": "alpha",   "desc": "α glyph",            "evidence": "RE/research/sjis_extensions.md#f080"},
    "\\uf0ae": {"name": "newline", "desc": "bullet / line break", "status": "confirmed"},
    "\\uf09d": {"name": "unk_f09d", "status": "unidentified"},
    "\\uf0f3": {"name": "unk_f0f3", "status": "unidentified"},
    "\\uf2a4": {"name": "unk_f2a4", "status": "unidentified"}
  }
  ```
- Modify: `tools/gxda/textcodec.py` — accept named tokens in JSON strings using the existing `@N@` convention of the game's own control codes? No — those collide with game control codes. Use double-brace tags: `{{alpha}}` → `\xF0\x80` on encode; `decode()` maps recognized codes back to `{{name}}` and unknown ones to raw `\xNN` escapes. Raw `\xF0\x80` escapes remain accepted (back-compat with current card.json).
- Modify: `tools/gxda/textcodec.py` validation — any `F0–F2` lead whose pair is absent from `sjis_ext.json` is a hard error listing the string and file (no more silent garbage; fixes `preprocessor.py` `errors='replace'`).
- Modify: `tools/preprocessor.py` — delegate `.sjis` bodies to `textcodec.encode` (import via `sys.path` insertion of `tools/`), keeping stdin→stdout shape.
- Modify: `card.json` occurrences opportunistically (`\xf0\xae` → `{{newline}}` etc.) — mechanical, verify-driven.

- [ ] **Step 1:** Implement + selftests for token round-trip and unknown-code rejection.
- [ ] **Step 2:** `make verify` (byte-identical: tokens compile to the same bytes).
- [ ] **Step 3:** Commit: `text: symbolic SJIS user-glyph tokens validated against sjis_ext.json`

---

## Phase 6 — Character-bound text into `characters.json`

### Task 6.1: Inventory character-owned strings

**Files:**
- Create: `RE/research/character_text.md`

Audit candidates (verify pointer tables/consumers in Ghidra before moving anything):

- `system_string.S` ~893–899: six character bio strings ("The ace of Slifer Red...", etc.) — likely indexed by character ID near the roster tables.
- `duelist_names.S`: JP strings duplicating `characters.json` `jp` values (遊城十代 etc.) — the JP blob also contains non-character strings (menu terms, 特殊召喚 etc.) that must stay.
- `system_string.S` ~900–908 attribute/type strings adjacent to bios (already covered by types work — cross-reference only).
- Deck/story descriptor rows referencing roster slugs (`format_decks.py` STORY_SLUGS coupling).

Deliverable: table of `string(s) → file:lines → consumer/address → proposed characters.json field`.

- [ ] **Step 1:** Research + write-up; get user sign-off on the field schema before migrating.
- [ ] **Step 2:** Commit: `docs: character-bound text inventory`

### Task 6.2: Extend `characters.json` schema and generators

Assuming Task 6.1 confirms bios (and optionally JP names):

**Files:**
- Modify: `src/data/characters.json` — add `"bio"` (EN) per character; optionally `"deck_name"`.
- Modify: `tools/format_characters.py` — emit `roster_en_bios.S` (labeled strings `char_bio_<slug>` + pointer table reproducing the original layout at its pinned offset).
- Modify: `src/asm/data/text/system_string.S` — replace hand-written bio strings with `.include` at the original position (same pattern as `roster_en_names.S` inclusion at line 635).
- Optional follow-up: `tools/format_duelist_names.py` generating the JP name portion of `duelist_names.S` from `jp` fields, keeping non-character strings hand-written below the generated block.

- [ ] **Step 1:** Schema change + generator + include swap.
- [ ] **Step 2:** `make verify`.
- [ ] **Step 3:** Commit: `characters: bios (and JP names) sourced from characters.json`

---

## Phase 7 — Final integration

### Task 7.1: Documentation and determinism sweep

- [ ] Rewrite the affected `AGENTS.md` sections: build flow (stamps, extracts), graphics workflow (ROM slicing + dev round-trip tools), types registry, text tokens, data policy pointer.
- [ ] Add `make check`: `check-tools` + regenerate-all-twice determinism assertion (`format_*` outputs hashed between runs).
- [ ] Full cold-build test: `make clean && make -j8 && make verify`.
- [ ] Fresh-clone simulation: confirm a checkout without committed icon/bin assets builds purely from `original.gba` + committed sources.
- [ ] Commit: `docs: update agent/build docs for new pipeline`

## Execution Order & Dependencies

```
0.1 → 1.1 → 1.2 → 1.3 → 2.1 → 2.2 (per-script) → 2.3
                                ↘ 3.1 → 3.2 → 3.3 → 4.1 → 4.2
5.1 → 5.2 (independent of 3/4; needs only 2.x)
6.1 → 6.2 (needs 2.x; 6.2 partially depends on 4.2's include pattern)
7.1 last
```

Phases 5 and 6 can proceed in parallel with 3→4 after Phase 2.

## Risks / Open Questions

- **GNU make version variance:** stamp idiom chosen over `&:` deliberately; verify `make -j` on the contributor's system before trusting Phase 1.
- **Icon region offsets** must be pinned correctly in Task 3.2 or identity breaks loudly (good — `cmp` catches it immediately).
- **Second type list** (`system_string.S:909-930`) cannot be registry-generated yet without knowing its consumer; left hand-written with a pointer comment.
- **Unknown SJIS codes** (`\xf0\x9d`, `\xf0\xf3`, `\xf2\xa4`) may turn out to be control codes rather than glyphs; Task 5.1 resolves before naming them.
- **card.json `ordinal` retention:** decks/shop/unions join on passcode→ordinal; if Task 3.3 moves ordinals fully to extracts, either keep `ordinal` in card.json (recommended) or make `cards.by_passcode()` merge extract data — decide at implementation time.

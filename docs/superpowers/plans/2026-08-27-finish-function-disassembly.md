# Finish Function Disassembly Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Finish the existing DP-related function replacements without overlapping ROM bytes, and locate `setDP` as an independently owned function.

**Architecture:** Treat each function source as the sole owner of an exact contiguous ROM range. Use `main.S` as the authoritative layout, Ghidra and the original ROM to establish boundaries and instruction semantics, and `make verify` after every layout-changing step to prove byte identity.

**Tech Stack:** ARM/Thumb GBA assembly, GNU ARM binutils, Ghidra, Python ROM/disassembly tooling, Make.

**Spec:** `AGENTS.md`, section `Assembly Functions`.

## Global Constraints

- The rebuilt ROM must remain byte-for-byte identical to `original.gba`.
- Every replaced byte range has exactly one source owner.
- RAM addresses are GBA memory addresses; ROM offsets in `.incbin` and range notes are file offsets unless explicitly marked as bus addresses.
- Literal pools and their placement are part of the function's ROM range.
- Use `make verify` as the rebuild and acceptance check.
- Do not edit generated or preprocessed assembly.

---

### Task 1: Inventory Existing Function Ownership

**Files:**
- Inspect: `src/asm/main.S`
- Inspect: `src/asm/func/calculateDP.S`
- Inspect: `src/asm/func/incrementDP.S`
- Inspect: `src/asm/func/decrementDP.S`
- Inspect: `src/asm/func/setDP.S`
- Inspect: `src/asm/const.inc`
- Record findings: nearby source comments and existing relevant RE notes

**Interfaces:**
- Consumes: current include order, original ROM offsets, and existing labels.
- Produces: a table of function start offsets, owned end offsets, current decode status, literal-pool locations, and overlap findings for Tasks 2-5.

- [ ] **Step 1: Calculate the ROM cursor before and after each existing include.**

  Use the `.incbin` offsets and lengths in `src/asm/main.S`; record offsets as file offsets and convert to bus addresses only when comparing with Ghidra.

- [ ] **Step 2: Compare each function source's emitted byte count with its assigned cursor range.**

  Account separately for instructions, `.ltorg` output, explicit `.byte`/`.word` data, and alignment.

- [ ] **Step 3: Identify the accidental `setDP` bytes.**

  Compare the raw suffix of `decrementDP.S` and the body of `setDP.S`. Treat the matching suffix as evidence of an ownership overlap, not as an independent second copy.

- [ ] **Step 4: Record only durable findings in source comments or existing relevant RE notes.**

  State which source currently owns the `setDP` bytes. Do not create a function inventory file for this small set of examples.

- [ ] **Step 5: Run `make verify`.**

  Expected: the current baseline either passes or reports an existing mismatch; preserve the result as the starting point for later tasks.

### Task 2: Establish and Document Function Boundaries

**Files:**
- Inspect: `RE/GX.gpr`, `RE/GX.rep`
- Inspect: `original.gba`

**Interfaces:**
- Consumes: Task 1's ownership table.
- Produces: confirmed start/end boundaries and mode/pool notes for each DP function.

- [ ] **Step 1: Open each candidate entry point in Ghidra and confirm ARM/Thumb mode.**

  Check callers, return instructions, branch targets, and literal references rather than relying only on prologue heuristics.

- [ ] **Step 2: Mark the first byte after each function.**

  The boundary must account for fall-through, branch targets, literal pools, padding, and any immediately following function. Do not use a source-file end or `.ltorg` position as a boundary without checking the ROM.

- [ ] **Step 3: Update the boundary comments with evidence.**

  For every boundary, record the relevant ROM file offset, GBA bus address where useful, and the reason the next byte is not part of the function.

- [ ] **Step 4: Run `make verify`.**

  Expected: no assembly changes, so the result matches Task 1.

### Task 3: Finish `calculateDP`

**Files:**
- Modify: `src/asm/func/calculateDP.S`
- Modify: `src/asm/main.S` only if its include/range boundary must be corrected
- Modify: `src/asm/const.inc` only for verified shared constants

**Interfaces:**
- Consumes: Task 2's confirmed range and Ghidra control-flow evidence.
- Produces: a semantically decoded `CalculateDP` replacement with any unavoidable raw bytes clearly marked and owned.

- [ ] **Step 1: Map every raw instruction sequence and literal reference to a Ghidra address.**

  Preserve instruction width and alignment while replacing `.byte` sequences. Decode only instructions whose mode and boundaries are confirmed.

- [ ] **Step 2: Replace confirmed instruction bytes with ARM/Thumb mnemonics.**

  Use descriptive local labels for internal branches and verified names from `const.inc` for shared RAM locations or limits. Keep unresolved data as raw directives with a short status comment.

- [ ] **Step 3: Place `.ltorg` at the original literal-pool position.**

  Verify that the assembled pool bytes and all literal addresses remain unchanged; do not allow the assembler to move the pool across the function boundary.

- [ ] **Step 4: Run `make verify`.**

  Expected: PASS with no byte differences.

- [ ] **Step 5: Update the function status and range evidence.**

  State which code and data are decoded and which bytes remain raw.

### Task 4: Finish `incrementDP` and `decrementDP`

**Files:**
- Modify: `src/asm/func/incrementDP.S`
- Modify: `src/asm/func/decrementDP.S`
- Modify: `src/asm/main.S` only if exact include ownership requires it
- Modify: `src/asm/const.inc` only for verified shared constants

**Interfaces:**
- Consumes: Task 2's boundaries and Task 1's overlap evidence.
- Produces: independently owned, semantically decoded DP helper ranges with `setDP` no longer hidden as unexplained trailing bytes.

- [ ] **Step 1: Confirm the calling convention and post-update callback for both helpers.**

  Verify argument and return registers, clamping/subtraction behavior, and the callback target against callers and ROM bytes.

- [ ] **Step 2: Decode remaining raw bytes in each helper.**

  Preserve any literal pool at its original position and use local labels instead of ambiguous global names.

- [ ] **Step 3: Mark the `setDP` overlap without changing ownership yet.**

  Leave the duplicate raw bytes in place for this task; Task 5 removes them only after the independent replacement is ready.

- [ ] **Step 4: Run `make verify`.**

  Expected: PASS after each helper change and again after the ownership split.

### Task 5: Locate and Re-home `setDP`

**Files:**
- Modify: `src/asm/func/setDP.S`
- Modify: `src/asm/func/decrementDP.S` or the preceding function source that currently owns its bytes
- Modify: `src/asm/main.S`

**Interfaces:**
- Consumes: Task 1's suffix match and Task 2's confirmed boundaries.
- Produces: an enabled `setDP.S` include at the original ROM location, with no duplicate or missing bytes.

- [ ] **Step 1: Search the original ROM immediately after the preceding function's confirmed body.**

  Compare the candidate bytes with `setDP.S`, including the prologue, literal references, callback call, epilogue, and any pool. Check both the end of `decrementDP.S` and the end of the function immediately preceding the commented include in `main.S`.

- [ ] **Step 2: Assign the exact `setDP` range to `setDP.S`.**

  Ensure its start is the ROM cursor where the original function begins and its end stops before the next function or data. Keep any function-owned `.ltorg` bytes in this file.

- [ ] **Step 3: Remove the duplicate raw copy from its former owner.**

  Replace the commented include with `.include "func/setDP.S"` using the repository's existing indentation style, and ensure the former owner now ends at its own confirmed boundary.

- [ ] **Step 4: Run `make verify`.**

  Expected: PASS and exactly one emitted copy of every `setDP` byte.

- [ ] **Step 5: Record the final ownership table.**

  Include the enabled include location, function label, file-offset range, bus-address range if useful, and literal-pool location.

### Task 6: Final Regression Review

**Files:**
- Inspect: `src/asm/main.S`
- Inspect: `src/asm/const.inc`
- Inspect: `src/asm/func/*.S`
- Inspect: `AGENTS.md`

**Interfaces:**
- Consumes: all completed function replacements from Tasks 1-5.
- Produces: verified documentation and a byte-identical rebuild.

- [ ] **Step 1: Check that every function include has one owner and one exact ROM range.**

- [ ] **Step 2: Check that all shared RAM constants are in `const.inc` and no verified ROM file offset is mislabeled as a RAM or bus address.**

- [ ] **Step 3: Check every `.ltorg` against the original pool location and owning function.**

- [ ] **Step 4: Run `make verify`.**

  Expected: PASS with `rebuilt.gba` byte-for-byte identical to `original.gba`.

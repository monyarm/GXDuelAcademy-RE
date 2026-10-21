# Near-miss matching (asmlift output within a few instructions)

Goal: turn the functions whose asmlift C compiles to within ~3 instructions of the original into
matching C. Hand edits come first, an automated search second. `make verify` is the gate, as
always.

## What the misses are (2026-10-20, 83 functions within 3 instructions)

| Kind | Count | Typical cause | Fix |
|---|---|---|---|
| Candidate shorter | 27 | asmlift guessed a callee's argument count too low, so the setup of r1/r2 is missing (e.g. `F_0800E830(a, 0, b)` called as `F_0800E830(a)`) | Systematic: `--proto` from `tools/lift.py`'s arity inference. **Done:** both tested samples match; full re-run in progress. |
| Compile error | 22 | Lifted while the RAM symbols were in the asmlift ELF without types, so the C uses `BaseMemoryAddr` / `UnkRam_X` undeclared | Systematic: untyped absolute symbols are now stripped, and asmlift declares them itself. Covered by the re-run. |
| Candidate longer | 12 | Extra moves, or a value recomputed instead of kept | By hand (recipes below) |
| Registers only | 11 | Register allocation differs; same instructions | By hand / permuter |
| Same length, other | 8 | Different instruction choice (`ldrb` vs `ldr`, `lsl/lsr` vs `and`) = wrong type or width | Types: fix the field/local type, usually in `include/structs` |
| Instruction order | 3 | Statement order / scheduling | By hand |

Lessons that are already systematic in `tools/lift.py`:
- asmlift tests candidates without our headers, so lift.py recompiles its printed C with them and
  counts identical output as a match (26 found that way).
- Header-declared names are dropped from asmlift's fitted `extern` lines (they would conflict).
- `--apply` compiles every file before swapping it in.
- The Makefile C rule uses `pipefail`. agbcc keeps emitting code after an error, and without
  pipefail a broken compile slipped through.

## Tools

- `python3 tools/lift.py --diff STEM [FILE.c]` compiles a C file the way the build does and shows
  a unified diff against the original's instructions (relocations folded in). This is the inner
  loop of manual work: copy `tmp/lift/STEM/out.c` to a scratch file, edit, re-diff.
- Once it matches: put it in `tmp/lift/STEM/out.c`, mark it `match` in `tmp/lift/results.json`
  (or re-run lift on it), then `--apply`. Apply compiles it again and refuses anything that
  doesn't match.
- `tmp/lift/near3_classes.json` lists the functions per kind. Regenerate it after each re-run
  (the classification snippet should become `tools/lift.py --classify` if it is needed again).

## Manual recipes for agbcc (gcc 2.95 Thumb) mismatches

1. **Register allocation**, tried in this order:
   - change the declaration order of locals;
   - split or merge a temporary (`x = a + b; f(x)` vs `f(a + b)`);
   - read a struct field once into a local, or re-read it;
   - `u32` vs `s32` vs `u16` locals, since narrow types add `lsl/lsr #16` and change lifetimes;
   - reuse one variable for two roles. Old gcc then allocates one register: a common sign that
     the original code reused a variable.
2. **Extra or missing moves:** usually a value kept vs recomputed. Pull the common subexpression
   into a local, or inline it. `p = &Block; p->f` vs `Block.f` changes whether the base address
   stays in a register.
3. **Wrong load width or sign:** the field's type is wrong. Fix it in `include/structs/*.h` (a
   bitfield unit or member type), not with a cast in the function. That fix then helps every
   function that reads the field.
4. **Branch layout:** `if/else` vs early `return`, the order of the condition, `while` vs `for` vs
   `do/while`, a `switch` vs an `if` chain. agbcc emits a jump table from 4+ dense cases.
5. **Arguments:** argument setup order follows the C argument order. A missing `mov` before a `bl`
   means a wrong prototype, so fix the arity in `proto.json` (the inference), not the call.
6. No inline asm and no `register ... asm("rN")` pinning as a matching trick, unless we agree on it
   case by case. It hides real structure.

## Automated search (needs your OK: external code)

- decomp-permuter (simonlindholm/decomp-permuter) randomly rewrites a C function and keeps the
  variants that score closer, scoring with objdump.
- It is compiler-agnostic: a `compile.sh` that runs our cpp + agbcc + as pipeline (the same one as
  `lift.py`'s `compile_c`) is all it needs.
- It would install into gitignored `tools/permuter/`, like agbcc and asmlift.
- `tools/lift.py --permute STEM` would set up `tmp/permute/STEM/` (`base.c` = out.c with the
  headers expanded, `target.o`, `compile.sh`) and run it with a time limit.
- Best for the "registers only" and "instruction order" kinds, where the right C is a reshuffle away.

## Order of work

1. Wait for the full re-run (prototypes + struct and I/O types), apply the matches, re-classify.
2. Hand-fix the type-shaped misses ("same length, other"), putting the fixes into `include/structs`.
   Then re-run lift on every function that touches those fields.
3. Hand-fix "candidate longer" and "instruction order" using the recipes, smallest first, a few at
   a time, with `make verify` after each batch.
4. Permuter (once approved) on what is left, "registers only" first.
5. Record anything systematic as a lift.py rule, and notable per-function findings here.

## Feedback into names and types

- Each manual match pins down a field width or signedness, or an argument count. Put those into
  the headers or prototypes so they help later lifts.
- New names (fields, functions) still go through the batch review.

## Progress (2026-10-21)

- `tools/lift.py --classify` replaces the classification snippet (`tmp/lift/near.json`, stays-asm
  files skipped).
- The 222 compile errors were stale lifts (undeclared `BaseMemoryAddr`/`UnkRam_*`); re-lifting them
  gave no new matches (9 more timeouts).
- Argument counts: the call-site count no longer overrides a real body (it gave e.g. `F_080F1D08`,
  which reads nothing, 3 parameters), and the body scan reads the preprocessed source (register
  `#define`s were invisible) and continues past early returns. 273 counts changed.
- Hardware names: `include/gba.h` uses constant-address macros and the lift targets use the numbers.
  agbcc then addresses `REG_BG0VOFS` as `REG_BG0HOFS + 2`, as the original does (`_F_080ED3A0`).
- Hand matches: `_F_080E6DE0` (void return), `_F_080DD860` (`extern s32 card_password_keys[]`),
  `_F_08026AC0` (u8 parameters, `a1 | (a2 << 8)` to a u16 parameter).
- Register-only misses where agbcc reuses the argument register for a loaded byte
  (`ldrb r0, [r0]; lsls r1, r0, #31`: `_F_0803B40C`, `_F_08032270`, `_F_0803209C`) did not yield to
  bitfield structs or a local; left for the permuter.
- Raw `.hword`s at branch-target labels (e.g. `movs r0, #1` after a pool) made asmlift decline
  186 functions ("branch target is not a code block"); 382 halfwords in 217 files were decoded into
  instructions (divided syntax, byte-checked). 3 declines remain.
- **Compiler:** pret's `old_agbcc` is the game's compiler. 89 of asmlift's existing outputs match
  only under it, among them most of the "instruction order"/"registers only" near misses (a literal
  load scheduled earlier, `ldrb r0, [r0]` reuse). The functions that matched only under `agbcc`
  were game functions that asmlift wrote with non-volatile I/O pointers (with `REG_*` they match
  under both) plus 4 sound-driver functions (`0x080F08E8..`), which really need `agbcc`. Default is
  now old_agbcc (Makefile, lift.py, decomp.yaml); `// compiler: agbcc` as the first line selects
  agbcc. lift.py's recheck tries both and `--apply` writes the marker.
- `_F_0808231C` matched by hand as two bitfield clears (`.b = 0; .c = 0` in a u32 4/8/8/12 unit).
- asmlift limits seen in the logs: no Thumb jump tables for agbcc (`mov pc, r0`, 53 functions,
  `--asm-data` does not help), stack-frame shapes it does not model (~370), and 128 parameter
  structs it gives up on ("union ... does not fit this compiler's 4-byte aggregate boundary").
- Bitfield clears: old gcc writes `x.f = 0` as an AND with a sign-extended mask (`0xFFFFF00F`,
  `movs #33; negs`), which asmlift renders as a plain `& 0xF00F` / `& 223`. Rewriting as a bitfield
  store matched `_F_0808231C`, `_F_08084440` (same body), `_F_0801C58C`, `_F_0801C5B0` and
  `_F_080A38AC`. The last one writes `RoomState + 0x154`, past the skeleton's 0xFC size: the
  RoomState header size is wrong (fix in the struct pass).
- More hand matches: bitfield clears at `UnkRam_020214E0 + 0x910` (`_F_0801C4C8`, `_F_0801C560`,
  `_F_0801C7E0`), the token-name lookups `_F_080DD954`/`_F_080DD97C` (`&token_names[rec[i - 1].f]`
  through a result variable), `_F_080B7064` (`(u8)(x >> 3)`), `_F_080A4B1C` (`SysState.unk_1DC`
  member, so the base is `SysState + 0x1DC` as the original computes it), `_F_08026B74` (u16
  parameter truncated at the call), `_F_08004548` (`s32 *p = &blue_box_set[1]` local),
  `_F_080D9908`/`_F_080D9920`, `_F_080E1F40` (void). `_F_080E1484` ends in two `bx lr`: a 2-byte stub
  is merged into it (mis-split).
- RoomState is 0x158 bytes: about 60 room functions address `RoomState + 0x140..0x155`, while the
  map code's `MapScreen` is `RoomState + 0x110`, so the two screens share one work area.
- The 128 "union ... does not fit" declines are pointer fields (e.g. `*(SysState + 0x1D8)`) to
  records whose first halfword is a u16 bitfield unit read with both `ldrb` and `ldrh`; typing those
  pointer fields in the struct headers is the fix.

## Progress (2026-10-22)

- Large functions (> 80 instructions) re-lifted against old_agbcc; 560 of them crashed because
  `tmp/preprocessed` was deleted mid-run and were redone: 1 new match from the large set, 3 from
  the split-off stubs.
- 5 more glued functions split out (labels after a pool/pad that nothing in the file references
  and that are not `bl` long-branch targets; `F_0805AEB0`'s pieces and `F_08065BDC` stay whole).
- `include/structs/CardEffectArgs.h`: the record the card-effect handlers get in r0 (asmlift
  declines these ~128 functions: "union ... does not fit this compiler's 4-byte aggregate
  boundary"). Hand matches with it: `_F_0803B2F4`, `_F_0803DC38`, `_F_0803DC04`, `_F_08045AEC`.
  The handlers are `(struct CardEffectArgs *, s32 a1)` and pass `a1` through to their condition
  check (`F_08032470(a0, a1)`), which is why a temp lands in r2.
- decomp-permuter wired in (`lift.py --permute`): the target is built without the trailing pad
  (otherwise every candidate is 100 points off); a batch runs over the 32 small near misses.
- More CardEffectArgs handlers by hand: `_F_0803E400` (early returns, `n`/`idx` locals: gcc reuses
  the register known to hold `n == 1` as the `& 1` mask), `_F_0804D030` (EffectContext+0x7C6 and
  PlayerDuelData+0x5656 as struct members, so base and offset load separately; both headers are
  too small: EffectContext is 4 bytes, PlayerDuelData 0x2AF4), and the empty handlers
  `_F_0803B7C4`/`_F_0803BE10` (`if (a0->unk_2 & 8) return 0; return 0;`, found via the permuter).
- Permuter matches, cleaned up by hand: `_F_080DE6C8` (`s32 v = p[8]`), `_F_080E7104`
  (`v = 1; return *(u16 *)&ScreenWork = v;`). Its outputs are hints for a natural spelling.

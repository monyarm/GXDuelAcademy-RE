---
name: agbcc-matching
description: Use when matching a GBA function to its original bytes with agbcc/old_agbcc. C rewrites for register swaps, loop strength reduction, CSE vs recompute, struct access patterns, type widths, declaration order, and permuter iteration. AGENTS.md "C Decompilation" section covers tool mechanics; this covers patterns.
---

# AGBCC Decompilation Patterns

**Also load the `gba-matching-decomp` skill** (vendored in `.claude/skills/gba-matching-decomp/`, MIT, FacundoMainere/gba-matching-decomp-skill; upstream commit in its `UPSTREAM` file) for its `reference/matching_tips.md` and `reference/STRATEGY.md`. Its pipeline, templates and tools are for a fresh project: in this repo, use `tools/lift.py`, the Makefile and AGENTS.md instead wherever the two differ.

**For card-effect functions and naming/struct work, load `gxda-card-effects`** (`.claude/skills/gxda-card-effects/SKILL.md`): it covers the card-text/args analysis loop, naming batches, struct/field regeneration, and lift/apply/cleanup hygiene.

agbcc (GCC 2.95 for ARM/GBA) is sensitive to variable types, declaration order, expression form, and loop structure. These patterns help match target codegen when asmlift's initial output or hand-translation scores poorly.

## 0. No Assembly Inside C

A C file has no `asm("...")` statement (not an empty one either) and no `register T x asm("rN")`. A function that matches only with these is not decompiled: it stays in `src/asm/func/`, with the best clean draft in `tmp/lift/best/`. The same goes for code that no programmer would write and that only moves registers (`do { return 0; } while (0)`, `new_var = !(x == y)`, arithmetic on a pointer's integer value where the struct field says the same): keep looking for the original's shape, or leave the function in assembly. `asm("Name")` after a declaration, which only gives a symbol another C name, is fine, but not with an offset (`asm("table + 4")`): give the thing at the offset its own label or field. Bytes behind a function are small functions nothing calls (`movs r0, #0; bx lr` is `s32 F_<ADDR>(void) { return 0; }`): write them as C too. `make check-tools` fails on instructions, bytes and pinned registers. Permuter and lever output with `asm("")`, `register` or `new_var` is a hint about register pressure, never the result.

## 1. Type Width: 32-bit vs 8/16-bit

**Rule:** Use `u32`/`s32` for local variables and loop counters. Narrow types (`u8`, `u16`) force sign/zero-extension on every use.

**Pattern: Narrow type (slow)**
```c
void process(u8 value) {
    u8 result = value & 31;  // ldrb (zero-extend); and; uxtb
    result += offset;
}
```
Generates 2 extra instructions per operation (zero-extend before, truncate after).

**Pattern: 32-bit type (fast)**
```c
void process(u8 value) {
    u32 result = value & 31;  // and only
    result += offset;
}
```
Reference: an1n-dya/kururin/docs/calibration.md shows palette function: 90 Thumb insns (u8/u16) → 45 insns (u32) = 50% fewer instructions. Exception: store narrow types in memory structures, cast locally on use.

## 2. Loop Shape: for vs while vs do-while

agbcc's loop optimization reorders blocks differently per form. Try variants:

**Pattern: for-loop**
```c
for (u32 i = 0; i < count; i++) {
    dst[i] = src[i];
}
```

**Pattern: while-loop**
```c
u32 i = 0;
while (i < count) {
    dst[i] = src[i];
    i++;
}
```

**Pattern: pointer walk (strength reduction)**
```c
u32 *d = dst, *s = src, *end = src + count;
while (s < end) {
    *d++ = *s++;
}
```
Register allocation and induction-variable form differ. Empirically 83–100% variance per form; try all three if distance > 10.

## 3. Declaration Order

agbcc assigns registers in declaration order. Reordering nearby declarations changes register allocation without changing semantics.

**Pattern: Original**
```c
u32 n = value;
u32 divisor = 10000;
s32 started = 0;
// allocates: n→r9, started→r8
```

**Pattern: Reordered**
```c
s32 started = 0;
u32 divisor = 10000;
u32 n = value;
// allocates: started→r3, different ordering
```

lift.py's `--levers` automatically swaps adjacent declaration pairs and scores them. See tools/gxda/levers.py::decl_order.

## 4. Variable Scope Splitting

A variable live across multiple call sites may steal a register needed elsewhere. Declare separate instances per scope block.

**Pattern: Shared variable (conflict)**
```c
struct Obj *ptr = ...; 
func1(ptr);  // allocates r2
// later block
func2(ptr);  // tries r3, register conflict
```
Scores 99.43% when target uses same register in both blocks.

**Pattern: Split variables (consistent)**
```c
{
    struct Obj *ptr = ...;
    func1(ptr);  // r2
}
{
    struct Obj *ptr = ...;
    func2(ptr);  // r2 again, consistent
}
```

## 5. CSE vs Recompute: The Write-Back Idiom

agbcc reuses computed values via CSE across blocks if the value stays live. Write a constant redundantly to keep it in a register.

**Pattern: Constant loses register**
```c
if (mplayInfo->ident == ID_NUMBER) {
    mplayInfo->status &= ~PAUSE;
    // ident loaded to r1 locally, not reused later
}
```
Scores 99.17%.

**Pattern: Write-back keeps register (SDK idiom)**
```c
if (mplayInfo->ident == ID_NUMBER) {
    mplayInfo->status &= ~PAUSE;
    mplayInfo->ident = ID_NUMBER;  // Redundant write keeps value live
    // CSE folds later uses to already-loaded register
}
```
Scores 100%. Reference: an1n-dya/kururin/docs/calibration.md.

## 6. Base + Offset Struct Access

For large struct offsets, agbcc splits `base + offset` into separate loads, then `add`.

**Pattern: Direct large offset**
```c
int val = block->field_at_0x5610;
// ldr r1, =Block
// ldr r2, =0x5610
// add r1, r2
// ldr r0, [r1]
```

**Pattern: Computed offset (may match better)**
```c
int *ptr = (int *)((u8 *)block + 0x5610);
int val = *ptr;
```
Or rewrite the struct to group fields. See AGENTS.md "Assembly Functions" on struct layout preservation.

## 6b. Local Masks, Statement Order, and Raw-Byte Overlays

- **Mask variables reproduce `neg` sequences.** `byte &= ~0xF` often folds to `movs #240`; writing `u32 mask = 0x0F; byte &= ~mask;` makes old_agbcc emit the `movs`/`negs`/`ands` sequence. In C89 declare the mask at the top of the block and assign it where the target materializes it. Assigning it *after* a call avoids pinning an extra callee-saved register across the call.
- **Statement order controls load scheduling.** Independent loads/constants are not always freely reordered the way you expect. Put the memory load before the constant assignment (`v = *p; mask = 30;`) when the target has `ldrb` before `movs`; reorder if the target schedules the constant first.
- **Branch polarity controls block layout.** `if (a == b) return 0; return 1;` and `if (a != b) return 1; return 0;` can produce different `beq`/`bne`/`bls`/`bhi` layouts and even duplicate shifts in the return path. Keep the order that matches the original condition structure.
- **Raw-byte overlay beats bitfield RMW.** Accessing a header bitfield (`State.unk_208_0 &= 7`) can emit extraction/read-modify-write shifts. If the original does a plain `ldrb`/`movs/negs/ands`/`strb`, use a small local overlay ending at that byte (`struct Overlay { u8 pad[0x208]; u8 field; };`) or an equivalent explicit scalar access, and keep the overlay named/commented only as a codegen shape.
- **Large offsets want overlay structs.** A local overlay member (`((struct Overlay *)&State)->field`) can reproduce old_agbcc's `ldr =State; ldr =offset; add` pool pair; folding the address through `(u8 *)&State + 0xNNN` often collapses to a different pooled constant. This applies to non-card RAM blocks such as `DuelState`, `SysState`, `TextState`, and `ScreenWork` too.
- **Reuse a constant via a local variable.** `INC << 16` folds to a separate literal (`0x9EC30000`), whereas loading `u32 inc = INC;` and using `inc << 16` can make old_agbcc reuse the loaded pool word with `lsl r1, r1, #16`. Check how early the compiler hoists the local load; declaration order still matters.
- **Trailing original padding:** If the C object is shorter only because the asm source had a trailing `.hword 0` before its literal pool, preserve it with `. = ALIGN(4);` after the C object in the linker fragment. A mid-function/trailing unreachable stub (e.g. `AskCardPositionDialogue`) is a function of its own in the same C file (`void F_<ADDR>(void) {}`).
- **Converting an anonymous function inside a `SORT_BY_NAME(tmp/obj/func/_F_<prefix>*.o)` run:** expand that glob line into explicit object entries in address order (C object lines `tmp/obj/c/...o(.rom)` for converted functions, remaining `tmp/obj/func/...o(.rom)` for asm), instead of leaving a glob that no longer matches only asm objects.

**Fast iteration tip:** compare a candidate C object directly against the existing target object (`objcopy -j .rom`, relocation records, and `objdump -D -j .rom -r`) before running the full link; this exposes register-allocation and pool-addend differences immediately. In the repo, `tools/lift.py --diff` remains the standard front door.

## 6c. Bitfields: Declared Type, and Fields That Cross a Storage Unit

old_agbcc computes a bitfield in the machine mode of its **declared type**, and packs a field across a halfword or word boundary. Both show in the asm, so a wrong header blocks every function that reads the field, whatever the C looks like.

- **Wrong declared type.** Only the destination register of an `and` differs, and no cast, lever or permuter run fixes it. `DuelCard.zone` was `u32 zone:8`; the original is `u16 zone:8`. Sign: `and rMASK, rVALUE; lsl #16; lsr #23` right after `ldr; lsl #12; lsr #24`.
- **A value read again although it is known.** After `switch (step)`, `step -= 2` in `case 2:` recomputes `lsr r0, r2, #24; sub #2; lsl #16; lsr #16` instead of folding to a constant: the field is `u16`, not `u32` (`EffectContext.select_target_step`, a `u16 x:8` that crosses a halfword). With the right type `if (step == 0)` turns into a masked compare (`mov #255; lsl #10; and`), where the original shifts the field out: it was a `switch` with a `default:` case (or a local `s16 step`). The reverse, `movs #255; lsl #2; and; cmp` on a halfword field, is a plain `if (field)` on a `u16` field.
- **One field written as two halves.** `ldrb [27]; lsr #7` and `ldrb [28]; and #63; lsl #1; orr` is a single 7-bit field that starts at bit 7 of byte 27, not a `_lo:1` and a `_hi:6` field: `Duelist.hand_count`.
- **Hand masks over a whole word.** `ldr; and #(0x3F << 13); cmp` is a plain compare of a crossing field: `u16 event:6` in `CardEffectArgs`. Replace the mask macro with the field.
- **Declare such a field once, with `__attribute__((packed))`:**
  ```c
  u16 zone:8 __attribute__((packed));
  u32 hand_count:7 __attribute__((packed));
  ```
  old_agbcc needs no attribute, but modern gcc writes our struct offsets (`tools/gxda/structs.py`) and would move the field to the next storage unit. That shifts every later offset and breaks the ROM.
- **Check after such a change:** `sizeof` and the offsets in `tmp/generated/struct_offsets/<Struct>.inc` stay the same, then `make -j4 verify`. The `.inc` equate of a crossing field sits at the start of its storage unit, so an asm literal may need the name of the next field instead.
- **Test cheaply first** with a local overlay struct in the candidate C, before editing the shared header.
- **When stuck on one register**, dump RTL (`old_agbcc x.i -O2 -mthumb-interwork -da`) and compare modes (QI/HI/SI) before trying more rewrites.

## 6c-2. Enum-Typed Fields: Give the Field Its Real Type

A field that holds enum values is declared with the enum (`enum Phase phase:3;`), not as `u8`/`u32` with an `/* enum Phase */` comment. An enum is int-sized by default, so the declared type rule of 6c applies to it as well:

- **Field that matched as `u32 x:N`:** the plain enum type usually compiles the same (`DuelCard.attribute`, `CardStats.race`, `RelatedCards.kind`).
- **Field that matched as `u8`:** put `__attribute__((packed))` on the enum itself, after its closing brace. old_agbcc and the modern gcc that writes the struct offsets then both make it one byte:
  ```c
  enum Phase
  {
      PHASE_DRAW = 0,
      ...
  } __attribute__((packed));

  enum Phase phase:3;
  ```
  Without it, `phase == PHASE_STANDBY` became `lsl #27; lsr #29; cmp #1` instead of the original's `mov #28; and; cmp #4`. `packed` on the field instead of the enum does not help.
- **Field wider than 8 bits that matched as `u16`:** the packed enum has to be two bytes, which takes a member above 255 (`ROOM_TWO_BYTES = 0xFFF`, for `enum Room room:12`; `TWO_BYTES` in `tools/format_enums.py`). `__attribute__((mode(HI)))` on the enum itself is ignored, but it works on a typedef, see next. A `u16` field of 8 bits or fewer does with the one-byte enum, even across a halfword (`CardEffectArgs.event`).
- **The enum in the width the original computes in (try this first where the plain enum fails):** `typedef enum Zone Zone16 __attribute__((mode(HI)));` (`Zone8` with `mode(QI)`, `Zone32` with `mode(SI)` for a `u32` parameter, result or local that the plain enum would mask), next to the enum. It behaves exactly like `u16`/`u8` in fields, bitfields, parameters and returns, and other fields of the enum are not touched. The generated enums have both forms (`gxda.cdata.sized_types`). It typed `CurrentStats.race` and `SaveDay.period`, which no other form did.
- **A full `u8` member:** pack the enum and declare the member without a width (`enum Attribute attribute;` in `TokenRecord`, `EffectContext.handler_step`). `enum X : u8` is C++11/C23, which old_agbcc does not know. A `:8` on a plain, 4-byte enum compiles the same, but only hides that the enum has the wrong size.
- **A `switch` over an enum compares unsigned** (`bls`/`bcc`). Where the original has `ble`/`blt`, cast in the `switch`: `switch ((s32)card.race)`.
- **The enum must be defined above the struct**, or old_agbcc says "field has incomplete type". Include the generated header (`card_types.h`, `card_ids.h`, `rooms.h`) where the enum lives there.
- **Packing changes every field of that enum**, so check them all; the C of the `u32` fields stayed the same for `Type` and `Attribute`. The modern gcc gives a bitfield of a packed enum a one-byte storage unit; `gxda.structs` counts it within the unit of the fields before it, so the `_SHIFT`/`_MASK` equates keep their values. It also passes `-fno-short-enums`, since that gcc would otherwise make every enum small.
- **Check:** compile every C file that reads the field with the old and the new header and compare the assembly, compare `tmp/generated/struct_offsets/<Struct>.inc`, then run `make verify`. Keep the integer type, with the reason in a comment, only when these variants have been tried and fail.

## 6d. Statement Shapes That Decide the Match

- **Early returns.** A shift repeated although its result is still in a register (`lsr r1, r2, #24` twice) means separate `if (...) return 0;` statements, not one `&&` chain.
- **Two return blocks.** `beq` to a late `movs r0, #1` with `movs r0, #0` first means `if (a != b) return 0; return 1;`.
- **`x == 5 || x == 10`** folds into another form. `cmp #5; beq; cmp #10; bne` is a `switch` with two cases.
- **`bgt`/`blt` on an extracted field** means a signed `switch` value: cast it to `s32`. The reverse, `bhi`/`bls` on a bitfield, wants a `(u32)` cast, because the field promotes to `int`.
- **`neg; orr; lsr #31`** is `return x != 0` on a narrow local (`u8 count = field; return count != 0;`).

## 6e. Card-Effect Shapes (old_agbcc)

`python3 tools/lift.py --loop --only STEM --phases idioms,levers` applies most of these by itself; try it before writing C by hand.

- **Start from fields, not from a draft's shifts.** Address arithmetic in a draft almost never matches, whatever the statement shape. The field access (`LOCATION_CARD(target).zone`) usually does.
- **Unsigned comparisons of bitfields.** A bitfield promotes to `int`, so `hand_count > 7` gives `bgt`; `bhi`/`bls` in the target means `> 7u`, or a `(u32)` cast when the other side is not a constant.
- **`args->target` in a local:** `u16 target` gives `lsl #16; lsr #23` for the slot; `u8` does not. For a location kept in a `u8`, bit 7 is `location >> 7` (`LOCATION_U8_PLAYER`), not the masked `LOCATION_PLAYER`.
- **Zone and player tested together:** `zone == ((args->player << 7) & 0x80)`, mask included.
- **`DUEL_FIELD->select.x`** gives two pool words (base, large offset); `TargetSelect.x` gives one.
- **A flag that never changes** (`s32 has_space = 1;` at the top) explains `movs r0,#1; cmp r0,#0`.
- **Return shape:** `if (a && b) return 1; return 0;` and inverted guards lay out differently; two identical `return` statements can stay separate; leave out the final `return` when the original falls off the end.
- **Case order does not matter** for the comparison tree a `switch` compiles to; the bodies follow source order.
- **Registers off by one throughout** (r1/r2 swapped with r2/r3) often mean a missing parameter that is passed on: `EffectX(args, target)` calling `EffectY(args, target)`.
- **Code after the last `bx`** (`movs r0,#0; bx lr`) is a second function in the same source file, not part of the first.

- **Step functions** (`switch (EffectContext.select_target_step)`): when the shared `step++` tail sits in the first case and later cases jump back to it, the cases end in `return 0;`, not `break;`. Usually all of them do; if not, try the combinations.
- **Argument 1 set before argument 0** (`adds r1, r4; adds r0, r5`) and `lsl #16; lsr #16` on the result: the callee has a prototype that returns `u16` (`u16 CanTargetX(struct CardEffectArgs *args, u16 target);`). Declare it so instead of casting the call.
- **Loops over `TargetSelect.field[player][i]`:** `mul` by 11 inside the inner loop against a walking pointer is the choice between `TargetSelect.field` and `DUEL_FIELD->select.field`; try both, also when only the registers of the loop differ.
- **Locals taken out of one packed halfword:** the type of each local counts (`u32 at`, `u8 player`, `u8 zone`, `s32 slot`, `u16 side`). Try the combinations before anything else when a mask lands in another register.
- **`sub r1, r4, #1` for two cases** (`cmp #0; blt; cmp #2; bgt`): `case 1: case 2:` with `choice - 1`, and the bodies in source order.

## 6f. Inline Accessors, and Other Shapes Found Late (old_agbcc)

- **The original reads some arrays through `static inline` functions.** `static inline struct X *GetX(u32 i) { return &Block.array[i]; }`, used for every access in the body, is what gives these loop shapes, which no macro or pointer variable reproduces:
  - the byte offset (`i * sizeof`) counts up in its own register, and the symbol's address is loaded *inside* the loop and added (`ldr r0, =sym; add r4, r5, r0`);
  - code after the loop derives other addresses from the register the loop left (`sub r4, #40`);
  - the address is computed again for every access instead of being kept.
  Examples: `GetWinLetter`/`GetWinEffect` (`structs/SpecialWin.h`), `loadDestinyBoardWin.c`. Try this first when a loop differs in giv/strength reduction.
- **`s32 done` declared before the screen pointer** (`s32 done = 0; struct S *s = ...; ... done = 1; return done;`) gives a zero that is spilled at `[sp]` and reused by the function's other zeros (`prepareExamChoices.c`).
- **A masked 4-bit field** (`and #15; cmp`) is `if (x == A) ... else if (x == B)`; `lsl #28; lsr #28; cmp` is a `switch`.
- **`ldrh; lsr #8`** is a shift of a `u16` (`HIGH_BYTE`), not a `u16 x:8` bitfield, which gives `ldrb`.
- **A second pointer variable** for a second address (`u16 *top = A + n; ... bottom = B + n;`) differs from reusing the first one.
- **`u16 width = size, height = size >> 16; u32 x = (40 - width) / 2u;`**: narrow inputs with a wide result give `lsr #1` without the 16-bit extension.
- **A pointer to the loop's bound** (`u16 *count = &s->count;` declared before the other pointer) fixes the order in which addresses are set up.
- **Loop variable raised in the middle of the body** (`for (i = 0; i < n;) { ...; i++; ... }`) when the target increments it before the last inner loop.
- **Constants loaded up front and never used otherwise** come from statements cse folded away.
- **`>> 1` and `/ 2`** differ for signed values.

## 6g. Before Permuting: Field Types, Then Spelling Swaps

A near miss is more often a wrong header or a different spelling of the same access than an allocator puzzle. In order:

1. **The declared type of each bitfield it reads.** The original mixes `u8`, `u16` and `u32` bitfields in one struct, and the type decides the code of every reader. Signs of a wrong one: the same `lsl; lsr` (or `ldrh`) repeated although its result is still in a register, `add rX, mask, #0; and rX, val` where yours has `and rX, rMASK`, a constant shared that the target loads twice, or a matched function that needs a forced `(u8)`/`(u16)`/`(s32)` cast on a bitfield. A type that changes only one matched function is still a candidate: that function may have been matched with a compensating local (`EffectMokeyMokeyKing` had a `u8 location` that is really a `u32`). A field that then crosses its unit needs `__attribute__((packed))`.
2. **The spelling of the access.** Same meaning, other code: `DUEL_FIELD->select.field` and `TargetSelect.field` (two pool words or one, and another load order), `LOCATION_CARD(x)` and `LOCATION_U8_CARD(x)` (also with a `u8` local), `Duelist[p].pile[i]` read again and a `u8 location` kept, `i < 5` and `i <= 4`, `OPPONENT(p)` and `1 - p`.
3. **The type of a local**: `u8`/`u16`/`u32`/`s32`, one at a time. A local may also be declared outside a loop instead of inside, or one counter used by two loops.
4. **The exits of a `switch`**: `break` in some cases and `return 0` in others. A state read with `lsl; lsr` in front of a plain test is a `switch` as well, not an `if`.
5. **`p = &Block.member[0]` in a local** where the target adds the index to the base in the other order.

Steps 2 to 4 are mechanical, so try them all by script (every occurrence alone and all together, three best kept, a few rounds) before the permuter; that solved in minutes what the permuter had not.

## 6h. Shapes Found While Matching by Hand (old_agbcc)

**Values and types**
- A local's width can fix a register swap by itself (`u16 flags = ...` instead of `u32`). Declaration order fixes the order in which initializers are scheduled.
- `u8 target; u8 slot = target >> 8` keeps a zero slot in a register; the original really has it.
- `u16 location = target;` as a second copy after `if (target == LOCATION_NONE) return 0;` explains a repeated `lsl #16; lsr #16`.
- `s32 Random(void)` in the prototype gives `__modsi3`, `u32` gives `__umodsi3`. A `u32` return type in a local prototype drops the narrowing after the call.
- `x > N - 1u` and `x >= N` differ, as do `(x + 16) / 16` and `x >> 4` on a `u16`.
- `movs #2; negs; ands` is a bitfield being cleared, not a mask in the source.

**Accessors and macros**
- A loop that never matches often reads its array through an accessor: `static inline u32 GetHandCard(player, i)`. The same goes for places: `static inline u16 *Cell(u32 x, u16 y)` for a cell of a screen map; the parameter's width decides where the shifts go.
- `do { ... } while (0)` around a test or a statement changes the block layout: the original was a macro. The permuter finds this as an odd rewrite; put the macro back instead of keeping the rewrite.
- `OtherPlayer()` as a `u16` inline gives `eor`.

**Loops**
- `for (i = 0; i < N; i++) array[i] = x;` is reversed into a count down to 0 by the compiler. Writing the count down in the source gives other code.
- A value built in two statements (`left = i * 32 - out; left += 568;`) stops strength reduction.

**Branches and returns**
- `switch` with one case instead of `if (x == CARD)` in a search through a pile.
- `if (!X) return 0;` as its own guard and `&&` put the return block in different places.
- `if (bad) error = 1; else { ...; return 1; ... } return 0;`, with one shared `return 0` at the end, explains an inline `movs r0, #1; b` in the middle of the function.
- Identical tails (`...; return;` in each branch) are merged by the compiler; for a `switch` the special cases come first and `default` last.
- A range test compiled to two comparisons is `switch (x) { case 2: case 3: case 4: }`.

**Leftovers**
- Unreachable code behind a function is a function nothing calls: disassemble its bytes and write it as C in the same file.
- A local struct over a RAM block is often only a codegen shape. Check whether the shared header can take the same field types before keeping it, and look at the assembly that uses its `_MASK`/`_SHIFT` names.

## 6i. More Shapes That Matched

- **A value read as `x << n >> n` before a compare** is a bitfield copied to a local first (`enum DuelOverlay overlay = DuelState.overlay; if (overlay == ...)`) or a `switch (field)`.
- **The declared type of a one-bit field decides that form too**: `DuelSettings.chooses_order` had to be `u32 ...:1`, not `u8`.
- **Two registers swapped between a pointer and a counter over several like loops**: the loops were one macro with a `do { ... } while (0)` body (`LIST_TIMED_DUELS` in `eventDeckPoolScreen.c`). It has to be used for all of them; around a single statement it is a permuter hack.
- **A subtraction that keeps both operands' registers** (`ldrsh r1; movs r0, #10; sub r4, r0, r1`): the result goes into a local the function already uses for something else (the loop counter).
- **An element used twice whose address is computed once**: a pointer to it (`struct Sprite **sprite = &list[i];`), not the element in a local.
- **`>> 1` against `/ 2`** differ for signed values: a missing `lsr #31; add` means the shift.
- **`cmp #1; bcs`** for `x < 1` on a `u32` needs the 1 in a local (`u32 least = 1`).
- **`i < sizeof x`** makes the loop unsigned, so it is not turned into a count-down: `(s32)sizeof x`.
- **Two scratch registers swapped around one field test** (`r2`/`r3`, everything else equal): the original tested through a function of its own that returns the comparison (`static inline s32 IsOutsideStandbyPhase(void) { return DUEL_FIELD->select.phase != PHASE_STANDBY; }`). The negated comparison matters: `!IsStandbyPhase()` or the constant as a parameter gives other code. A permuter result with `new_var = !(x == K); if (new_var)` is this.
- **A one-bit field tested through a `u16` local** (`u16 in_defense = card.defense_position; if (in_defense)`) keeps the shift pair that a direct test folds away.
- **A macro whose parameter has the name of a field** (`#define REMOVE(location) ... args->location`) replaces the field too: name the parameter differently.

## 6j. Loops and Searches (the AI's functions)

- **A test in a loop is copied to its end** when it is the first thing in the body (`if (!Next(&x)) break;`). If the target keeps it on top and ends in `movs r0, #1; cmp r0, #0`, the source was a flag that never changes on that path: `s32 searching = 1; do { switch (Next(&x)) { case 0: searching = 0; break; default: ...; break; } } while (searching);` (SimulateAiAttacks).
- **An increment that is not shared between cases** (`ldrb; add; strb; b` written out each time) means `return 0;` at the end of each case; with `break;` the copies are merged.
- **A constant loaded inside a loop, not hoisted out:** a `switch` with one case on the value, not an `if`.
- **`u16` list entries reloaded in a loop that calls functions:** the list is declared without `const`.
- **`bhi`/`bls` on a loop counter that is signed elsewhere:** the bound is `ARRAY_SIZE(list)`, which is unsigned. A counter of a list and a counter of the players in the same register are one `s32 i`.
- **A copy before a compare** (`adds r0, r2, #0; cmp r0, #255`) or a value passed on without `lsl; lsr`: the value went through a `static inline` reader (`static inline u32 IsFaceUp(s32 location)`).
- **`movs r1, #0; cmp; ble; movs r1, #1; adds r7, r1, #0`** is a `static inline s32` that returns `Count(x) > 0`.
- **`movs r0, #255; ands` before an `orr` with a big constant:** two statements, `trigger = location & 0xFF; trigger |= EFFECT_TRIGGER(...);`.
- **A field read before a jump table and used only in its `default`:** a local assigned before the `switch` that nothing else reads.
- **`roll == roll / 4 * 4`** is not the same code as `roll % 4 == 0` (which becomes `& 3`).
- **Two copies of a location** (`ldrb r4; adds r2, r4, #0; adds r0, r2, #0; ands`), with the table's base loaded before it: the location is assigned inside the lookup, `LOCATION_CARD((u8)(location = AiState.action_location))`, with a `u16 location`. With no assignment, a value written directly inside `LOCATION_CARD(...)` gives `ands r0, r1; lsl #24; lsr #31` for the player.
- **`at >> 7` worked out again at each use** instead of kept in a register: the variable's address is taken, as by a `static inline void GetFieldCard(s32 i, u32 *at)`.
- **An argument copied before the constant one** (`adds r1, r4, #0; movs r0, #1`): it is narrower than the parameter, through a cast, a `u8` getter or a narrow prototype.
- **Addresses in the wrong registers all over a search loop** (`mov ip`/`mov r8` swapped with a low register): try the project's macro for that search first (`SWITCH_LOCATIONS_IN_PILE`), with a second `return` inside the enclosing `if`. If then everything is off by one register, a second parameter is passed on to the condition (the summon-from-hand effects).
- **The table's address loaded before the card's number**: the table in a pointer local, the number in an `s32` local, the index `table[(u16)card]` (CanTargetSpellPurification).
- **A constant 1 kept in a high register over a loop** is a flag in a local set inside the outer loop (EffectOceanDragonLordNeoDaedalus).
- **A comparison's result computed and then tested** (`IsOutsideStandbyPhase()`): look for an inline predicate in the struct's header before trying anything else.
- **Only the scratch register of a reload differs** (`mov r3, sl` for `mov r0, sl`): the compiler takes them in turn, so the cause is further up. A local pointer to a table the function reads twice (`const u16 *ids = card_number_to_id;` at the top) settled it in TryActivateResponseCard.
- Two copies of a function can declare the same callee with different result widths, so check the prototype per file before sharing the body in a macro. A body of one call is not worth a macro at all.

## 6k. Loops and Register Priority: Ask the Compiler

- **An index that stays an index.** When the target computes `base + i` anew in every round (`adds r0, r2, r3; adds r0, r0, r6; ldrb`) and the draft walks a pointer, group the address by hand: `*(picture + i * 8 + j)` instead of `picture[i * 8 + j]`. The part without `j` is then a register set inside the loop, and the loop pass no longer sees an induction variable. The reverse turns a kept index into a pointer.
- **What the loop pass decided** is in its dump (`old_agbcc x.i -O2 -mthumb-interwork -dL`, file `x.i.loop`): `giv at N reduced`, `not worth while, A vs B`, `Can reverse loop`, `moved to N` (hoisted), `not desirable` (left inside).
- **Two registers swapped everywhere** means two variables whose priorities are close. The order is in the first line of the `-dg` dump (`regs to allocate`), the numbers in the `-dl` dump: priority = floor(log2(refs)) * refs / live length. One reference or one instruction more in the live range of either tips it: `x = width * 4; left -= x;` instead of `left -= width * 4;`, the pointer set in two steps (`piece = pieces; piece += count - 1;`), the declaration moved.
- **Two loops with the same body** need not be spelled the same: vary the second alone.
- **`WIDTH >> 3 - 9`** is a shift by a negative number: `movs r4, #6; neg r4, r4; asr r1, r4` with a constant in r1.

## 6l. Constants the Compiler Did Not Fold

- **A constant kept in a register or on the stack and multiplied again in every round** (`movs r7,#1; str [sp,#8]` before the loop, `*48` inside) is arithmetic on locals set once before the loop: `s32 width = 10, round_up = 1; ... from += TILES((width - 8 + round_up) / 2);`. Constant propagation runs a fixed number of rounds, so the chain must be long enough: one variable folds away completely, two in sequence leave the last value unfolded.
- **A second loop over the same data wants its own counter** (`j` for the 256 colors) when a register of the first loop's counter is off by one name everywhere.
- **`and` with the small mask loaded first** (`movs r0,#3; ands r0,r3`) is the narrow read `(u8)b & 3`; with the other operand copied first it is the `u16` or `u32` one.
- **Rank forms by opcodes before registers** (`tmp/lift/s/ops.py`'s idea: diff with register names removed) while the shape is still wrong: the register count jumps around, the opcode count falls steadily.

## 6m. Hoisted Constants and Addresses, Stack Slots

- **A block's address kept in one register over a whole `switch`** (`ldr r0,=RoomState; mov r9,r0` before it): the compiler only reuses a load from a block without a call before it. The source then has two separate calls (`if (x) card = F(A); else card = F(B);`), which are joined later, not one call with a ternary argument.
- **`position + 40`, `position + 72` computed before a loop and kept on the stack** although only later code uses them: the source sets position variables (`left = 64; top = 8;`) once and writes everything as `left + k`, `top + k * 8`, base first.
- **Which of such offsets are computed before the loop, and in which order,** follows a budget: every value moved out of a loop makes the next one less likely. Compare the order in the target with the forms `base + row * 8`, `row * 8 + base` and a base in a local (`s32 to_y = y; ... = to_y + row * 8;`).
- **A constant loaded into a high register just before a loop** (`movs r1,#80; mov r8,r1`) is a narrow local, `s16 to_x = left + 16;`, plus the column.
- **Stack slots of such values are numbered in the order of a hash table** whose size follows from the number of instructions before optimization. Slots in another order with otherwise equal code mean that the source has more (or fewer) statements or narrowings than the draft.
- **Counters of different `case`s in different registers** are separate variables.
- **`adds r5,r3,#0` right after a flag is tested**: the flag's local is 32 bits wide (`s32 is_child`), not `u8`.
- **The pointer's address loaded before the condition** of `object->field = condition ? a : b;`: a block-local pointer (`struct ObjAnime *box = SETUP_BOX;`), then the assignment.

## 6n. Load Width, Folded Addresses and Hoisting (old_agbcc)

- **A byte-sized field read with `ldr`, not `ldrb`.** The load width follows the outermost object of the expression. `Block.items[0].field` reads the narrowest unit; `item->field` with `struct Item *item = &Block.items[0];`, where the struct is 4 bytes, reads the whole word (`RunListNameDrawing`). The header is right, the pointer is missing.
- **`adds r4, r0, #0; adds r4, #10` where ours loads a second pool word.** `cse` folds `(x + CONST) + 10` as long as `x` is still alive. Build the address in one variable (`u32 at = column * 14 + row; at += (u32)BG_MAP_CELL(...);`, or `cell = (u16 *)BG_MAP(3); cell += 4 * BG_MAP_WIDTH;`) and the sum stays separate (`DrawPuzzlePlateNumber`, `DrawChosenMarks`). `entry = (u16 *)&OAM; entry += i * 4;` gives `adds`, where `&OAM[i]` in a loop becomes a stepped pointer (`HideOamEntriesInTileRange`).
- **A base address loaded anew although an earlier one is near.** The block has two jumps to it. `if (a) { if (b != 1 && b != 3) off; else work; } else off;` keeps a second copy of `off` between them until the end, where the copies are merged; `if (a && (b == 1 || b == 3)) work; else off;` does not.
- **The same registers in two twin halves** (`list` in r6, `entry` in r1 both times): the variables are declared once for the function, not per block.
- **Hoisted constants in the wrong order.** The loop pass hoists a constant pair in its first round only if the loop is short enough, in the second round behind the others otherwise. `while (field < limit)` reads the field in the loop too, which raises the limit; `for (n = field; ...)` does not.
- **A constant shared wrongly after the loop pass** (`cse2`) has the wrong machine mode: `(u8)(...)` computes in QI and shares the `1` of a 1-bit store, a plain assignment to a `u16` bitfield does not.
- **Compare with the registers ignored first**, then count register differences; near ties in register choice come from the number of uses and the length of life of a variable.

- **Two saved registers swapped (r8/r9), everything else equal:** the allocator orders by `floor(log2(refs)) * refs / life`, so a
  few instructions of live length decide it. Instructions that vanish later still count. Two natural sources of them:
  - an accessor: `static inline s32 CardIdAt(s32 location)` instead of `card_number_to_id[LOCATION_CARD(location).card]`
    (`matchFusionMaterial.c`);
  - a constant kept in a local and used after a loop: `u16 blinking = 1; ... SetLayerBlinking(index, blinking);`
    (`eventNpcImmediate.c`).
- **`lsr #12` instead of `lsr #28`** for the top bits of a `u16`: `(angle & 0xF000) >> 12` into an `s16`
  (`setOamMatrixPacked.c`).
- **An OAM attribute built before the tile:** the order inside the `|` chain is the order of hoisting; `OBJ_TILE(...)` puts the
  constant first, `priority << 10 | OBJ_TILE(0, 0, 1)` the variable (`drawChosenColumnBox.c`).

## 6o. Loops Whose Addresses Leave Them, or Not

Compare the target with `old_agbcc x.i -O2 -mthumb-interwork -dL` (`x.i.loop`: "moved to" / "not desirable" for each constant, with the loop's size) and with the allocation order (references times loop depth over live length).

- **The loop is bigger than its output.** Our draft turns `field[player][i]` into a running pointer, or moves the block's address out of the loop; the target computes `player * 11 + i` each time. The original loop held more code: an unused local read from the card (`s32 face_up = LOCATION_CARD(location).face_up;`, `RefreshMonsterAttackFlags`) counts for the loop pass and leaves no instruction.
- **An arm written twice.** Two identical arms (`if (a) { if (b) X else Y } else Y`) are merged after registers are assigned, but each counts as a use: an address used in both gets a better register than the drafts with `if (a && b) X else Y`.
- **A counter spilled to the stack** although ours has a register: another loop of the function counts with a different variable than in our draft (`UpdateAiBestMonsters` counts its first loop with `player`).
- **Two equal tests in a row** (`if (!x) { a = 0; } if (!x) continue;`) are joined by jump threading and the first body disappears. The original spelled them differently, e.g. `(u8)x` of a `u16`.
- **The mask constant loaded after the value** (`ldr r0; lsr r0; movs r3, #128; and r0, r3`): the field was read into a `u16` local first (`u16 zone = card.zone; LOCATION_PLAYER(zone)`).
- **A block's field address copied before a loop, not computed in it**: the counter is written through a `static inline void SetCount(u8 count)` (`RunStandbyPhase`).
- **Only two registers swapped, all instructions equal**: a cast needed on several reads of one field means the field's declared type is wrong (`Duelist.power_bond_count` as `u16` made `RunEndPhase` and `EffectPowerBond` match).
- **A constant compared in a loop but loaded inside it**: `switch (id) { case CARD_X: ... }`, not `if (id == CARD_X)`.

## 6p. Very Large Functions, and Which Type a Location Has

From the functions of 1,000 to 10,000 instructions (`CountEffectCandidates`, `GetCurrentStats`, `ProcessCardActions`, `CalculateBattle`).

**Order of work.** Get the shape right first (registers ignored), from the top down; most later register rotations disappear with the earlier differences. In a function that is one big `switch`, score each case alone against its stretch of the target, then assemble. When only two high registers are swapped everywhere, one case holds an extra or missing reference to the variable: put cases of a matching text back one at a time.

**The type of a location decides the shifts.**

| target | source |
|---|---|
| `lsr rN, #7` for the player | `u8 location` + `LOCATION_U8_CARD`, or `u32 location` + `LOCATION_CARD` |
| `lsl #24; lsr #31` | `u8 location` + `LOCATION_CARD` |
| `and #128; lsl #16; lsr #23` | `u16 location` |
| `asr #7` | `s32 location` |
| fresh byte-wide `movs #127`, `movs #128` for a location read from a struct | the struct field is `u16 x:8` |
| argument passed without `lsl #24; lsr #24` | the callee's prototype has `s32`/`u32` (`Attribute32`), not a byte or a plain enum |

**Tables in loops.**
- A table address loaded inside the loop instead of before it: the index is computed first, `u16 number = LOCATION_CARD(location).card;`, then `card_stats[number]`.
- A search for one card as a one-case `switch` keeps the constant inside the loop; an `if (x == CARD_A)` lets it be hoisted.
- A ROM table read again after each store is declared without `const`.
- The loop pass hoists a constant of life 2 only while the loop has at most 104 insns, and each hoist lowers that limit by 3.

**Inline getters** (`static inline`) change what cse and gcse see. Worth trying when registers differ and nothing else does: one that returns the enum (`enum Type TypeOf(s32 location)`), one that returns `u8`, one that takes the mask as a parameter (loads the mask before the address), and `s32 has = 0; if (...) has = 1; return has;` for `movs r1,#0` first and a copy after.

**Variables.**
- A counter shared between loops or declared per case changes r4/r7; enumerate the partitions instead of guessing.
- Global allocation goes by floor(log2(refs)) * refs / length. `switch (x)` instead of `if (x == A)` shortens a constant's life, a `u16` copy lengthens it.
- `movs r0,#0; cmp r0,#0` is a function-level flag that is never changed.
- Two stack slots swapped: the order of declarations (`s32 i;` first).

**Statements.**
- Two case labels with the same code can be the same body written twice; cross-jumping merges the tails.
- `x * 500 + 500` can be `(x + 1) * 500`; `atk += 700 - x` is not `atk = atk + 700 - x`; a product with its operands swapped is an inline with two parameters.
- `(a | b) ` passed to a function whose parameter is a halfword enum is written inside the call.
- `bhi`/`bcs` and `lsr` for `/ 2` on struct values: the fields are `u32`. Look at every file that reads the header before adding casts.
- **`movs r3,#0; orrs r0,r3` inside a loop** (an OR with a zone that is 0): the source has a variable `s32 zone = ZONE_MONSTER;` set outside the loop and passed to an inline. A constant in the expression folds away, and so does a variable set in the same block.
- **`(u8)(x & 128)` against `x & 128`**: a cast on the masked value makes the mask's constant a pseudo of its own (`movs r1,#128; ldr r0,[place]; ands r0,r1`); without it the constant ties to the result. The reverse also happens: a narrow target variable narrows the AND, and its 128 is no longer shared with the 32-bit 128 of `LOCATION_CARD`, so it is not hoisted out of the loop. An inline `u8 PlayerBit(u8 location)` keeps it 32 bit.
- **A link or table entry read several times** (`X.linked_by[i]` in the test, for the kind and for the location) is often written out each time; an `entry` local costs a register copy (`adds r1,r0,#0` after `ldrh`).
- **One `x`/`y`/`tile` for the whole function**: if every arm uses the same callee-saved registers for them, declare them at function level. Its type may be `u32` although most arms truncate to 16 bits (`(u16)position`) and one masks (`position & 0xFFFF`).
- **Registers rotated in one loop only**: look at the other arms first. The registers reload takes in one arm are closed to the variables of all the others, so an unsolved difference far away shows up as a rotation here.

## 6q. A Repeated Guard Cuts CSE Off (ConditionOnActivation)

old_agbcc's CSE follows a jump into a `case` body, so values computed before the `switch` are reused there. When the target computes them again (`1 & player` from a byte it kept, the address of a block loaded a second time just before the first `cmp` of the comparison tree, which is PRE's insertion), something at the start of the case cut the path. In `ConditionOnActivation` it is a guard that was already tested at the top: every `case` starts with its own `if (!target) return 0;`. The test leaves no instruction, but it changes CSE, PRE and all the registers.

- **Probe:** put `do { } while (0);` at the start of a case (or between two statements). If the score drops a lot, look for the plain C that cuts at that place: a repeated guard first. The probe itself is never the answer.
- `if (!target) break;` and a `static inline` test of the pointer do not cut in the same way: try the plain `return` first.
- Try the guard in all cases at once. In one case alone the score may not move.
- After that, the way each case ends (`if (a != b) return 0; return 1;`, one `&&` chain, `break`) decides which tails are merged.
- A global that gets a register in our build but is loaded afresh at each use in the target means more values compete for registers there; look for a missing cut or a kept value, not for another form of the access.

## 6r. A Loop's Limit in a Variable (CopyPopupPictureRow)

When only the counter and one pointer of a loop have swapped registers, put the limit in a local that is set before the loop and test it as the last index: `count = 320; for (i = 0; i <= count - 1; i++)`. The code is the same, the loop is still reversed to count down, but the counter's priority in global allocation differs from that of a loop with a constant limit. Neither `i < count` nor `s32 count = 320;` at the declaration does it.

The unused-looking variable can also change the size of the frame: `DrawScaledTileOn8bpp` matches with `count` in any one of its loops and with none it is four instructions off. Two more things it needed, both in place of a permuter's `do { } while (0)`: the masked parameter in a local of its own (`u16 left = x % 8;` instead of `x &= 7;`), and the value assigned inside the condition (`u16 pixel; if ((pixel = p[j][k]) != 0) ... = a + pixel;`), which keeps `a` as the first operand of the `adds`.

## 6s. Graphics Read Through a Volatile Pointer (DrawPicture8bpp, the tile movies)

`ldrh r0, [r0]; adds r1, r0, #0` where plain C gives `ldrh r1, [r0]` (or the other way round, with the copy and the load swapped) means the compiler could not merge the load with the copy. The original's picture loaders read their source through `const vu16 *` (`LoadPicture8bpp`, `LoadPicture4bppAs8bpp`, `DrawPicture8bpp`, the sizes in `DrawTileMovie`), and that alone gives it. Use it only for a pointer to graphics data that a sibling already reads that way, not as a general lever.

A sign extension that plain C drops before a 9-bit field (`lsls #16; asrs #16; ands`) was `x = left + x` with a `s16 left = 0;` set in the loop: a sum whose other half is a known zero.

## 6t. Drop the Local, Read the Field Again (FinishBattle)

A copy or a constant that sits one instruction too early or too late next to a load (`adds r2, r3, #0` around `movs r1, #127`) can mean that a helper or local of the draft was never there. `FinishBattle` matched once `BattleState.sides[i].location` was written out at every use and the inline helper around `SendCardToGraveyard` was gone; CSE makes the one load. Also try the order of two pointer locals (`to` before `picture` in `DrawPasswordCardPicture`).

`SendLinkRecord` needed two small helpers at once, neither of which helps alone: the header's setter macro (`SET_LINK_RECORD_NUMBER`, several statements in the usual `do { } while (0)`) and a `static inline` around the call it tests. Together they keep an address constant in a register across the call.

## 6u. A Thin Inline Around a Call Decides Register Priorities (EffectWidespreadRuin)

When only registers differ, look at the priorities (`floor(log2(refs)) * refs / live length`, from the `.lreg` and `.greg` dumps): two pseudos that swap places are often within a few percent of each other. What moved them here, without changing an instruction:

- `u8` instead of `u32` for a local that holds a location (its live range and those around it grow by the extension that combine later removes);
- a `static inline` with wide parameters around a callee whose prototype takes halfwords (`QueueCardAction(enum Action action, u32 location, u32 value)` calling `QueueActionParams(Action16, u16, u16)`): the conversions add references to the arguments, which then get a better register.

Check the callee's real parameter types first: a prototype copied from a draft with `u32` everywhere hides this.

## 6v. One Local That Is Really Two (EffectFiberJar, PickExamQuestions)

A decompiler gives one variable to everything that shares a register. The original often declared the same name again in each block (`s32 player` in both loops, `chance`/`tries`/index in each section). Merged, its live range spans both blocks and moves every register around it. Signs: the value sits in another register in the second loop or `case` of the target; a draft uses `i` for something that is no index. Declare the locals in the block that uses them; in EffectFiberJar this took 68 differences to 0, in PickExamQuestions 79 to 8.

Unused locals leave traces too: a base address computed one step before its first use (`adds r2, r1, r0` and later `adds r2, #51`) means that a field in front of it was read into a local nothing uses.

Constants loaded before the first statement of a function (`ldr r6, =Duelist; movs r4, #1; ldr r3, =0x1384` in front of the `negated` test in EffectCut4617) although only a later block uses them: an unused local whose initialiser computes the same address (`u32 top = Duelist[OPPONENT(args->player)].deck[0];`). The read is deleted, its constants stay.

A small loop in which nothing is hoisted and no index reduced (CountLinkedCardsNamed) was larger in the source: code whose result is not used counts in the loop pass and is deleted afterwards. Look at what the callers pass (here a fourth argument the draft did not have) and at the same loop in sibling functions, and write the missing test.

A first pass that stands peeled in front of the loop, with the counter folded to its start value (`ldrb r1, [r0, #7]`, GetPcmSfxData), is `s32 i = 7; p = &A[i]; do { ... p--; } while (--i >= n);` with the `&A[i]` written through the counter, not `&A[7]`.

An expression of a constant local (`count << 4`) that is computed and spilled before the first loop instead of behind it (PickExamQuestions): PRE inserts it at the end of the block in front of the loop only when `count = 10` stands in an earlier block. So the source had a branch there that left nothing behind: a value picked by a test (`i = screen ? QUESTION(0).asked : 0;`), never used because `i` is set again. Both arms must be more than a constant (else jump turns them into straight code), and the variable must be used later (else the statement is deleted before gcse).

The reverse also happens: two of the draft's variables are one. In PlanOnFreeDay `day` and `period` serve the search loop and the code behind it, in FindSaveDay `i` is the middle of the binary search and then the index of the scan. Sign: a short-lived value avoids a free low register in its block, because the shared variable is allocated globally.

## 6w. A Loop Whose Index Is Not Strength-Reduced (PlanOnFreeDay)

`lsls r0, r3, #1; add r0, rBASE` at the top of a loop, where ours walks a pointer: the loop pass drops a reduction when it needs too many additions, one for each place that changes the index. Write `i++; continue;` in every failing guard, not one `i++` at the end; cross-jumping merges them again later. `grep -vE "^\(|^ " l.i.loop` of an `-da` dump shows "not worth while" and "reduced to" for each address.

A `do { if (a || b) return 0; ...; if (hit) { found = i; break; } ... } while (x <= y);` puts the tail of the loop in front of its start (`b start; tail; start: ...; bne tail`): the loop is rotated at its first `break`. With `if (a) return 0; if (b) return 0;` it is not.

## 7. Function Pointer Calls

agbcc emits `bl _call_via_rN` stubs for pointer dereferences. The original object has these pre-named; name them before asmlift to avoid relocation mismatches.

**Pattern: Undeclared pointer call (relocation mismatch)**
```c
int (*callback)(struct Obj*, int) = func;
callback(obj, x);  // becomes "bl sub_undeclared"
```

**Pattern: Pre-declare the stub**
```c
extern int _call_via_r2(void);  // libgcc stub at 0x0801C72C + offset
int (*callback)(struct Obj*, int);
ret = callback(obj, x);  // becomes "bl _call_via_r2" (matches)
```
See pret/pokeemerald decompilation for _call_via_r0..r14 at ~0x0801C72C.

## 8. Retyping: Signed vs Unsigned

Type choice affects conditional flags: signed comparisons (ble, bge, blt, bgt) vs unsigned (bcc, bcs, bls, bhi).

**Pattern: Signed**
```c
s32 x = ...;
if (x >= 0) { }  // >=: bge
```

**Pattern: Unsigned**
```c
u32 width = 240;
if (x >= width) { }  // >=: bhs (unsigned carry/half-carry)
```
lift.py's `--levers` retype() tries both. See tools/gxda/levers.py::retype.

## 9. Using lift.py's Tools

**What lift.py already covers:**
- `--sweep` tries both `old_agbcc` and `agbcc` with `-O2`, `-O1`, `-O0`, `-O3`, `-O2 -fno-common`, `-O1 -fno-common` (line ~290 tools/lift.py).
- `// compiler: agbcc` and `// flags: -O1` file headers parsed automatically (AGENTS.md "C Decompilation").
- `--diff`, `--levers`, `--permute`, `--loop`, `--apply` as documented below.

**Initial lift and diff:**
```sh
python3 tools/lift.py --diff STEM [FILE.c]
# Compares FILE.c (or tmp/lift/STEM/out.c) against target
# Prints unified diff + instruction count
```

**Compiler + flags sweep (already integrated):**
```sh
python3 tools/lift.py --sweep STEM
# Tries both old_agbcc and agbcc, with -O0 / -O1 / -O2 / -O3 / -fno-common variants
# Returns best (score, compiler, flags) tuple
```

**Hill-climbing rewrites (declaration order, type retype, temps, casts):**
```sh
python3 tools/lift.py --levers STEM
# 20 rounds of gxda.levers variants: decl_order, retype, register, temp_for_expr, ...
# Scores each, keeps improvements, stops at match or no gain
```

**Permutation (auto-randomization of statement order, variable introduction, loop forms):**
```sh
python3 tools/lift.py --permute STEM [--seconds 300]
# Runs decomp-permuter over tmp/permute/STEM/
# Improved candidates land in output-*/out.c (score 0 = match)
# Cap seconds to 300–600; one heavy job at a time (see memory)
```

**Chain: sweep → levers → permute:**
```sh
python3 tools/lift.py --loop [--seeds DIR] [--seconds N]
# Runs all three phases over stems in tmp/lift/results.json
# Skips already-tried (ledger); improves saved in tmp/lift/best/
# Mark matches in results.json for --apply
```

**Apply matches to src/c/ (after verify confirms no byte loss):**
```sh
python3 tools/lift.py --apply
# Moves matching functions to src/c/<name>.c, deletes .S
# Must have no inner entry labels (asmlift limitation)
```

**File-specific compiler and flags:**
```c
// compiler: agbcc
// flags: -O1
#include "global.h"
// ...
```
First or second line. lift.py parses these; flags omitted defaults to -O2. AGENTS.md specifies this for sound library and mixed-agbcc functions.

## 10. Other Projects' Tools & Flags

**pret/pokeemerald, pret/pokeruby, pret/fireemblem8u:**
- Compiler selection: `agbcc` for newer code, `old_agbcc` for legacy (libc, m4a audio library) [Makefile].
- Flags: `-O2` default, `-O1` for functions needing fewer optimizations; `-fhex-asm` for deterministic output.
- Helper: `asm-differ` for real-time iterative feedback (simonlindholm/asm-differ on GitHub).

**testyourmine/ygowct06 (Yu-Gi-Oh WCT06):**
- Flags: `-O2 -fhex-asm -ffix-debug-line` [Makefile].
- Helper: `asmdiff.sh` (simple `objdump` diff by address/size) [src/asmdiff.sh].
- Workflow: compile, then `asmdiff.sh 0xADDR SIZE` to compare original vs rebuilt.

**zeldaret/tmc (Minish Cap, Zelda):**
- Selective `-mthumb-interwork` on files mixing ARM/Thumb [GBA.mk].
- File-specific `-O1` for some modules.

**Compiler variants available:**
- `old_agbcc`: Bare `bx lr` in leaf functions; folds single-use loads.
- `agbcc`: Saves `lr` when branches exist in leaves; different CSE patterns.
- `agbcc_arm`: ARM-mode variant (pret/pokeemerald).

**Flags supported by both old_agbcc and agbcc (verified --help):**
- `-fhex-asm`: Hex assembly output (aids determinism).
- `-ffix-debug-line`: Fixed DWARF line info.
- `-fno-common`: Don't put uninitialized globals in common section (pret uses).
- `-O1`, `-O2`, `-O3`, `-O0`: Optimization levels.

**Flags only in agbcc (not old_agbcc):**
- `-fprologue-bugfix`: Prevent unnecessary lr saves to stack (affects leaf-function prologue).

**Helper tools from other projects:**
- **asm-differ** (simonlindholm/asm-differ): Real-time diff viewer; watch for rebuilds; Levenshtein diff option.
- **objdiff** (encounter/objdiff): Object-file differ; VSCode extension; click-to-highlight registers.
- **decomp.me**: Web platform with scratch C→object matching; has agbcc preset; import this repo's target.o to try it.
- **m2c** (matt-kempster/m2c): Decompiler for MIPS, ARM, PowerPC and SuperH; `-t gba` = ARM with APCS (README); struct field inference, C hints.
- **calcrom** / **asmdiff.sh** (simple scripts): Address-based diff; `asmdiff.sh 0x<ADDR> <SIZE>` compares ROM slices.

## 11. Flags Not Yet in lift.py

Consider adding to lift.py's `SWEEP_FLAGS` if distance stays high:
- `-fhex-asm`: Pret uses; ensures deterministic assembly. Both compilers support.
- `-fprologue-bugfix`: agbcc only; affects leaf-function prologue (saves/restores lr). Test on functions with branches.
- `-frerun-cse-after-loop`: agbcc/old_agbcc support; may help CSE mismatches.
- `-fno-common`: Already in some sweep attempts.

**How to test a new flag:**
1. `python3 tools/lift.py --diff STEM FILE.c` to establish baseline.
2. Add flag to FILE.c header: `// flags: -O2 -fhex-asm`.
3. Run `--diff` again to score change.
4. If lower (better), propose adding to `SWEEP_FLAGS` in lift.py line ~290.

## 12. Permuter Cautions

**Fake improvements to audit before trusting:**

1. **Unreachable assignment** (confirmed bug here): Variable assigned before an unreachable `case:` label, leaving it uninitialized on the real path.
   ```c
   switch (x) {
       int var = 0;  // unreachable, var stays uninitialized
   case 0:
       use(var);     // uninitialized read
   }
   ```
   Real match: 335 score. After fix: 1030 score. Always review permuter output for reachability.

2. **Volatile keyword** in output: If permuter adds `volatile`, verify it doesn't change semantics (e.g., barrier for a DMA register, not arbitrary memory).

3. **Out-of-bounds indexing** or type casts that change meaning.

Re-score any improved candidate:
```sh
python3 tools/lift.py --diff STEM /path/to/permuter/output-NN/out.c
```
If it still matches after audit, it's safe.

## 13. Suggest Data-to-C Generation for Hardcoded Data

When a function is largely a hardcoded list of cards or other game data (e.g. `IsUnionMonster`, Toon/Spirit/Effect deck marks, once-per-turn lists), the AI agent **must suggest** a data-to-C approach — store the list as data (e.g. a `subtypes` property on the cards in `card.json`) and generate the C/matching code — and **ask the user before implementing it**. Do not implement the generator or hand-code a replacement list without their approval.

## References & Sources

**This project:**
- AGENTS.md "C Decompilation" section: tool mechanics, compiler detection, struct handling.
- tools/lift.py: source for `--diff`, `--levers`, `--sweep`, `--permute`, `--loop`, `--apply`; SWEEP_FLAGS at line ~290.
- tools/gxda/levers.py: decl_order, retype, register, temp_for_expr variants.

**Other GBA decomps:**
- pret/pokeemerald Makefile: dual-build (agbcc/old_agbcc), per-file `-O1`/`-O2`, file-specific compiler selection.
- testyourmine/ygowct06 Makefile: `-fhex-asm`, `-ffix-debug-line` patterns; asmdiff.sh helper.
- zeldaret/tmc GBA.mk: selective `-mthumb-interwork`, file-level `-O1` overrides.

**Community tools:**
- simonlindholm/asm-differ: Real-time iterative diffs; Levenshtein diff option.
- encounter/objdiff: Object-file differ with VSCode integration.
- decomp.me: Web scratch environment; agbcc preset; can import this repo's target.
- matt-kempster/m2c: Decompiler; `-t gba` target (ARM with APCS) per its README.

**Documented patterns:**
- an1n-dya/kururin/docs/calibration.md: empirical 32-bit rule, write-back idiom, loop strength examples.
- pret documentation: 32-bit variable rule, register allocation order.

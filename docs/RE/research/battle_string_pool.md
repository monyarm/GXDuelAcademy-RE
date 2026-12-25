# Battle/UI String Pointer Pool (0x17EDB64)

Status: **documented only — extraction deferred** (skipped by decision on
2026-08-25; revisit once the duel engine is mostly disassembled).

## What it is

A 120-entry table of absolute ROM pointers (u32 LE, bus addresses) at file
offset `0x17EDB64`, inside the raw incbin that spans
`0x17D7B06..0x17F0000`. It is a *shared* string pool: various UI/battle
subsystems index it globally by entry number (0..119).

## Contents by index range

| Range | Group | Strings |
|-------|-------|---------|
| 0–11 | chat emoticons | `(^-^)`, `(T_T)`, `(^_^)v`, … |
| 12–42 | battle/menu terms | `Not Use`, `Summon`, `Attack`, spell subtypes (`Equip`, `Continuous`, `Quick-Play`, `Ritual`), `Opponent`/`You`, `Destroy`/`Negate`, filter words (`Number`, `Type`, `Attribute`, `ATK`, `DEF`), `Win`/`Loss`/`Draw`, `Go First`/`Go Second`, `Link Battle`, `Basic`, `Title`, `Space` |
| 43–52 | calendar | weekdays + `AM`/`PM`/`Night` |
| 53–58 | colors | Black/White/Red/Blue/Yellow/Green |
| 59–67 | attributes | Light/Dark/Water/Fire/Earth/Wind/Spell/Trap/Divine |
| 68–85 | races | Dragon/Spirit/Fiend/Sea Serpent/Rock/Machine/Fish/Dinosaur/Insect/Beast-Warrior/Plant/Aqua/Warrior/Winged Beast/Fairy/Spellcaster/Thunder/Reptile (note: `Spirit`; no Zombie/Pyro/Beast — an older naming set than the card-stat table uses) |
| 86–89 | unknown theme words | Ocean/Ancient/Vehicle/Flash (pack-theme-like; consumer unverified) |
| 90–119 | duelist-title word pool | Boy/Girl/Human/King/Great King/Fiend King/Squadron/Commanding Officer/Three Sisters/Greatest/Invincible/Hero/Army/Sir/Slacker/Small Fry/Emperor/Special/Mask/Millennium/Legend/Brothers/Gravekeeper/Restore/Knight/Police/Special Attack/Super/Rascal/Comet — likely combined to form CPU opponent titles |

The range boundaries above are semantic; the table itself is flat.

## Key structural facts

- The strings live scattered through the system_strings blob
  (`0x1467B80..0x147EBA0`) in ~25 contiguous runs; most singleton entries
  are **aliases of strings that already exist for other UI purposes**
  (e.g. entries 43–52 point at the weekday block also referenced by the
  calendar UI; `ATK`/`DEF` alias strings used by card-viewer text).
- Entry addresses (all verified):
  run starts `0x146E184` (emotes), `0x146BBBC` (`Summon`),
  `0x146CCD8` (weekdays), `0x146E096` (attributes/races/themes),
  `0x146E1D8` (titles) etc.
- Because of this aliasing, extracting the pool means either labelling the
  existing lines in `src/asm/data/text/system_string.S` or regenerating the
  whole blob — the latter is blocked until more of the blob's consumers are
  understood.

## How to extract later

1. Split the 8 sub-lists into CSVs under `src/data/` (single column, order
   preserved; no quoting needed — no commas/quotes in any entry).
2. Add labels to the targeted lines in system_string.S (a scripted pass;
   must replicate the custom preprocessor's emission rules — `.asciz`
   auto-aligns to even, `.sjis` does not — validated against all 120 known
   pointer targets before trusting it).
3. Generate the pointer table as `.word label` lines and splice over the
   incbin range `0x17EDB64..0x17EDD44`.
4. Gate with `make verify`.

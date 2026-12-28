# OBJ sprite layouts

Frame/animation data for OBJ sprites, passed to `ObjAnimeInit(sprite, layout,
(tile_base << 16) | palette, preloaded)` and drawn by `ObjAnimeDraw`
(parser: `tools/gxda/sprites.py`).

## Format

All offsets are relative to the structure that holds them.

| Part | Layout |
| --- | --- |
| header | `u32 frames, u32 anims, u32 palette, u32 tiles` (offsets from the header). `palette`/`tiles` are 0 when the caller loads VRAM itself (every layout found so far) |
| frame table | `u16 count, u16 0`, then one `u32` offset per frame |
| frame | `u8 n, 3 x 0`, then n objects of 8 bytes |
| object | `u8 tile column, u8 tile row` (in the 32-tile-wide 2D OBJ VRAM, from the caller's tile base), `s16 x, s16 y, u16 attr` |
| anim table | `u16 count, u16 0`, then one `u32` offset per animation |
| anim | `u8 n, 3 bytes` (kept as `head` when nonzero), then n steps of `{u16 frame, u16 duration}` |

`attr`: bits 0-1 flip (h, v), bits 4-7 shape/size (`0`=8x8, `1`=16x8, `2`=8x16, `4`=16x16,
`5`=32x8, `6`=8x32, `8`=32x32, `9`=32x16, `A`=16x32, `C`=64x64, `D`=64x32, `E`=32x64),
bits 8-11 per-object palette (used only when the sprite's flag byte 19 bit 5 is set;
otherwise the palette comes from the `ObjAnimeInit` argument). Objects are emitted
last to first. Without the "preloaded" argument `ObjAnimeDraw` instead copies each
object's tiles from the layout's own tile block (`u16` tile index in the column/row
bytes) into VRAM.

## Known layouts

Extracted (sheet + layout in `src/data/ui_gfx.jsonc`, edited as darkFunction Editor
`.sprites` + `.anim` files, previews by `tools/preview_sprites.py`): dice `0x1117408`,
coin `0x1119930`, duel texts DRAW `0x1125508`, DUEL `0x1126A6C`, ATTACK `0x1134DC8` (tile
set 1 holds only "ATTACK"), DIRECT ATTACK `0x11375D8`, CHAIN `0x1139860`, Destiny Board
letters `0x11DFCD4` and ghost effects `0x11E0224` (each two sheets side by side),
Winged Kuriboh `0x153DD74`.

darkFunction mapping: one rectangle per distinct piece on the untouched sheet; frames are
shared between animations in the ROM but copied per step in darkFunction, so the first
animation `_frames` lists all frames in table order and steps are matched back by content
(a frame identical to an earlier one takes its pieces from folder `/f<index>/`, since the
dice and `0x113FB10` reference such later copies). The game appends a frame's objects to
OAM last to first, so the last object is in front (darkFunction z 0).

Also extracted: duel phase names (`0x111F1BC` EN / `0x111E29C` JP), SURRENDER
(`0x112F5D8`/`0x112F380`), TIME IS UP (`0x1132AF8`/`0x11328D0`), JUST A MOMENT
(`0x113DEA8`/`0x113DB3C`), ROUND 1/2/3 (`0x113FB10`). The JP/EN ones are picked from
2-entry pointer tables (JP, EN) by the game code byte at `0x080000AE`.

A scan of the whole ROM for layout headers finds 279 layouts. Not extracted yet:
- 196 character dialog sprite layouts `0x79A2A8..0x7A8620` (36 characters, 8bpp, body +
  per-expression eye/mouth frames; the widest few may be cut-ins, not confirmed) (3-level table `0x799A08`, `LoadLayer`;
  tiles through table `0x60BA48`, palettes table `0x798018`).
- Duel field card sprites: layout tables `0x12765B0`, `0x12845A0`, `0x12A02A0` with tile
  tables `0x1276C28`, `0x1287374`, `0x12A09B0` (palette probably the card frame's).
- 16 duel cut-in layouts `0x118DA28..` (8 characters, pose + mouth; table `0x118DA04`, `StartCutIn`; the loader sets
  the 8bpp flag, byte 18 bit 7, so tile columns count 8bpp tiles).

Referenced by code but not extracted yet (tile sheet/palette not identified):
`0x111A7CC` (`_F_08090860`), `0x1124104` (`RunLoseScreen`),
`0x1144654` (`LoadDuelResults`), `0x11480A8` (`OpenBattlePicture`), `0x114C0A4` (`RunBattlePicture`),
`0x11E1004` (`ShowFinalCountdownTurn`), `0x11EEB58`/`0x11F2374` (`LoadFinalCountdownWin`), `0x14535DC`
(`LoadNameEntryGraphics`), `0x1511CF4` (`LoadCardTradeScreen`), `0x151F6E8`/`0x1521824` (`_F_080C9B68`,
`LoadPuzzleScreenGraphics`), `0x15233A8` (`_F_080CA71C`), `0x1531504` (`LoadPackOpeningGraphics`), `0x173B8BC`/
`0x173BA4C` (title screen, `_F_080E88F8`). All 27 parse and rebuild byte-exactly.

DRAW (`RunDrawScreen`) picks OBJ palette `10 + random % 6`, so its six palettes are random
color variants.

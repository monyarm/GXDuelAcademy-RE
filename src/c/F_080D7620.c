#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

extern const struct
{
    u16 unk_0;
    u16 unk_2;
    u16 cards;
    u16 unk_6;
    u8 unk_8[8];
} pack_headers[];

void DrawObjNumber(u32 number, u32 x, u32 y, u32 digits, u32, u32);

void F_080D7620(u16 pack) {
    u32 first = pack_headers[pack].cards;
    u32 second = pack_headers[pack].unk_6;

    AddOamEntry(SCREEN_POSITION(72, 84), OBJ_16x8, OBJ_TILE(0x1C, 0, 1));
    DrawObjNumber(first, 102, 84, 2, 1, 1);
    AddOamEntry(SCREEN_POSITION(111, 84), OBJ_8x8, OBJ_TILE(0x1E, 0, 1));
    DrawObjNumber(second, 154, 84, 5, 0, 1);
    AddOamEntry(SCREEN_POSITION(154, 84), OBJ_16x8, OBJ_TILE(0x1A, 0, 1));
}

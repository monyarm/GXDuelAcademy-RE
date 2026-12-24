#include "global.h"
#include "structs/PackHeader.h"
#include "structs/TextState.h"
#include "game/gfx.h"

void DrawObjNumber(u32 number, u32 x, u32 y, u32 digits, u32, u32);

void DrawPackOffer(u16 pack) {
    u32 first = pack_headers[pack].cards_per_pack;
    u32 second = pack_headers[pack].price;

    AddOamEntry(SCREEN_POSITION(72, 84), OBJ_16x8, OBJ_TILE(0x1C, 0, 1));
    DrawObjNumber(first, 102, 84, 2, 1, 1);
    AddOamEntry(SCREEN_POSITION(111, 84), OBJ_8x8, OBJ_TILE(0x1E, 0, 1));
    DrawObjNumber(second, 154, 84, 5, 0, 1);
    AddOamEntry(SCREEN_POSITION(154, 84), OBJ_16x8, OBJ_TILE(0x1A, 0, 1));
}

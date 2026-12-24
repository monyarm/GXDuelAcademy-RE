#include "global.h"
#include "game/gfx.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

extern const struct
{
    u16 unk_0;
    u16 unk_2;
    u16 cards;
    u16 price;
    u8 unk_8[8];
} pack_headers[];

void DrawObjNumber(u32 number, u32 x, u32 y, u32 digits, u32, u32);

/* draws the figures of a pack for sale: its cards, its price, how many are left and how many are taken */
void DrawPackFigures(u16 pack) {
    u32 cards = pack_headers[pack].cards;
    u32 price = pack_headers[pack].price;
    u32 owned = SaveData.packs[pack].unk_0_1;
    u16 taken = ShopState.basket[pack];
    u16 left = owned - taken;

    AddOamEntry(SCREEN_POSITION(72, 84), OBJ_16x8, OBJ_TILE(0x1C, 0, 1));
    DrawObjNumber(cards, 102, 84, 2, 1, 1);
    AddOamEntry(SCREEN_POSITION(111, 84), OBJ_8x8, OBJ_TILE(0x1E, 0, 1));
    DrawObjNumber(price, 154, 84, 5, 0, 1);
    AddOamEntry(SCREEN_POSITION(154, 84), OBJ_16x8, OBJ_TILE(0x1A, 0, 1));
    AddOamEntry(SCREEN_POSITION(176, 84), OBJ_8x8, OBJ_TILE(0x1F, 0, 1));
    DrawObjNumber(left, 199, 84, 2, 1, 3);
    {
        s32 x = 70;
        s32 y = 96;

        x |= y << 16;
        AddOamEntry(x, OBJ_16x16, OBJ_TILE(0x38, 0, 1));
        AddOamEntry(y | y << 16, OBJ_8x16, (taken / 10u + 1) | 0x2000);
        x = 104;
        x |= y << 16;
        AddOamEntry(x, OBJ_8x16, (taken % 10u + 1) | 0x2000);
    }
}

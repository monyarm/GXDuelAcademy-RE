#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"
void DrawObjNumber(u32 number, u32 x, u32 y, u32 digits, u32, u32);

/* draws the player's DP and the packs in the basket, of at most 99 */
void DrawBasketInfo(void) {
    u32 duel_points = ShopState.basket_price;
    u32 packs = ShopState.basket_count;

    AddOamEntry(SCREEN_POSITION(153, 16), OBJ_16x16, OBJ_TILE(0x3A, 0, 1));
    AddOamEntry(SCREEN_POSITION(223, 20), OBJ_16x8, OBJ_TILE(0x1A, 0, 2));
    if (duel_points > 99999999) duel_points = 99999999;
    DrawObjNumber(duel_points, 224, 20, 8, 0, 2);
    AddOamEntry(SCREEN_POSITION(185, 32), OBJ_16x16, OBJ_TILE(0x3C, 0, 1));
    DrawObjNumber(packs, 214, 36, 2, 1, 2);
    AddOamEntry(SCREEN_POSITION(215, 36), OBJ_8x8, OBJ_TILE(0x3E, 0, 1));
    DrawObjNumber(99, 236, 36, 2, 1, 1);
}

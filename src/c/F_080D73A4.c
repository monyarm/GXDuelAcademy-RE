#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"
void DrawObjNumber(u32 number, u32 x, u32 y, u32 digits, u32, u32);

/* draws the player's DP and the packs in the basket, of at most 99 */
void F_080D73A4(void) {
    u32 duel_points = ShopState.unk_0;
    u32 packs = ShopState.unk_4;

    AddOamEntry(SCREEN_POSITION(153, 16), 0x40, 0x103A);
    AddOamEntry(SCREEN_POSITION(223, 20), 0x4000, 0x201A);
    if (duel_points > 99999999) duel_points = 99999999;
    DrawObjNumber(duel_points, 224, 20, 8, 0, 2);
    AddOamEntry(SCREEN_POSITION(185, 32), 0x40, 0x103C);
    DrawObjNumber(packs, 214, 36, 2, 1, 2);
    AddOamEntry(SCREEN_POSITION(215, 36), 0, 0x103E);
    DrawObjNumber(99, 236, 36, 2, 1, 1);
}

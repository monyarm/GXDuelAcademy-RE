#include "global.h"
#include "game/gfx.h"
#include "packs.h"
#include "structs/ShopState.h"
void DrawObjNumber(u32 number, u32 x, u32 y, u32 digits, u32 zeros, u32 palette);

/* opened so far (Dorothy's gift has no list) */
void GetPackPercent(u16 pack) {
    u16 percent = ShopState.pack_opened / 10u;

    if (pack != PACK_DOROTHYS_GIFT) {
        if (percent > 99) {
            AddOamEntry(SCREEN_POSITION(7, 80), OBJ_32x16, OBJ_TILE(0x78, 0, 1));
            AddOamEntry(SCREEN_POSITION(39, 80), OBJ_32x16, OBJ_TILE(0x7C, 0, 1));
        } else {
            DrawObjNumber(percent, 49, 86, 2, 0, 1);
            AddOamEntry(SCREEN_POSITION(23, 80), OBJ_32x16, OBJ_TILE(0x92, 0, 1));
            AddOamEntry(SCREEN_POSITION(55, 80), OBJ_8x16, OBJ_TILE(0x96, 0, 1));
        }
    }
}

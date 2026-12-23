#include "global.h"
#include "game/gfx.h"
#include "packs.h"
#include "structs/ShopState.h"
void DrawObjNumber(u32 number, u32 x, u32 y, u32 a3, u32 a4, u32 a5);

/* how much of a pack the player has opened, in percent (Dorothy's gift has no list) */
void F_080D7584(u16 pack) {
    u16 percent = ShopState.unk_74_5 / 10u;

    if (pack != PACK_DOROTHYS_GIFT) {
        if (percent > 99) {
            AddOamEntry(SCREEN_POSITION(7, 80), 0x4080, 0x1078);
            AddOamEntry(SCREEN_POSITION(39, 80), 0x4080, 0x107C);
        } else {
            DrawObjNumber(percent, 49, 86, 2, 0, 1);
            AddOamEntry(SCREEN_POSITION(23, 80), 0x4080, 0x1092);
            AddOamEntry(SCREEN_POSITION(55, 80), 0x8000, 0x1096);
        }
    }
}

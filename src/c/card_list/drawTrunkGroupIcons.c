#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"

s32 __modsi3(s32 value, s32 divisor);

void DrawTrunkGroupIcons(void) {
    s32 group = CardListData.lists[0].group;
    s32 i;

    for (i = 0; i < 3; i++) {
        u16 icon = (group + i) % 3;

        AddOamEntry(POSITION(i * 40 + 128, 16), OBJ_16x16, OBJ_TILE(icon * 2 + 0x2CC, 2, 3));
    }
}

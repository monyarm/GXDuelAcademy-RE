#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

void F_080D677C(u16 a0) {
    s32 v0;
    InitTextCanvas(14, 2);
    F_080026DC(a0);
    if (CARD_STATS_IS_MONSTER(card_stats[a0])) {
        v0 = 2056;
    } else {
        v0 = 1799;
    }
    DrawTextMaskOnTiles(BG_TILE_ADDRESS(1, 30), v0);
    return;
}

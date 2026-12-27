#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

void DrawPasswordCardName(u16 card) {
    s32 v0;
    InitTextCanvas(14, 2);
    F_080026DC(card);
    if (CARD_STATS_IS_MONSTER(card_stats[card])) {
        v0 = 2056;
    } else {
        v0 = 1799;
    }
    DrawTextMaskOnTiles(BG_TILE_ADDRESS(1, 30), v0);
    return;
}

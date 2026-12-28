#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

void DrawPasswordCardName(u16 card) {
    s32 colors;
    InitTextCanvas(14, 2);
    DrawCardName(card);
    if (CARD_STATS_IS_MONSTER(card_stats[card])) {
        colors = 2056;
    } else {
        colors = 1799;
    }
    DrawTextMaskOnTiles(BG_TILE_ADDRESS(1, 30), colors);
    return;
}

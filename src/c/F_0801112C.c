#include "global.h"
#include "game/card.h"
#include "structs/CardStats.h"

s32 F_08011120(u32);

s32 F_0801112C(u32 a, u16 card) {
    if ((CARD_STATS_RACE(card_stats[card]) == 22 && CARD_STATS_SUBTYPE(card_stats[card]) == 2) ||
        F_08011120(a) != -1)
        return 1;
    return 0;
}

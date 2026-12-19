#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 F_080ABADC(u16 a0, u16 a1) {
    s16 v0;
    switch (a1 - 1) {
        case 0:
            return CARD_STATS_ATTRIBUTE(card_stats[a0]);
        case 1:
            return CARD_STATS_RACE(card_stats[a0]);
        case 2:
            return CARD_STATS_SUBTYPE(card_stats[a0]);
        case 3:
            return CARD_STATS_LEVEL(card_stats[a0]);
        case 4:
            v0 = CARD_STATS_ATK(card_stats[a0]);
            return v0 * 10;
        case 5:
            v0 = CARD_STATS_DEF(card_stats[a0]);
            return v0 * 10;
        default:
            return -1;
    }
}

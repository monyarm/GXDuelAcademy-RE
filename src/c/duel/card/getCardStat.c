#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 GetCardStat(u16 card, u16 stat) {
    s16 v0;
    switch (stat - 1) {
        case 0:
            return CARD_STATS_ATTRIBUTE(card_stats[card]);
        case 1:
            return CARD_STATS_RACE(card_stats[card]);
        case 2:
            return CARD_STATS_SUBTYPE(card_stats[card]);
        case 3:
            return CARD_STATS_LEVEL(card_stats[card]);
        case 4:
            v0 = CARD_STATS_ATK(card_stats[card]);
            return v0 * 10;
        case 5:
            v0 = CARD_STATS_DEF(card_stats[card]);
            return v0 * 10;
        default:
            return -1;
    }
}

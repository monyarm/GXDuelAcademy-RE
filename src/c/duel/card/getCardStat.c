#include "global.h"
#include "game/card.h"
#include "structs/CardStats.h"
#include "game/trunk_filter.h"

s32 GetCardStat(u16 card, CardStat16 stat) {
    s16 value;
    switch (stat) {
        case CARD_STAT_ATTRIBUTE:
            return CARD_STATS_ATTRIBUTE(card_stats[card]);
        case CARD_STAT_TYPE:
            return CARD_STATS_RACE(card_stats[card]);
        case CARD_STAT_SUBTYPE:
            return CARD_STATS_SUBTYPE(card_stats[card]);
        case CARD_STAT_LEVEL:
            return CARD_STATS_LEVEL(card_stats[card]);
        case CARD_STAT_ATK:
            value = CARD_STATS_ATK(card_stats[card]);
            return value * 10;
        case CARD_STAT_DEF:
            value = CARD_STATS_DEF(card_stats[card]);
            return value * 10;
        default:
            return -1;
    }
}

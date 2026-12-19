#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];
extern u16 card_total_number;

s32 GetCardLevelOrKind(u16 card) {
    if (card > card_total_number || card == 0) {
        return -3;
    } else {
        switch (CARD_STATS_RACE(card_stats[card])) {
            case TYPE_SPELL:
                return -1;
            case TYPE_TRAP:
                return -2;
            default:
                return CARD_STATS_LEVEL(card_stats[card]);
        }
    }
}

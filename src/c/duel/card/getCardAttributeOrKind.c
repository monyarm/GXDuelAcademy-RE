#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];
extern u16 card_total_number;

s32 GetCardAttributeOrKind(u16 card) {
    if (card > card_total_number || card == 0) {
        return 0;
    } else {
        switch (CARD_STATS_RACE(card_stats[card])) {
            case TYPE_TRAP:
                return 9;
            case TYPE_SPELL:
                return 8;
            default:
                return CARD_STATS_ATTRIBUTE(card_stats[card]);
        }
    }
}

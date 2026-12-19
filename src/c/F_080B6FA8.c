#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];
extern u16 card_total_number;

s32 F_080B6FA8(u16 a0) {
    if (a0 > card_total_number || a0 == 0) {
        return 0;
    } else {
        switch (CARD_STATS_RACE(card_stats[a0])) {
            case TYPE_TRAP:
                return 9;
            case TYPE_SPELL:
                return 8;
            default:
                return CARD_STATS_ATTRIBUTE(card_stats[a0]);
        }
    }
}

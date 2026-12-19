#include "global.h"
#include "structs/SaveData.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 F_080B0948(u16 a0) {
    if (SaveData.confirm_activation != 0) {
        if (CARD_STATS_RACE(card_stats[a0]) != TYPE_TRAP) {
            if (CARD_STATS_RACE(card_stats[a0]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[a0]) == SUBTYPE_QUICK_PLAY)
                return 1;
        } else {
            if (CARD_STATS_SUBTYPE(card_stats[a0]) != SUBTYPE_COUNTER) return 1;
        }
    }
    return 0;
}

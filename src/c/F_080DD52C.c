#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 F_080DD52C(u16 a0) {
    if (CARD_STATS_RACE(card_stats[a0]) <= 20 && CARD_STATS_CATEGORY(card_stats[a0]) == 2) {
        return 1;
    } else {
        return 0;
    }
}

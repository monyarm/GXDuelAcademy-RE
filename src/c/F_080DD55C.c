#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 F_080DD55C(u16 a0) {
    if (CARD_STATS_IS_MONSTER(card_stats[a0]) && CARD_STATS_CATEGORY(card_stats[a0]) == CATEGORY_RITUAL) {
        return 1;
    } else {
        return 0;
    }
}

#include "global.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 IsRitualMonster(u16 card) {
    if (CARD_STATS_IS_MONSTER(card_stats[card]) && CARD_STATS_CATEGORY(card_stats[card]) == CATEGORY_RITUAL) {
        return 1;
    } else {
        return 0;
    }
}

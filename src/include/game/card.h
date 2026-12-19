#ifndef GAME_CARD_H
#define GAME_CARD_H

#include "structs/CardStats.h"

extern s32 card_stats[];

/* One function per monster category test (IsFusionMonster, IsRitualMonster): 1 when the card
   is a monster of that category. */
#define DEFINE_IS_CATEGORY_MONSTER(name, category)                                                          \
    s32 name(u16 card) {                                                                                    \
        if (CARD_STATS_IS_MONSTER(card_stats[card]) && CARD_STATS_CATEGORY(card_stats[card]) == category) { \
            return 1;                                                                                       \
        } else {                                                                                            \
            return 0;                                                                                       \
        }                                                                                                   \
    }

#endif

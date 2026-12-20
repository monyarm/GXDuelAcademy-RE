#ifndef GAME_CARD_H
#define GAME_CARD_H

#include "structs/CardStats.h"

extern s32 card_stats[];
extern u16 card_number_to_id[];

s32 IsFusionMonster(u16 card);
s32 IsRitualMonster(u16 card);

/* IsFusionMonster / IsRitualMonster: 1 when the card is a monster of that category.
   DEFINE_IS_CATEGORY_MONSTER(Fusion) pastes the category into the function name and into
   its mixed-case alias CATEGORY_<Category> (generated in card_types.h). */
#define DEFINE_IS_CATEGORY_MONSTER(category)                                \
    s32 Is##category##Monster(u16 card) {                                   \
        if (CARD_STATS_IS_MONSTER(card_stats[card]) &&                      \
            CARD_STATS_CATEGORY(card_stats[card]) == CATEGORY_##category) { \
            return 1;                                                       \
        } else {                                                            \
            return 0;                                                       \
        }                                                                   \
    }

#endif

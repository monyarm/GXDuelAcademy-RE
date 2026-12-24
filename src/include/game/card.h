#ifndef GAME_CARD_H
#define GAME_CARD_H

#include "structs/CardStats.h"
#include "upper.h"

extern s32 card_stats[];
extern u16 card_total_number;
extern u16 card_number_to_id[];

s32 IsFusionMonster(u16 card);
s32 IsRitualMonster(u16 card);
u16 CardIdToNumber(u16 card_id);

#define DEFINE_IS_CATEGORY_MONSTER(Category)                                           \
    s32 Is##Category##Monster(u16 card) {                                              \
        if (CARD_STATS_IS_MONSTER(card_stats[card]) &&                                 \
            CARD_STATS_CATEGORY(card_stats[card]) == ENUM_NAME(CATEGORY_, Category, )) \
            return 1;                                                                  \
        else return 0;                                                                 \
    }

#endif

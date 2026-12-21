#ifndef GAME_CARD_H
#define GAME_CARD_H

#include "structs/CardStats.h"

extern s32 card_stats[];
extern u16 card_total_number;
extern u16 card_number_to_id[];

s32 IsFusionMonster(u16 card);
s32 IsRitualMonster(u16 card);
u16 CardIdToNumber(u16 card_id);

#endif

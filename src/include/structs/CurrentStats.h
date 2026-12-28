#ifndef CURRENT_STATS_H
#define CURRENT_STATS_H

#include "card_types.h"

/* a monster's stats with everything that changes them at the moment (GetCurrentStats) */
struct CurrentStats
{
    u16 card;
    u16 race:5; /* enum Type; as that type it changes RefreshCardStats */
    enum Attribute attribute:3;
    u8 level:4;
    u8 unused_3_4:4;
    s32 atk;
    s32 def;
};
ASSERT_SIZE(CurrentStats, 0xC);

/* which ones to work out */
enum CurrentStat
{
    CURRENT_ATK = 1,
    CURRENT_DEF = 2,
    CURRENT_RACE = 4,
    CURRENT_ATTRIBUTE = 8,
    CURRENT_LEVEL = 16,
    CURRENT_ALL = 31,
};

void GetCurrentStats(u8 location, struct CurrentStats *stats, u32 which);
void GetCurrentMonsterStats(u32 player, u32 zone, struct CurrentStats *stats, u16 which);

#endif

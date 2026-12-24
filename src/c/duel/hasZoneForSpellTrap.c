#include "global.h"
#include "game/card.h"
#include "structs/CardStats.h"

s32 FindEmptySpellTrapZone(u32);

s32 HasZoneForSpellTrap(u32 a, u16 card) {
    if ((CARD_STATS_RACE(card_stats[card]) == 22 && CARD_STATS_SUBTYPE(card_stats[card]) == 2) ||
        FindEmptySpellTrapZone(a) != -1)
        return 1;
    return 0;
}

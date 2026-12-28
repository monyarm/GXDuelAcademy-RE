#include "global.h"
#include "structs/DeckPool.h"

s32 GetTimedDuelTimeLimit(u32 duel) {
    if (duel <= 99) return deck_pool_table[duel].time_limit;
    return 0;
}

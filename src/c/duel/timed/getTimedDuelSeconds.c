#include "global.h"
#include "structs/DeckPool.h"

s32 GetTimedDuelSeconds(u32 duel) {
    return deck_pool_table[duel].time_limit;
}

#include "global.h"
#include "structs/DeckPool.h"

s32 GetTimedDuelTimeLimit(u32 a0) {
    if (a0 <= 99) return deck_pool_table[a0].time_limit;
    return 0;
}

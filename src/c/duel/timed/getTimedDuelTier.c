#include "global.h"
#include "structs/DeckPool.h"

s32 GetTimedDuelTier(u32 duel) {
    if (duel <= 99) return deck_pool_table[duel].tier;
    return 0;
}

/* nothing calls this */
s32 GetTimedDuelCardCount(s32 duel) {
    return deck_pool_table[duel].deck->card_count;
}

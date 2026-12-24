#include "global.h"
#include "structs/DeckPool.h"

s32 GetTimedDuelActionCount(u32 duel) {
    return deck_pool_table[duel].deck->start_action_count;
}

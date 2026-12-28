#include "global.h"
#include "structs/DeckPool.h"

s32 FindTimedDuel(u32 duel_number) {
    u32 i;
    for (i = 0; i <= 99; i++)
        if (deck_pool_table[i].number - 1 == duel_number) return i;
    return -1;
}

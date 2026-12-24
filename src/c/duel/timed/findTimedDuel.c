#include "global.h"
#include "structs/DeckPool.h"

s32 FindTimedDuel(u32 a0) {
    u32 i;
    for (i = 0; i <= 99; i++)
        if (deck_pool_table[i].number - 1 == a0) return i;
    return -1;
}

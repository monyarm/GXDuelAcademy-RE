#include "global.h"
#include "structs/DeckPool.h"

s32 F_0807A030(u32 a0) {
    if (a0 <= 99) return deck_pool_table[a0].size;
    return 0;
}

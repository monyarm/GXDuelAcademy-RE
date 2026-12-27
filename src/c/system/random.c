#include "global.h"
#include "game/random.h"
#include "structs/SysState.h"

/* 0..0x7FFF */
s32 Random(void) {
    u32 seed = SysState.random_seed * RAND_MULTIPLIER + RAND_INCREMENT;
    u32 low = seed << 16;

    seed >>= 16;
    seed |= low;
    SysState.random_seed = seed;
    return seed << 1 >> 17;
}

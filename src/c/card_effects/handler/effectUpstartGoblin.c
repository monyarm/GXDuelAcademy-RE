#include "global.h"

s32 EffectUpstartGoblin(u8 *a0) {
    if (BIT(a0[2], 3) == 0) {
        F_0801B28C((u32)(*a0 << 31) >> 31, 1);
        F_0801AD6C(1 - ((u32)(*a0 << 31) >> 31), 250 << 2);
    }
    return 0;
}

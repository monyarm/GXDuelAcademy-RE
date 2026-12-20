#include "global.h"

s32 ConditionChaosSorcerer(u16 *a0, u32 a1) {
    s32 v0;
    if (TestCardFlagAt((u32)(*a0 << 23) >> 24, 12) << 16 == 0) {
        v0 = (u16)ConditionOncePerTurn(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

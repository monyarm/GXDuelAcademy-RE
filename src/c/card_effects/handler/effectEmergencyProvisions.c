#include "global.h"

s32 EffectEmergencyProvisions(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        v0 = a0[8];
        F_0801AD6C((u32)(*a0 << 31) >> 31, ((u32)(v0 << 28) >> 28) * 124 + ((u32)(v0 << 28) >> 28) << 3);
    }
    return 0;
}

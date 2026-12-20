#include "global.h"

s32 EffectGranadora(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        v0 = (u32)(a0[1] << 27) >> 28;
        if (v0 != 3) {
            if (v0 == 4) InflictDamage((u32)(*a0 << 31) >> 31, 250 << 3);
        } else {
            GainLifePoints((u32)(*a0 << 31) >> 31, 250 << 2);
        }
    }
    return 0;
}

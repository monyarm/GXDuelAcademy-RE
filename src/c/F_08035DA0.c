#include "global.h"

s32 F_08035DA0(u8 *a0, u32 a1) {
    if (EffectActivationGatekeeper(a0, a1) != 0) {
        if ((s32)CountEmptyFieldSlots(1 - ((u32)(*a0 << 31) >> 31)) > 2) return 1;
    }
    return 0;
}

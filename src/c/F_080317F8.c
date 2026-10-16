#include "global.h"

s32 F_080317F8(u8 *a0, u32 a1) {
    s32 v0;
    s32 v1;
    v0 = *a0;
    if (CountEmptyFieldSlots((u32)(v0 << 31) >> 31, v0) != 0) {
        v1 = (u16)EffectActivationGatekeeper(a0, a1);
    } else {
        v1 = 0;
    }
    return v1;
}

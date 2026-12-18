#include "global.h"

s32 F_08034C94(u8 *a0, u32 a1) {
    if (EffectActivationGatekeeper(a0, a1) != 0) {
        if (CountEmptyFieldSlots((u32)(*a0 << 31) >> 31) != 0) return 1;
    }
    return 0;
}

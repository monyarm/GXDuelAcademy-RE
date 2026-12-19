#include "global.h"

// name: low confidence, shared by #4777; Ryu-Kishin Clown

s32 EffectChangePosition(u8 *a0) {
    if (LOW_BITS(a0[8], 4) == 1) {
        if (F_080616B8(a0, a0[9]) != 0) F_0801A36C((u32)(*a0 << 31) >> 31, a0[9], 0, 0);
    }
    return 0;
}

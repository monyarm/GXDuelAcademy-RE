#include "global.h"

s32 EffectRecklessGreed(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        F_0801B28C((u32)(*a0 << 31) >> 31, 2);
        if ((1 & *a0) != 0) {
            v0 = 32813;
        } else {
            v0 = 45;
        }
        DrawDialogueNumber(v0, 1, 2);
    }
    return 0;
}

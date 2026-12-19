#include "global.h"

s32 EffectSkipDraw(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32813;
        } else {
            v0 = 45;
        }
        DrawDialogueNumber(v0, 1, 1);
    }
    return 0;
}

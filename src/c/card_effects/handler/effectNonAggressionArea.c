#include "global.h"

s32 EffectNonAggressionArea(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32820;
        } else {
            v0 = 52;
        }
        DrawDialogueNumber(v0, 5, 0);
    }
    return 0;
}

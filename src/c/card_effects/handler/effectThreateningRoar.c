#include "global.h"

s32 EffectThreateningRoar(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32822;
        } else {
            v0 = 54;
        }
        DrawDialogueNumber(v0, 6278, 1);
    }
    return 0;
}

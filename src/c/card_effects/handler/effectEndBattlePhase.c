#include "global.h"

s32 EffectEndBattlePhase(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) != 0) {
            v0 = 32868;
        } else {
            v0 = 100;
        }
        DrawDialogueNumber(v0, 0, 0);
    }
    return 0;
}

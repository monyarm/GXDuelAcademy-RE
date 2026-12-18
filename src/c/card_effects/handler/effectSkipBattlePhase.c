#include "global.h"

s32 EffectSkipBattlePhase(u8 *a0) {
    s32 v0;
    if ((1 & *a0) == 0) {
        v0 = 32815;
    } else {
        v0 = 47;
    }
    F_08022084(v0, 1);
    return 0;
}

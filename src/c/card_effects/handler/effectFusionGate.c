#include "global.h"

s32 EffectFusionGate(u8 *a0, u32 a1) {
    u16 v0;
    if ((30 & a0[1]) != 12) {
        v0 = EffectFieldSpell(a0);
    } else {
        v0 = EffectFusionSummon(a0, a1);
    }
    return v0;
}

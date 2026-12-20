#include "global.h"
#include "structs/EffectContext.h"

s32 EffectMaraudingCaptain(u8 *a0, u32 a1) {
    if (EffectContext.handler_step == 128) {
        if (ConditionOnSummon(a0, a1) != 0 && (15 & a0[8]) == 1) {
            if (F_0802B02C(a0, a0[9]) != 0) {
                RecordMonsterSet((u32)(*a0 << 31) >> 31, a0[9], 1, 4);
                return 127;
            }
        }
    }
    return 0;
}

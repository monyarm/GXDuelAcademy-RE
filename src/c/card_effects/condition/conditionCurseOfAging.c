#include "global.h"

s32 ConditionCurseOfAging(u32 a0, u32 a1) {
    s32 v0;
    if (ConditionHandNotEmpty(a0) != 0) {
        v0 = (u16)ConditionSkullDice(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

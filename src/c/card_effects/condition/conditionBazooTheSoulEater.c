#include "global.h"

s32 ConditionBazooTheSoulEater(u32 a0, u32 a1) {
    s32 v0;
    if (ConditionOncePerTurn(a0) == 0) {
        v0 = 0;
    } else {
        v0 = (u16)ConditionGravediggerGhoul(a0, a1);
    }
    return v0;
}

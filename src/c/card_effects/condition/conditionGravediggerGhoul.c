#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionGravediggerGhoul(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    s32 v1;
    v0 = *(u8 *)args;
    if (F_0802D1C0((u32)(v0 << 31) >> 31, v0) != 0) {
        v1 = (u16)ConditionDeckHasMatch(args, a1);
    } else {
        v1 = 0;
    }
    return v1;
}

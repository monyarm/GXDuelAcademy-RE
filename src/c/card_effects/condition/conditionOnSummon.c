#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by #5935; Decayed Commander; Don Turtle; Marauding Captain; Metal Reflect Slime; Red Gadget - Stronghold

s32 ConditionOnSummon(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    s32 v1;
    v0 = *(u8 *)args;
    if (CountEmptyFieldSlots((u32)(v0 << 31) >> 31, v0) != 0) {
        v1 = (u16)ConditionCanActivate(args, a1);
    } else {
        v1 = 0;
    }
    return v1;
}

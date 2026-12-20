#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by #5935; Decayed Commander; Don Turtle; Marauding Captain; Metal Reflect Slime; Red Gadget - Stronghold

s32 ConditionOnSummon(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    s32 result;
    v0 = *(u8 *)args;
    if (HasEmptyFieldSlots((u32)(v0 << 31) >> 31)) {
        result = (u16)ConditionCanActivate(args, a1);
    } else {
        result = 0;
    }
    return result;
}

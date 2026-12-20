#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionBazooTheSoulEater(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (ConditionOncePerTurn(args) == 0) {
        v0 = 0;
    } else {
        v0 = (u16)ConditionGravediggerGhoul(args, a1);
    }
    return v0;
}

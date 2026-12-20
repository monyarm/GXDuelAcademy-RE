#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionBazooTheSoulEater(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (ConditionOncePerTurn(args) == 0) {
        result = 0;
    } else {
        result = (u16)ConditionGravediggerGhoul(args, a1);
    }
    return result;
}

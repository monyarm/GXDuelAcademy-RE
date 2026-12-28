#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionBazooTheSoulEater(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (ConditionOncePerTurn(args) == 0) {
        result = 0;
    } else {
        result = (u16)ConditionGravediggerGhoul(args, target);
    }
    return result;
}

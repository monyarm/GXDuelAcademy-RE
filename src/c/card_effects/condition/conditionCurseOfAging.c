#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionCurseOfAging(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (ConditionHandNotEmpty(args) != 0) {
        result = (u16)ConditionSkullDice(args, target);
    } else {
        result = 0;
    }
    return result;
}

#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionCurseOfAging(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (ConditionHandNotEmpty(args) != 0) {
        result = (u16)ConditionSkullDice(args, a1);
    } else {
        result = 0;
    }
    return result;
}

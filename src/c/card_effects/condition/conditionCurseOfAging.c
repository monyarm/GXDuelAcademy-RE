#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionCurseOfAging(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (ConditionHandNotEmpty(args) != 0) {
        v0 = (u16)ConditionSkullDice(args, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

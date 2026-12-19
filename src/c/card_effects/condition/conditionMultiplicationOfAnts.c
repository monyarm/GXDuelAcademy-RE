#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionMultiplicationOfAnts(struct CardEffectArgs *args, u32 a1) {
    if (ConditionCanActivate(args, a1) != 0) {
        if ((s32)CountEmptyFieldSlots(args->player) > 1) return 1;
    }
    return 0;
}

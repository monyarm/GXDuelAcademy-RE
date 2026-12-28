#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionMultiplicationOfAnts(struct CardEffectArgs *args, u32 target) {
    if (ConditionCanActivate(args, target)) {
        if ((s32)CountEmptyFieldSlots(args->player) > 1) return 1;
    }
    return 0;
}

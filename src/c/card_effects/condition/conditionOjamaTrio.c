#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionOjamaTrio(struct CardEffectArgs *args, u32 a1) {
    if (ConditionCanActivate(args, a1) != 0) {
        if ((s32)CountEmptyFieldSlots(1 - (args->player)) > 2) return 1;
    }
    return 0;
}

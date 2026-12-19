#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionAgido(struct CardEffectArgs *args, u32 a1) {
    if (ConditionCanActivate(args, a1) != 0) {
        if (CountEmptyFieldSlots(args->player) != 0) return 1;
    }
    return 0;
}

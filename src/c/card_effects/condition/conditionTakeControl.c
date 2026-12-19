#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTakeControl(struct CardEffectArgs *args) {
    if (F_08010BEC(1 - (args->player)) != 0) {
        if (CountEmptyFieldSlots(args->player) != 0) return 1;
    }
    return 0;
}

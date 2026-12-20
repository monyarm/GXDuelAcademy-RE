#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionGracefulDice(struct CardEffectArgs *args) {
    s32 result;
    if ((s32)F_08010C10(args->player, 1, 0) > 0) {
        result = 1;
    } else {
        result = 0;
    }
    return result;
}

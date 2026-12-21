#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionExiledForce(struct CardEffectArgs *args) {
    if (F_08010814(args->location, 3, args->location) << 16 == 0) return 0;
    return 1;
}

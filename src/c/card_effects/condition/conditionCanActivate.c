#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionCanActivate(struct CardEffectArgs *args) {
    return (u16)CheckPlayerCanActivateEffects(args->player);
}

#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionToonWorld(struct CardEffectArgs *args) {
    return (u16)CanPayLifePoints(args->player, args->location, 250 << 2);
}

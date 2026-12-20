#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionToonWorld(struct CardEffectArgs *args) {
    return (u16)F_08030280(args->player, args->location, 250 << 2);
}

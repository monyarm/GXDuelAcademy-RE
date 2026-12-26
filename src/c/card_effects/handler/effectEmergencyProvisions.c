#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectEmergencyProvisions(struct CardEffectArgs *args) {
    if (!args->negated) GainLifePoints(args->player, args->target_count * 1000);
    return 0;
}

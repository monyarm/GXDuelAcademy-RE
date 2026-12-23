#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectEmergencyProvisions(struct CardEffectArgs *args) {
    s32 v0;
    if (!args->negated) {
        v0 = args->target_count;
        GainLifePoints(args->player, ((u32)(v0 << 28) >> 28) * 124 + ((u32)(v0 << 28) >> 28) << 3);
    }
    return 0;
}

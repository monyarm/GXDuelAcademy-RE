#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectGainLpOnBattleDamage(struct CardEffectArgs *args) {
    if (!args->negated) GainLifePoints(args->player, args->event_value);
    return 0;
}

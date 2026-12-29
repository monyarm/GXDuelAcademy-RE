#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectEmergencyProvisions(struct CardEffectArgs *args)
{
    if (!args->negated) GainLifePoints(args->player, args->target_count * 1000);
    return EFFECT_HANDLER_STEP_DONE;
}

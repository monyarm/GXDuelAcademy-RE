#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGainLpOnBattleDamage(struct CardEffectArgs *args)
{
    if (!args->negated) GainLifePoints(args->player, args->event_value);
    return EFFECT_HANDLER_STEP_DONE;
}

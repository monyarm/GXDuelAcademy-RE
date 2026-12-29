#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectMeteorain(struct CardEffectArgs *args)
{
    if (!args->negated) Duelist[args->player].piercing_damage = 1;
    return EFFECT_HANDLER_STEP_DONE;
}

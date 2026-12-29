#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectMechaDogMarron(struct CardEffectArgs *args)
{
    if (!args->negated) {
        InflictDamage(OPPONENT(args->player), 1000);
        if (args->event_value_2 != LOCATION_NONE) InflictDamage(args->player, 1000);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

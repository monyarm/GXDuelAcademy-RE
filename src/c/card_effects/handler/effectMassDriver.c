#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectMassDriver(struct CardEffectArgs *args)
{
    if (!args->negated && LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP &&
        args->target_count == 1)
        InflictDamage(OPPONENT(args->player), 400);
    return EFFECT_HANDLER_STEP_DONE;
}

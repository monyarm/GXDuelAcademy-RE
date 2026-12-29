#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectUpstartGoblin(struct CardEffectArgs *args)
{
    if (!args->negated) {
        DrawCards(args->player, 1);
        GainLifePoints(OPPONENT(args->player), 1000);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

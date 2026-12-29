#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectNeedleWorm(struct CardEffectArgs *args)
{
    if (!args->negated) MillCards(OPPONENT(args->player), 5, 1);
    return EFFECT_HANDLER_STEP_DONE;
}
/* nothing refers to it */
enum EffectHandlerStep EffectNegatedOnly(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    return EFFECT_HANDLER_STEP_DONE;
}

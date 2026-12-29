#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDiscardOnBattleDamage(struct CardEffectArgs *args)
{
    enum EffectHandlerStep result;
    if (EffectContext.handler_step != EFFECT_HANDLER_STEP_START) {
        result = 0;
    } else {
        RequestRandomDiscard(OPPONENT(args->player), 1, 1);
        result = EFFECT_HANDLER_STEP_10;
    }
    return result;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectTheBistroButcher(struct CardEffectArgs *args)
{
    DrawCards(OPPONENT(args->player), 2);
    return EFFECT_HANDLER_STEP_DONE;
}

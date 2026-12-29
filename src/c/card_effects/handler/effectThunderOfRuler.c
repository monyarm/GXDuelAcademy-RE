#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectThunderOfRuler(struct CardEffectArgs *args)
{
    if (!args->negated) Duelist[OPPONENT(args->player)].skip_battle = 1;
    return EFFECT_HANDLER_STEP_DONE;
}

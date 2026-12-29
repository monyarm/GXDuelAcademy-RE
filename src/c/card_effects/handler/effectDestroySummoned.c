#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDestroySummoned(struct CardEffectArgs *args, s32 target)
{
    if (!args->negated && ConditionOpponentSummon(args, target))
        DestroyCard(args->player, args->event_value, args->location);
    return EFFECT_HANDLER_STEP_DONE;
}

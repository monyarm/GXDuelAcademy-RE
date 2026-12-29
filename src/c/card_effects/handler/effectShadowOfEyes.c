#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectShadowOfEyes(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated && ConditionOpponentSets(args, target))
        ChangeBattlePosition(args->player, args->event_value, 1, 0);
    return EFFECT_HANDLER_STEP_DONE;
}

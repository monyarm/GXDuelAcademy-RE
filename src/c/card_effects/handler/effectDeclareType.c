#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDeclareType(struct CardEffectArgs *args)
{
    if (!args->negated && EffectContext.handler_step == EFFECT_HANDLER_STEP_START &&
        args->target_count == 1 && args->targets[0]) {
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_EFFECT_VALUE), args->location,
                          args->targets[0]);
        return EFFECT_HANDLER_STEP_127;
    }
    return 0;
}

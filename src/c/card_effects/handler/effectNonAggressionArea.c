#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectNonAggressionArea(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        if (!args->player) {
            action = ACTION_PLAYER_1 | ACTION_LIMIT_NEXT_SUMMONS;
        } else {
            action = ACTION_LIMIT_NEXT_SUMMONS;
        }
        QueueActionParams(action, 5, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

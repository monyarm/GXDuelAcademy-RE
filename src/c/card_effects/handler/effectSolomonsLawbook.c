#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSolomonsLawbook(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_SKIP_STANDBY;
        } else {
            action = ACTION_SKIP_STANDBY;
        }
        QueueActionParam(action, 1);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

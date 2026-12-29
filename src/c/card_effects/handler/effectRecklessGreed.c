#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectRecklessGreed(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        DrawCards(args->player, 2);
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_SKIP_DRAW;
        } else {
            action = ACTION_SKIP_DRAW;
        }
        QueueActionParams(action, 1, 2);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

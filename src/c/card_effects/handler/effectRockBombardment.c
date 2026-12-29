#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectRockBombardment(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        InflictDamage(OPPONENT(args->player), 500);
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

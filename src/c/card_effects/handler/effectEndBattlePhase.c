#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectEndBattlePhase(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_END_BATTLE;
        } else {
            action = ACTION_END_BATTLE;
        }
        QueueActionParams(action, 0, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

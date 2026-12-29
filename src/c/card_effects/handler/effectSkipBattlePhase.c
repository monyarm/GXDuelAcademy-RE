#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSkipBattlePhase(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->player) {
        action = ACTION_PLAYER_1 | ACTION_SKIP_BATTLE;
    } else {
        action = ACTION_SKIP_BATTLE;
    }
    QueueActionParam(action, 1);
    return EFFECT_HANDLER_STEP_DONE;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGearGolemTheMovingFortress(struct CardEffectArgs *args)
{
    enum Action action;
    if (args->player) {
        action = ACTION_PLAYER_1 | ACTION_SET_CARD_FLAG;
    } else {
        action = ACTION_SET_CARD_FLAG;
    }
    QueueActionParams(action, args->location, 14);
    return EFFECT_HANDLER_STEP_DONE;
}

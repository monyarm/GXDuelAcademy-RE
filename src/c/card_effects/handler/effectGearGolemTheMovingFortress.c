#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectGearGolemTheMovingFortress(struct CardEffectArgs *args) {
    s32 action;
    if (args->player != 0) {
        action = ACTION_PLAYER_1 | ACTION_TAKE_CONTROL;
    } else {
        action = ACTION_TAKE_CONTROL;
    }
    QueueActionParams(action, args->location, 14);
    return 0;
}

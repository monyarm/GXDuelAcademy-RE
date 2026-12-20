#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Emes the Infinity; Satellite Cannon

s32 EffectGainAtk(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_PLAYER(args) != 0) {
        action = ACTION_PLAYER_1 | ACTION_INCREMENT_TURN_COUNTER;
    } else {
        action = ACTION_INCREMENT_TURN_COUNTER;
    }
    QueueActionParam(action, args->location);
    if (CARD_EFFECT_ARGS_PLAYER(args) != 0) {
        action = ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD;
    } else {
        action = ACTION_REFRESH_SELECTED_CARD;
    }
    QueueActionParam(action, args->location);
    return 0;
}

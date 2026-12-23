#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Emes the Infinity; Satellite Cannon

s32 EffectGainAtk(struct CardEffectArgs *args) {
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_INCREMENT_TURN_COUNTER), args->location);
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
    return 0;
}

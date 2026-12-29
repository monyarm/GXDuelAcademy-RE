#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectSkipBattlePhase(struct CardEffectArgs *args) {
    enum Action action;
    if (!args->player) {
        action = ACTION_PLAYER_1 | ACTION_SKIP_BATTLE;
    } else {
        action = ACTION_SKIP_BATTLE;
    }
    QueueActionParam(action, 1);
    return 0;
}

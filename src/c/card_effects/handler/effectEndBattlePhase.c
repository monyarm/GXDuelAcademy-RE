#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectEndBattlePhase(struct CardEffectArgs *args) {
    enum Action action;
    if (!args->negated) {
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_END_BATTLE;
        } else {
            action = ACTION_END_BATTLE;
        }
        QueueActionParams(action, 0, 0);
    }
    return 0;
}

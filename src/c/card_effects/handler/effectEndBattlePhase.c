#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectEndBattlePhase(struct CardEffectArgs *args) {
    s32 action;
    if (!args->negated) {
        if (args->player != 0) {
            action = ACTION_PLAYER_1 | ACTION_END_BATTLE;
        } else {
            action = ACTION_END_BATTLE;
        }
        QueueActionParams(action, 0, 0);
    }
    return 0;
}

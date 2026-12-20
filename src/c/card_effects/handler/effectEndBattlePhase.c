#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectEndBattlePhase(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player != 0) {
            action = ACTION_PLAYER_1 | ACTION_END_BATTLE;
        } else {
            action = ACTION_END_BATTLE;
        }
        QueueActionParams(action, 0, 0);
    }
    return 0;
}

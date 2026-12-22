#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectNonAggressionArea(struct CardEffectArgs *args) {
    s32 action;
    if (!args->negated) {
        if (args->player == 0) {
            action = ACTION_PLAYER_1 | ACTION_UNK_52;
        } else {
            action = ACTION_UNK_52;
        }
        QueueActionParams(action, 5, 0);
    }
    return 0;
}

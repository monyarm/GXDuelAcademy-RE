#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectNonAggressionArea(struct CardEffectArgs *args) {
    s32 action;
    if (!args->negated) {
        if (!args->player) {
            action = ACTION_PLAYER_1 | ACTION_LIMIT_NEXT_SUMMONS;
        } else {
            action = ACTION_LIMIT_NEXT_SUMMONS;
        }
        QueueActionParams(action, 5, 0);
    }
    return 0;
}

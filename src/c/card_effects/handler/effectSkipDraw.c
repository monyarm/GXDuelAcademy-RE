#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectSkipDraw(struct CardEffectArgs *args) {
    enum Action action;
    if (!args->negated) {
        if (!args->player) {
            action = ACTION_PLAYER_1 | ACTION_SKIP_DRAW;
        } else {
            action = ACTION_SKIP_DRAW;
        }
        QueueActionParams(action, 1, 1);
    }
    return 0;
}

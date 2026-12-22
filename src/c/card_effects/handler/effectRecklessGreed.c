#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectRecklessGreed(struct CardEffectArgs *args) {
    s32 action;
    if (!args->negated) {
        DrawCards(args->player, 2);
        if (args->player != 0) {
            action = ACTION_PLAYER_1 | ACTION_SKIP_DRAW;
        } else {
            action = ACTION_SKIP_DRAW;
        }
        QueueActionParams(action, 1, 2);
    }
    return 0;
}

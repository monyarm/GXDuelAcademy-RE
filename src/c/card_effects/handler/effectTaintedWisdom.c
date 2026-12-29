#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectTaintedWisdom(struct CardEffectArgs *args) {
    enum Action action;
    if (!args->negated) {
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return 0;
}

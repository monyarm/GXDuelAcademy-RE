#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectRockBombardment(struct CardEffectArgs *args) {
    s32 action;
    if (!args->negated) {
        InflictDamage(OPPONENT(args->player), 500);
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return 0;
}

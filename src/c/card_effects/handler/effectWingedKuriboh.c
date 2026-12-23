#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectWingedKuriboh(struct CardEffectArgs *args) {
    s32 action;
    if (!args->negated) {
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_CARD_EFFECT;
        } else {
            action = ACTION_CARD_EFFECT;
        }
        QueueActionParams(action, CARD_WINGED_KURIBOH, 1);
    }
    return 0;
}

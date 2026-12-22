#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectWingedKuriboh(struct CardEffectArgs *args) {
    s32 action;
    if (!args->negated) {
        if (args->player != 0) {
            action = ACTION_PLAYER_1 | ACTION_CARD_EFFECT;
        } else {
            action = ACTION_CARD_EFFECT;
        }
        QueueActionParams(action, 6314, 1);
    }
    return 0;
}

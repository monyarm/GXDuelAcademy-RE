#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectSolomonsLawbook(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player != 0) {
            action = ACTION_PLAYER_1 | ACTION_SKIP_STANDBY;
        } else {
            action = ACTION_SKIP_STANDBY;
        }
        QueueActionParam(action, 1);
    }
    return 0;
}

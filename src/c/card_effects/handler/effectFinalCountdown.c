#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 EffectFinalCountdown(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player != 0) {
            action = 32822;
        } else {
            action = 54;
        }
        QueueActionParams(action, CARD_FINAL_COUNTDOWN, 1);
    }
    return 0;
}

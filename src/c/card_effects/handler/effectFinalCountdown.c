#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 EffectFinalCountdown(struct CardEffectArgs *args) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player != 0) {
            v0 = 32822;
        } else {
            v0 = 54;
        }
        DrawDialogueNumber(v0, CARD_FINAL_COUNTDOWN, 1);
    }
    return 0;
}

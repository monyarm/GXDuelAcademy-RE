#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectTaintedWisdom(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player != 0) {
            action = 32804;
        } else {
            action = 36;
        }
        QueueAction(action);
    }
    return 0;
}

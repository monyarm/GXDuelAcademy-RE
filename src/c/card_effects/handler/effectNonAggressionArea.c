#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectNonAggressionArea(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player == 0) {
            action = 32820;
        } else {
            action = 52;
        }
        QueueActionParams(action, 5, 0);
    }
    return 0;
}

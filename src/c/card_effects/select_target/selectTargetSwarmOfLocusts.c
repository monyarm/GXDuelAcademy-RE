#include "global.h"
#include "structs/CardEffectArgs.h"

/* same code as SelectTargetFlip */
s32 SelectTargetDustTornado(struct CardEffectArgs *args, s32 target);

s32 SelectTargetSwarmOfLocusts(struct CardEffectArgs *args, s32 target) {
    s32 result;
    if (args->event == CARD_EFFECT_EVENT_FLIP_SUMMONED) {
        result = (u16)SelectTargetDustTornado(args, target);
    } else {
        args->target_count = 0;
        result = 1;
    }
    return result;
}

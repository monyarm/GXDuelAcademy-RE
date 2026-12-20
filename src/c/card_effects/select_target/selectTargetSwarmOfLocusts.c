#include "global.h"
#include "structs/CardEffectArgs.h"

/* same code as SelectTargetFlip */
s32 SelectTargetDustTornado(struct CardEffectArgs *args, s32 target);

s32 SelectTargetSwarmOfLocusts(struct CardEffectArgs *args, s32 target) {
    s32 result;
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP_SUMMONED)) {
        result = (u16)SelectTargetDustTornado(args, target);
    } else {
        CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args);
        result = 1;
    }
    return result;
}

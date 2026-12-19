#include "global.h"
#include "structs/CardEffectArgs.h"

/* same code as SelectTargetFlip */
s32 SelectTargetDustTornado(struct CardEffectArgs *args, s32 target);

s32 SelectTargetSwarmOfLocusts(struct CardEffectArgs *args, s32 target) {
    s32 v0;
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP)) {
        v0 = (u16)SelectTargetDustTornado(args, target);
    } else {
        args->unk_8 = (s8)args->unk_8 & -0x10;
        v0 = 1;
    }
    return v0;
}

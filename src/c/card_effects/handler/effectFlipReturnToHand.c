#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectFlipReturnToHand(struct CardEffectArgs *args, u32 target) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) != 0) {
        return 0;
    } else {
        if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP)) {
            v0 = EffectReturnToHand(args, target);
        } else {
            v0 = EffectTurnFaceDown(args, target);
        }
        return (u16)v0;
    }
}

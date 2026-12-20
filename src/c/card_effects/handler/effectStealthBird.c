#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectStealthBird(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) != 0) {
        return 0;
    } else {
        if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP_SUMMONED)) {
            v0 = EffectBurn(args, a1);
        } else {
            v0 = EffectTurnFaceDown(args, a1);
        }
        return (u16)v0;
    }
}

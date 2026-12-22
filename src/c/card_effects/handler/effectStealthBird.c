#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectStealthBird(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (args->negated) {
        return 0;
    } else {
        if (args->event == CARD_EFFECT_EVENT_FLIP_SUMMONED) {
            v0 = EffectBurn(args, a1);
        } else {
            v0 = EffectTurnFaceDown(args, a1);
        }
        return (u16)v0;
    }
}

#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectDesLacooda(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (args->negated) {
        return 0;
    } else {
        if (args->event == CARD_EFFECT_EVENT_FLIP_SUMMONED) {
            result = EffectDraw(args, target);
        } else {
            result = EffectTurnFaceDown(args, target);
        }
        return (u16)result;
    }
}

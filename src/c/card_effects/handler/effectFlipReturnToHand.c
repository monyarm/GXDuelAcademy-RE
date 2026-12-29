#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

EffectHandlerStep16 EffectFlipReturnToHand(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (args->negated) {
        return EFFECT_HANDLER_STEP_DONE;
    } else {
        if (args->event == CARD_EFFECT_EVENT_FLIP_SUMMONED) {
            result = EffectReturnToHand(args, target);
        } else {
            result = EffectTurnFaceDown(args, target);
        }
        return (EffectHandlerStep16)result;
    }
}

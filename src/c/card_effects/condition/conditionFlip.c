#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Des Lacooda; Golem Sentry; Guardian Sphinx; Guardian Statue; Medusa Worm; Stealth Bird

s32 ConditionFlip(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (!CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP_SUMMONED)) {
        result = (u16)ConditionTurnFaceDown(args, target, args, target);
    } else {
        result = 1;
    }
    return result;
}

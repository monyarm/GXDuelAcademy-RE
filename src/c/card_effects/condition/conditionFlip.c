#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Des Lacooda; Golem Sentry; Guardian Sphinx; Guardian Statue; Medusa Worm; Stealth Bird

s32 ConditionFlip(struct CardEffectArgs *args, u32 target) {
    s32 v0;
    if (!CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP)) {
        v0 = (u16)ConditionTurnFaceDown(args, target, args, target);
    } else {
        v0 = 1;
    }
    return v0;
}

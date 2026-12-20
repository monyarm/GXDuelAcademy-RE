#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Golem Sentry; Guardian Statue; Medusa Worm; Swarm of Scarabs
s32 SelectTargetOpponentMonster(struct CardEffectArgs *args, s32 target);

s32 SelectTargetFlip(struct CardEffectArgs *args, s32 target) {
    s32 result;
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP_SUMMONED)) {
        result = (u16)SelectTargetOpponentMonster(args, target);
    } else {
        CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args);
        result = 1;
    }
    return result;
}

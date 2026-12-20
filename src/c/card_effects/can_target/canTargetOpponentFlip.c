#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Golem Sentry; Guardian Statue; Medusa Worm; Swarm of Scarabs

s32 CanTargetOpponentFlip(struct CardEffectArgs *args, u16 target) {
    s32 result;
    if (!CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_FLIP_SUMMONED)) {
        result = 1;
    } else {
        result = (u16)CanTargetOpponentMonster(args, target);
    }
    return result;
}

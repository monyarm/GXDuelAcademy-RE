#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Emes the Infinity; Satellite Cannon

s32 EffectGainAtk(struct CardEffectArgs *args) {
    s32 v0;
    s32 action;
    v0 = 1;
    if ((v0 & CARD_EFFECT_ARGS_PLAYER(args)) != 0) {
        action = 32832;
    } else {
        action = 64;
    }
    QueueActionParam(action, args->location);
    if ((v0 & CARD_EFFECT_ARGS_PLAYER(args)) != 0) {
        action = 32769;
    } else {
        action = 1;
    }
    QueueActionParam(action, args->location);
    return 0;
}

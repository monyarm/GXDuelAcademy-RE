#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CanTargetEquip();
s32 CanTargetMaskOfTheAccursed(struct CardEffectArgs *args, u16 target) {
    s32 result;
    if (!CARD_EFFECT_ARGS_IS(args, 6, STANDBY_PHASE)) {
        result = (u16)CanTargetEquip(args, target, args, target);
    } else {
        result = 1;
    }
    return result;
}

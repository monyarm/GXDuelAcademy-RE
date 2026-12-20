#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CanTargetEquip();
s32 CanTargetMaskOfTheAccursed(struct CardEffectArgs *args, u16 target) {
    s32 v0;
    if (!CARD_EFFECT_ARGS_IS(args, 6, 2)) {
        v0 = (u16)CanTargetEquip(args, target, args, target);
    } else {
        v0 = 1;
    }
    return v0;
}

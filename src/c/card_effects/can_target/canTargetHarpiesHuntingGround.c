#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CanTargetHarpiesHuntingGround(struct CardEffectArgs *args, u16 target) {
    if (CARD_EFFECT_ARGS_SUB_EVENT_IS(args, 6) && target != args->location) {
        return (u16)CanTargetSpellTrap(args, target);
    } else {
        return 1;
    }
}

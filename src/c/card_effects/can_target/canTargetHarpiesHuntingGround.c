#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CanTargetHarpiesHuntingGround(struct CardEffectArgs *args, u16 target) {
    if (args->sub_event == 6 && target != args->location) {
        return (u16)CanTargetSpellTrap(args, target);
    } else {
        return 1;
    }
}

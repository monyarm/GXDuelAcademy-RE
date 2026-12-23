#include "global.h"
#include "structs/CardEffectArgs.h"

s32 SelectTargetHarpiesHuntingGround(struct CardEffectArgs *args, u32 target) {
    if (args->sub_event != 6) return 1;
    return (u16)SelectTargetSpellTrap(args, target);
}

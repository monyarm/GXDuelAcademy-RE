#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CanTargetHarpiesHuntingGround(struct CardEffectArgs *args, u16 target) {
    if (args->origin == ORIGIN_FACE_UP && target != args->location) {
        return (u16)CanTargetSpellTrap(args, target);
    } else {
        return 1;
    }
}

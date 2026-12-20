#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CanBanishFromGraveyard(u32 player);

s32 ConditionGravediggerGhoul(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (CanBanishFromGraveyard(args->player)) {
        result = (u16)ConditionDeckHasMatch(args, a1);
    } else {
        result = 0;
    }
    return result;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionDimensionDistortion(struct CardEffectArgs *args, u32 target) {
    if (Duelist[args->player].graveyard_count != 0) return 0;
    if (CountEmptyFieldSlots(args->player) == 0) return 0;
    if (ConditionCanActivate(args, target) == 0) return 0;
    return (u16)ConditionDeckHasMatch(args, target);
}

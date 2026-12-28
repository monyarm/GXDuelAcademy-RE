#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionStrayLambs(struct CardEffectArgs *args, u32 target) {
    if (Duelist[args->player].has_normal_summoned) return 0;
    if (Duelist[args->player].has_special_summoned) return 0;
    if (CountEmptyFieldSlots(args->player) <= 1) return 0;
    return (u16)ConditionCanActivate(args, target);
}

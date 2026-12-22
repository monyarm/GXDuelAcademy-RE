#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionDarkMagicCurtain(struct CardEffectArgs *args, u32 a1) {
    if (Duelist[args->player].has_normal_summoned) return 0;
    if (Duelist[args->player].has_special_summoned) return 0;
    if (!(u16)ConditionOnSummon(args, a1)) return 0;
    return (u16)ConditionDeckHasMatch(args, a1);
}

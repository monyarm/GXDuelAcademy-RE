#include "global.h"
#include "structs/CardEffectArgs.h"

u16 ConditionOnSummon(struct CardEffectArgs *args, u32 target);
s32 ConditionGraveyardHasMonster(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (ConditionOnSummon(args, target)) {
        result = (u16)ConditionDeckHasMatch(args, target);
    } else {
        result = 0;
    }
    return result;
}

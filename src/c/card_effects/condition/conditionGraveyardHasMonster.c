#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionGraveyardHasMonster(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (ConditionOnSummon(args, a1) << 16 != 0) {
        result = (u16)ConditionDeckHasMatch(args, a1);
    } else {
        result = 0;
    }
    return result;
}

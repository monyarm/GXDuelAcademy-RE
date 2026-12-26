#include "global.h"
#include "structs/CardEffectArgs.h"

u16 ConditionOnSummon(struct CardEffectArgs *args, u32 target);
s32 ConditionGraveyardHasMonster(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (ConditionOnSummon(args, a1)) {
        result = (u16)ConditionDeckHasMatch(args, a1);
    } else {
        result = 0;
    }
    return result;
}

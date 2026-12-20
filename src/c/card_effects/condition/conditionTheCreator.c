#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTheCreator(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (ConditionOncePerTurn(args, a1) != 0) {
        result = (u16)ConditionGraveyardHasMonster(args, a1);
    } else {
        result = 0;
    }
    return result;
}

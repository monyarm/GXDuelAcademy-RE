#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTheCreator(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (ConditionOncePerTurn(args, target) != 0) {
        result = (u16)ConditionGraveyardHasMonster(args, target);
    } else {
        result = 0;
    }
    return result;
}

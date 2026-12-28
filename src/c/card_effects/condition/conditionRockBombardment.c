#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionRockBombardment(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (ConditionSendToGraveyard(args, target) != 0) {
        result = (u16)ConditionDeckHasMatch(args, target);
    } else {
        result = 0;
    }
    return result;
}

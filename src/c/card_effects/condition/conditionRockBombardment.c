#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionRockBombardment(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (ConditionSendToGraveyard(args, a1) != 0) {
        result = (u16)ConditionDeckHasMatch(args, a1);
    } else {
        result = 0;
    }
    return result;
}

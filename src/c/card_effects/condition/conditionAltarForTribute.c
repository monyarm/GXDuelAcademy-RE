#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Altar for Tribute; Ultimate Baseball Kid

s32 ConditionAltarForTribute(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (ConditionSendToGraveyard(args, target) != 0) {
        result = (u16)ConditionHasTribute(args, target);
    } else {
        result = 0;
    }
    return result;
}

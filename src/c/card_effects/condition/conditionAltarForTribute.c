#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Altar for Tribute; Ultimate Baseball Kid

s32 ConditionAltarForTribute(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (ConditionSendToGraveyard(args, a1) != 0) {
        v0 = (u16)ConditionHasTribute(args, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

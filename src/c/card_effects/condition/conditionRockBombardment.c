#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionRockBombardment(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (ConditionSendToGraveyard(args, a1) != 0) {
        v0 = (u16)ConditionDeckHasMatch(args, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

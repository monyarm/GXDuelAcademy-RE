#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionChaosSorcerer(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (TestCardFlagAt(args->location, 12) << 16 == 0) {
        v0 = (u16)ConditionOncePerTurn(args, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

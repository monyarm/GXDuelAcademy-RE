#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBottomlessTrapHole(struct CardEffectArgs *a0, s32 a1) {
    if (!(a0->unk_2 & 8) && ConditionBottomlessTrapHole(a0, a1)) {
        CleanupCardActions();
        SendCardToGraveyard(a0->unk_4, a0->player << 15 | 66, a0->location);
        ProcessCardActions();
    }
    return 0;
}

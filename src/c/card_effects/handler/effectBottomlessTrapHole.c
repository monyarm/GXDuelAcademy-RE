#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBottomlessTrapHole(struct CardEffectArgs *a0, s32 a1) {
    if (!(a0->unk_2 & 8) && ConditionBottomlessTrapHole(a0, a1)) {
        CleanupCardActions();
        SendCardToGraveyard(a0->unk_4, a0->unk_0_0 << 15 | 66, a0->unk_0_1);
        ProcessCardActions();
    }
    return 0;
}

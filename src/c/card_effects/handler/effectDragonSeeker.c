#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectDragonSeeker(struct CardEffectArgs *a0) {
    if (!(a0->unk_2 & 8) && (a0->unk_8 & 15) == 1 && CanTargetDragonSeeker(a0, a0->unk_9))
        F_080184C0(a0->unk_0_0, a0->unk_9, a0->unk_0_1);
    return 0;
}

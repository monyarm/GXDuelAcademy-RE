#include "global.h"

s32 F_0803B2F4(struct CardEffectArgs *a0) {
    if (!(a0->unk_2 & 8) && (a0->unk_8 & 15) == 1 && F_0802A1B8(a0, a0->unk_9))
        F_080184C0(a0->unk_0_0, a0->unk_9, a0->unk_0_1);
    return 0;
}

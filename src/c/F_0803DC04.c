#include "global.h"

s32 F_0803DC04(struct CardEffectArgs *a0, s32 a1) {
    if (!(a0->unk_2 & 8) && F_08032470(a0, a1))
        F_080184C0(a0->unk_0_0, a0->unk_4, a0->unk_0_1);
    return 0;
}

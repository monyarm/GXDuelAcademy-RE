#include "global.h"

s32 F_0803DC38(struct CardEffectArgs *a0) {
    if (!(a0->unk_2 & 8) && (a0->unk_8 & 15) == 1 && F_080616B8(a0, a0->unk_9)) {
        CleanupCardActions();
        SendCardToGraveyard(a0->unk_9, (a0->unk_0_0 & 1) << 15 | 65, a0->unk_0_1);
        ProcessCardActions();
    }
    return 0;
}

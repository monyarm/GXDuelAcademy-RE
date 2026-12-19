#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectRemoveTrap(struct CardEffectArgs *a0) {
    if (!(a0->unk_2 & 8) && (a0->unk_8 & 15) == 1 && CallCanTarget(a0, a0->unk_9)) {
        CleanupCardActions();
        SendCardToGraveyard(a0->unk_9, (a0->player & 1) << 15 | 65, a0->location);
        ProcessCardActions();
    }
    return 0;
}

#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectTempStatBoost(struct CardEffectArgs *a0) {
    u8 n, idx;
    if (a0->unk_2 & 8) return 0;
    n = a0->unk_8 & 15;
    if (n != 1) return 0;
    idx = a0->unk_9;
    if (CallCanTarget(a0, idx)) {
        F_0801A5BC(a0->player, a0->location, idx, 4);
        QueueActionParam(a0->player ? 0x8003 : 3, idx);
    }
    return 0;
}

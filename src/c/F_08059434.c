#include "global.h"
#include "structs/EffectContext.h"

s32 F_08059434(u16 a0) {
    if ((EffectContext.unk_7CC_0 && EffectContext.chain.initial_length > 1) ||
        (a0 && EffectContext.unk_2D4[1].unk_14))
        return 1;
    return 0;
}

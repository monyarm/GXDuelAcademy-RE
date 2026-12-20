#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectFusionGate(struct CardEffectArgs *args, u32 a1) {
    u16 v0;
    if (!CARD_EFFECT_ARGS_UNK_0_9_IS(args, 6)) {
        v0 = EffectFieldSpell(args);
    } else {
        v0 = EffectFusionSummon(args, a1);
    }
    return v0;
}

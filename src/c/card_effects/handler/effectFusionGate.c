#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectFusionGate(struct CardEffectArgs *args, u32 a1) {
    u16 result;
    if (!CARD_EFFECT_ARGS_SUB_EVENT_IS(args, 6)) {
        result = EffectFieldSpell(args);
    } else {
        result = EffectFusionSummon(args, a1);
    }
    return result;
}

#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

EffectHandlerStep16 EffectFusionGate(struct CardEffectArgs *args, u32 target) {
    if (args->origin == ORIGIN_FACE_UP) return (EffectHandlerStep16)EffectFusionSummon(args, target);
    return (EffectHandlerStep16)EffectFieldSpell(args);
}

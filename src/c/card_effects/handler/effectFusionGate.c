#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectFusionGate(struct CardEffectArgs *args, u32 target) {
    if (args->origin == ORIGIN_FACE_UP) return (u16)EffectFusionSummon(args, target);
    return (u16)EffectFieldSpell(args);
}

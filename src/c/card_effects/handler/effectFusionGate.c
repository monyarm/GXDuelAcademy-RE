#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectFusionGate(struct CardEffectArgs *args, u32 a1) {
    if (args->origin == ORIGIN_FACE_UP) return (u16)EffectFusionSummon(args, a1);
    return (u16)EffectFieldSpell(args);
}

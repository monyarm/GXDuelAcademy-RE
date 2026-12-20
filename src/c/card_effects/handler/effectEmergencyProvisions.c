#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectEmergencyProvisions(struct CardEffectArgs *args) {
    s32 v0;
    if (BIT(args->unk_2, 3) == 0) {
        v0 = args->unk_8;
        GainLifePoints(args->player, ((u32)(v0 << 28) >> 28) * 124 + ((u32)(v0 << 28) >> 28) << 3);
    }
    return 0;
}

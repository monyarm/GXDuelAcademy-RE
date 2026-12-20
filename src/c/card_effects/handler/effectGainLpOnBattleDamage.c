#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectGainLpOnBattleDamage(struct CardEffectArgs *args) {
    if (BIT(args->unk_2, 3) == 0) GainLifePoints(args->player, args->unk_4);
    return 0;
}

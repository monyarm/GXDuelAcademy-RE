#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectGainLpOnBattleDamage(struct CardEffectArgs *args) {
    if (BIT(args->unk_2, 3) == 0) F_0801AD6C(args->player, args->unk_4);
    return 0;
}

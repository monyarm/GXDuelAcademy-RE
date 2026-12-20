#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectGainLpOnBattleDamage(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) GainLifePoints(args->player, args->unk_4);
    return 0;
}

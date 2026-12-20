#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectGranadora(struct CardEffectArgs *args) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        v0 = args->unk_0_9;
        if (v0 != 3) {
            if (v0 == 4) InflictDamage(args->player, 2000);
        } else {
            GainLifePoints(args->player, 1000);
        }
    }
    return 0;
}

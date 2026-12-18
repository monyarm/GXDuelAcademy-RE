#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectDestroySummoned(struct CardEffectArgs *a0, s32 a1) {
    if (!(a0->unk_2 & 8) && ConditionOpponentSummon(a0, a1))
        F_080184C0(a0->unk_0_0, a0->unk_4, a0->unk_0_1);
    return 0;
}

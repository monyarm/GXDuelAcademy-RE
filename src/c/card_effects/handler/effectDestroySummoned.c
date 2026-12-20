#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectDestroySummoned(struct CardEffectArgs *a0, s32 a1) {
    if (!(a0->unk_2 & 8) && ConditionOpponentSummon(a0, a1)) DestroyCard(a0->player, a0->unk_4, a0->location);
    return 0;
}

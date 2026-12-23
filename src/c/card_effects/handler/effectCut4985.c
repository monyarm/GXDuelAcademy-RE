#include "global.h"
#include "structs/CardEffectArgs.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectCut4985(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1) return 0;
    return 0;
}

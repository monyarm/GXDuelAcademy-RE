#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 ConditionRayOfHope(struct CardEffectArgs *args) {
    if ((s32)CountEffectCandidates(args->player, CARD_RAY_OF_HOPE, 0) <= 1) {
        return 0;
    } else {
        return 1;
    }
}

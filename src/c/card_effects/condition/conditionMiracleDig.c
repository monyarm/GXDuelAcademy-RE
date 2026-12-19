#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 ConditionMiracleDig(struct CardEffectArgs *args) {
    if (ConditionSendToGraveyard() != 0) {
        if ((s32)CountEffectCandidates(args->player, CARD_MIRACLE_DIG, 0) > 4) return 1;
    }
    return 0;
}

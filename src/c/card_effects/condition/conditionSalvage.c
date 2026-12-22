#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionSalvage(struct CardEffectArgs *args) {
    if ((s32)CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0) <=
        1)
        return 0;
    return 1;
}

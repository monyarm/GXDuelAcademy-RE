#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CountEffectCandidates(u32 player, enum CardId card, u32 list);

/* Fusion Recovery: needs both a Polymerization (list 1) and a fusion material monster (list 2) */
s32 ConditionFusionRecovery(struct CardEffectArgs *args) {
    if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 1) &&
        CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 2))
        return 1;
    return 0;
}

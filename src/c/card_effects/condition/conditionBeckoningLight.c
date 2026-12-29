#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionSendToGraveyard(struct CardEffectArgs *args, u32 target);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);

/* Beckoning Light: a hand, and as many cards to take back from the Graveyard */
s32 ConditionBeckoningLight(struct CardEffectArgs *args, u32 target) {
    if (Duelist[args->player].hand_count != 0 && ConditionSendToGraveyard(args, target) &&
        CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                              args->location) >= Duelist[args->player].hand_count)
        return 1;
    return 0;
}

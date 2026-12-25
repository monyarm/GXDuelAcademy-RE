#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// used only by cut card 5133 (Magic Drain); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5133(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    if (target == NULL) return 0;
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) != TYPE_SPELL) return 0;
    if (card_number_to_id[LOCATION_CARD(target->location).card] == CARD_ORD_5246) return 0;
    return 1;
}

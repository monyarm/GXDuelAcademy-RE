#include "global.h"
#include "card_predicates/targets_graveyard_cases.inc"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// used only by cut card 5851 (Big Burn); names from the Konami card id (YGOPRODeck)
s32 ConditionCut5851(struct CardEffectArgs *args, struct CardEffectArgs *chained) {
    if (!chained) return 0;
    if (chained->player == args->player) return 0;
    switch (card_number_to_id[LOCATION_CARD(chained->location).card]) {
        TARGETS_GRAVEYARD_CASES
        return 1;
    }
    return 0;
}

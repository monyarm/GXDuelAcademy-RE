#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Aswan Apparition; Dark Flare Knight; Dark Magician of Chaos; Emblem of Dragon Destroyer; Fusion Sage; Iron Blacksmith Kotetsu */
s32 ConditionDeckHasMatch(struct CardEffectArgs *args) {
    if ((s32)CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0) ==
        0)
        return 0;
    return 1;
}

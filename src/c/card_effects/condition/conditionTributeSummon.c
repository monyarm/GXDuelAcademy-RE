#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Dedication through Light and Darkness; Knight's Title; Ultra Evolution Pill */
s32 ConditionTributeSummon(struct CardEffectArgs *args) {
    if (ConditionCanActivate(args) != 0 &&
        CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0) != 0)
        return 1;
    return 0;
}

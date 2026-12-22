#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetTranscendentWings(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE || (LOCATION_SLOT(target) >= 100 && LOCATION_SLOT(target) <= 126)) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player ||
        LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER ||
        card_number_to_id[LOCATION_CARD(target).card] != CARD_WINGED_KURIBOH)
        return 0;
    return 1;
}

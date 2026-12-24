#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectReturnAttacker(struct CardEffectArgs *args) {
    CleanupCardActions();
    if (LOCATION_SLOT(LOCATION_CARD(args->event_value).zone) == ZONE_MONSTER)
        SendCardToGraveyard(args->event_value, CARD_DESTINATION_HAND, args->location);
    ProcessCardActions();
    return 0;
}

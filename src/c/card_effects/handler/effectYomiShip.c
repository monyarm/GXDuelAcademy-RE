#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectYomiShip(struct CardEffectArgs *args)
{
    if (!args->negated) {
        CleanupCardActions();
        if (LOCATION_SLOT(LOCATION_CARD(args->event_value).zone) == ZONE_MONSTER)
            SendCardToGraveyard(args->event_value,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
        if (LOCATION_SLOT(LOCATION_CARD(args->event_value_2).zone) == ZONE_MONSTER)
            SendCardToGraveyard(args->event_value_2,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}

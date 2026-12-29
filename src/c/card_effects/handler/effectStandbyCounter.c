#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectStandbyCounter(struct CardEffectArgs *args)
{
    if (args->origin == ORIGIN_MONSTER && args->event == 2) {

        if (LOCATION_PLAYER(LOCATION_CARD(args->location).zone) == DUEL_FIELD->select.turn_player &&
            LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER) {
            /* the original tests the location where every other handler tests the player */
            QueueActionParam(PLAYER_ACTION(args->location, ACTION_INCREMENT_TURN_COUNTER), args->location);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGainAtkPerDestroyed(struct CardEffectArgs *args)
{
    if (!args->negated && PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_MONSTER) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_INCREMENT_TURN_COUNTER), args->location);
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

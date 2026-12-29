#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectKarateMan(struct CardEffectArgs *args)
{
    if (!args->negated && PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_MONSTER) {
        if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
            QueueUseOncePerTurnEffect(args->location);
            return EFFECT_HANDLER_STEP_127;
        }
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
    }
    return 0;
}

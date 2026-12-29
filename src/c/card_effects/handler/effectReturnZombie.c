#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectReturnZombie(struct CardEffectArgs *args)
{

    if (args->player == DUEL_FIELD->select.turn_player && DUEL_FIELD->select.phase == PHASE_STANDBY &&
        args->event == 2) {

        if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_GRAVEYARD)
            MoveCardToHand(args->player, args->location, args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

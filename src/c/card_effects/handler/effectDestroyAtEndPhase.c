#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDestroyAtEndPhase(struct CardEffectArgs *args)
{
    switch (LOCATION_SLOT(LOCATION_CARD(args->event_value_2).zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            QueueActionParam(ACTION_REFRESH_SELECTED_CARD, args->event_value_2);
            if (!LOCATION_CARD(args->event_value_2).lifetime)
                QueueActionParams(ACTION_SET_LIFETIME, args->event_value_2, 5);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSlateWarrior(struct CardEffectArgs *args)
{
    switch (args->origin) {
        case ORIGIN_MONSTER:
            if (args->negated) return EFFECT_HANDLER_STEP_DONE;
            if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER)
                return EFFECT_HANDLER_STEP_DONE;
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT);
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
            return EFFECT_HANDLER_STEP_DONE;
        case ORIGIN_GRAVEYARD:
            if (LOCATION_SLOT(LOCATION_CARD((u8)args->event_value).zone) != ZONE_MONSTER)
                return EFFECT_HANDLER_STEP_DONE;
            QueueLinkCardOrZone(args->player, args->location, (u8)args->event_value, CARD_LINK_FOR_GOOD);
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD),
                             (u8)args->event_value);
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}

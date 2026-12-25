#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/Duelist.h"

s32 EffectSlateWarrior(struct CardEffectArgs *args) {
    switch (args->origin) {
        case ORIGIN_MONSTER:
            if (args->negated) return 0;
            if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) return 0;
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT);
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
            return 0;
        case ORIGIN_GRAVEYARD:
            if (LOCATION_SLOT(LOCATION_CARD((u8)args->event_value).zone) != ZONE_MONSTER) return 0;
            QueueLinkCardOrZone(args->player, args->location, (u8)args->event_value, 10);
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD),
                             (u8)args->event_value);
            return 0;
    }
    return 0;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

/* destroys the defense position monster it battled */
enum EffectHandlerStep EffectDestroyDefenseMonster(struct CardEffectArgs *args)
{
    if (PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_MONSTER &&
        LOCATION_CARD(args->event_value_2).zone == PLAYER_ZONE(OtherPlayer(args->player), ZONE_MONSTER)) {
        u16 in_defense = LOCATION_CARD(args->event_value_2).defense_position;

        if (in_defense) DestroyCard(args->player, args->event_value_2, args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectNinjaGrandmasterSasuke(struct CardEffectArgs *args)
{
    if (PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_MONSTER &&
        LOCATION_CARD(args->event_value_2).zone == PLAYER_ZONE(OtherPlayer(args->player), ZONE_MONSTER) &&
        LOCATION_CARD(args->event_value_2).defense_position && LOCATION_CARD(args->event_value_2).face_up)
        DestroyCard(args->player, args->event_value_2, args->location);
    return EFFECT_HANDLER_STEP_DONE;
}

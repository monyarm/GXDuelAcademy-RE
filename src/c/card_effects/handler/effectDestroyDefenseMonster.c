#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectDestroyDefenseMonster(struct CardEffectArgs *args) {
    s16 new_var;

    if (PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_MONSTER &&
        LOCATION_CARD(args->event_value_2).zone == PLAYER_ZONE(OtherPlayer(args->player), ZONE_MONSTER) &&
        (new_var = LOCATION_CARD(args->event_value_2).defense_position)) {
        DestroyCard(args->player, args->event_value_2, args->location);
    }
    return 0;
}

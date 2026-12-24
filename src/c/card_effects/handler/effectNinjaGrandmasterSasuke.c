#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectNinjaGrandmasterSasuke(struct CardEffectArgs *args) {
    if ((LOCATION_CARD(args->location).zone & 0x7F) == ZONE_MONSTER &&
        LOCATION_CARD(args->event_value_2).zone == PLAYER_ZONE(OtherPlayer(args->player), ZONE_MONSTER) &&
        LOCATION_CARD(args->event_value_2).defense_position && LOCATION_CARD(args->event_value_2).face_up)
        DestroyCard(args->player, args->event_value_2, args->location);
    return 0;
}

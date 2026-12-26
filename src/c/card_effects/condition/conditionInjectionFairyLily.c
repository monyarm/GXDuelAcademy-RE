#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanPayLifePoints(u32 player, u32 location, u32 amount);

/* Injection Fairy Lily: 2000 LP to pay while it battles */
s32 ConditionInjectionFairyLily(struct CardEffectArgs *args) {
    if (!CanPayLifePoints(args->player, args->location, 2000)) return 0;
    if (PLACE_ZONE(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) return 0;
    if (!LOCATION_CARD(args->location).face_up) return 0;
    if (args->event != 18) return 0;
    if (args->event_value == args->location || args->event_value_2 == args->location) return 1;
    return 0;
}

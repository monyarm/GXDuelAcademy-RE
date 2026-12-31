#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionChainDestruction(struct CardEffectArgs *args) {
    if (LOCATION_SLOT(LOCATION_CARD(args->event_value).zone) == ZONE_MONSTER &&
        LOCATION_CARD(args->event_value).face_up && LOCATION_CARD(args->event_value).atk <= 2000)
        return 1;
    return 0;
}

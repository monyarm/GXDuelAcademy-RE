#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionChainDisappearance(struct CardEffectArgs *args) {
    s32 location = args->event_value;
    enum Zone zone = LOCATION_SLOT(LOCATION_CARD(location).zone);
    s32 atk = LOCATION_CARD(location).atk;
    if (zone == ZONE_MONSTER && LOCATION_CARD(location).face_up && atk <= 1000) return 1;
    return 0;
}

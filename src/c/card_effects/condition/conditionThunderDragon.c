#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionThunderDragon(struct CardEffectArgs *args) {
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_HAND)
        return (u16)CanPayLifePoints(args->player, args->location, 0);
    return 0;
}

s32 ConditionStub(void) {
    return 0;
}

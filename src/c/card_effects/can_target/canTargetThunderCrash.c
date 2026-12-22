#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetThunderCrash(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER &&
        LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player)
        return 1;
    return 0;
}

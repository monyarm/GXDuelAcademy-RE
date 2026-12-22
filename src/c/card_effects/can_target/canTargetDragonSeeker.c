#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetDragonSeeker(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).face_up &&
        LOCATION_CARD(target).race == TYPE_DRAGON)
        return 1;
    return 0;
}

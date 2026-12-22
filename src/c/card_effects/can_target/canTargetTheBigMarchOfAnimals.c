#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetTheBigMarchOfAnimals(struct CardEffectArgs *args, u16 target) {
    if (target != LOCATION_NONE && LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player &&
        LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).race == TYPE_BEAST)
        return LOCATION_CARD(target).face_up;
    return 0;
}

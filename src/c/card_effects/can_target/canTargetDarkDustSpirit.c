#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetDarkDustSpirit(struct CardEffectArgs *args, u16 target) {
    if (target == args->location || LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    return LOCATION_CARD(target).face_up;
}

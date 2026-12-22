#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Exiled Force; Legendary Flame Lord */
s32 CanTargetOtherMonster(struct CardEffectArgs *args, u16 target) {
    if (args->location == target || LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    return 1;
}

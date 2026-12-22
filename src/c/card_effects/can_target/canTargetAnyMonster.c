#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetAnyMonster(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER) return 1;
    return 0;
}

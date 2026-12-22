#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetDefensePosition(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER &&
        (u32)LOCATION_CARD(target).race <= TYPE_REPTILE)
        return LOCATION_CARD(target).defense_position;
    return 0;
}

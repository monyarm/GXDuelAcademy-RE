#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetCallOfTheDark(s32 unused, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER) {
        if ((u16)TestCardFlagAt(target, CARD_FLAG_REVIVED_BY_MONSTER_REBORN)) return 1;
    }
    return 0;
}

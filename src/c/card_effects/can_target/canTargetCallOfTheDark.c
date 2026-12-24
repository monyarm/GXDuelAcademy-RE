#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetCallOfTheDark(s32 a0, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER) {
        if ((u16)TestCardFlagAt(target, CARD_FLAG_SPECIAL_SUMMON_BIT_3)) return 1;
    }
    return 0;
}

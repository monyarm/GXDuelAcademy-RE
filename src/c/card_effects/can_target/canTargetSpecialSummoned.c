#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetSpecialSummoned(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 1;
    if (!(u16)TestCardFlag(LOCATION_PLAYER(target), LOCATION_SLOT(target), CARD_FLAG_SPECIAL_SUMMON_BIT_2))
        return 0;
    return 1;
}

void F_0802AEB0(void) {}

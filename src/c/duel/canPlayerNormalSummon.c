#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 CanPlayerNormalSummon(u32 player) {
    if (!(Duelist[player].summon_limits & SUMMON_LIMIT_NORMAL) &&
        CountCardInZones(CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET, LOCATION_NONE, PLAYER_MASK_BOTH,
                         ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP, 14, 1) == 0)
        return 1;
    return 0;
}

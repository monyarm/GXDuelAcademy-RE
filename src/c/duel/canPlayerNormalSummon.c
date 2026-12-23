#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 CanPlayerNormalSummon(u32 player) {
    if (!(Duelist[player].summon_limits & 1) &&
        CountCardInZones(CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET, 255, 3, 33, 14, 1) == 0)
        return 1;
    return 0;
}

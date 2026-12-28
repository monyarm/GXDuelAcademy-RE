#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* false after a summon ban and while Jowgen the Spiritualist or The Last Warrior from Another
   Planet is face-up */
s32 CanPlayerSpecialSummon(u32 player) {
    if (!(Duelist[player].summon_limits & SUMMON_LIMIT_SPECIAL) &&
        !CountCardInZones(CARD_JOWGEN_THE_SPIRITUALIST, LOCATION_NONE, 3, 33, 14, 1) &&
        !CountCardInZones(CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET, LOCATION_NONE, 3, 33, 14, 1))
        return 1;
    return 0;
}

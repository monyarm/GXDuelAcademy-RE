#include "global.h"
#include "structs/CardStats.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* 0 if there is none */
s32 GetMonsterLevelAt(s32 location) {
    if (location != LOCATION_NONE) {
        if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) return LOCATION_CARD(location).level;
        switch
            PLACE_ZONE(LOCATION_CARD(location).zone) {
                case ZONE_MONSTER:
                    return LOCATION_CARD(location).level;
                case ZONE_HAND:
                    if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card]))
                        return LOCATION_CARD(location).level;
            }
    }
    return 0;
}

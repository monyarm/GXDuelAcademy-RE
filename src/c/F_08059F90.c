#include "global.h"
#include "structs/CardStats.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* the level of the monster at a location, 0 if there is none */
s32 F_08059F90(s32 location) {
    if (location != LOCATION_NONE) {
        if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) return LOCATION_CARD(location).level;
        switch (LOCATION_CARD(location).zone & 127) {
            case ZONE_MONSTER:
                return LOCATION_CARD(location).level;
            case ZONE_HAND:
                if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card]))
                    return LOCATION_CARD(location).level;
        }
    }
    return 0;
}

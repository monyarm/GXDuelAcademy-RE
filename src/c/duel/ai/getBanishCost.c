#include "global.h"
#include "game/duel.h"
#include "structs/BanishCost.h"
#include "structs/Duelist.h"

s32 FindBanishRow(u16 card);

/* how many monsters the card at the location wants banished, and of which Attributes */
s32 GetBanishCost(s32 location, u8 *attributes) {
    s32 row = FindBanishRow(LOCATION_CARD(location).card);

    if (row != -1) {
        attributes[0] = banish_costs[row].attributes[0];
        attributes[1] = banish_costs[row].attributes[1];
        return banish_costs[row].count;
    }
    return 0;
}

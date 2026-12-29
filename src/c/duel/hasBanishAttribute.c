#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/BanishCost.h"
u16 CardHasAttribute(u32 location, enum Attribute attribute);

/* the monster at the location has attribute n of the row */
s32 HasBanishAttribute(u32 row, u32 n, s32 location) {
    if (row > 11) goto no;
    if (n > 2) goto no;
    switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card])) {
        case TYPE_TRAP:
        case TYPE_SPELL:
            goto no;
    }
    if (CardHasAttribute(location, banish_costs[row].attributes[n])) goto yes;
no:
    return 0;
yes:
    return 1;
}

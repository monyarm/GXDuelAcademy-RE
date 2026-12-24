#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/UpkeepCost.h"

extern const struct UpkeepCost upkeep_costs[];

/* -1 if the card has no upkeep */
s32 FindUpkeepCost(s32 location) {
    u32 i;

    for (i = 0; i < 6; i++)
        if (upkeep_costs[i].card == card_number_to_id[LOCATION_CARD(location).card]) return i;
    return -1;
}

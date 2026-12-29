#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/Duelist.h"
u32 FindCardInZones(enum CardId id, u32 player, u32 mode, enum ZoneMask zones, enum CardStateMask flags,
                    u32 first_only, u8 *from);

/* each Chain Energy on the field makes a card used from the hand cost 500 more */
s32 CanPayLifePoints(u32 player, s32 location, u32 cost) {
    if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_HAND) {
        u8 from = LOCATION_NONE;

        cost += FindCardInZones(CARD_CHAIN_ENERGY, 255, 3, 32, 262, 0, &from) * 500;
    }
    if (Duelist[player].life_points < cost) return 0;
    return 1;
}

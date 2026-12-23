#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"

/* the card at a place of a list zone, 0 for the other zones */
u32 CardAtZoneIndex(s32 player, s32 zone, s32 index) {
    switch (zone) {
        case ZONE_HAND:
            return LOCATION_CARD(Duelist[player].hand[index]).card;
        case ZONE_DECK:
            return LOCATION_CARD(Duelist[player].deck[index]).card;
        case ZONE_GRAVEYARD:
            return LOCATION_CARD(Duelist[player].graveyard[index]).card;
        case ZONE_FUSION_DECK:
            return LOCATION_CARD(Duelist[player].fusion_deck[index]).card;
        case ZONE_REMOVED:
            return LOCATION_CARD(Duelist[player].removed[index]).card;
    }
    return 0;
}

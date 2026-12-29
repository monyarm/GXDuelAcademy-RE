#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* takes a card out of the hand it is in and moves those behind it up; returns its slot, nothing if it is in no hand */
u8 RemoveFromHand(u8 location) {
    s32 owner = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    s32 player = LOCATION_PLAYER(Duelist[owner].cards[slot].zone);
    enum Zone zone = PLACE_ZONE(Duelist[owner].cards[slot].zone);
    s32 index = Duelist[owner].cards[slot].zone_index & 0x7F;

    if (zone == ZONE_HAND) {
        for (; index < Duelist[player].hand_count - 1; index++) {
            Duelist[player].hand[index] = Duelist[player].hand[index + 1];
            LOCATION_CARD(Duelist[player].hand[index]).zone_index = index;
        }
        Duelist[player].hand_count = (u16)(Duelist[player].hand_count - 1);
        return slot;
    }
}

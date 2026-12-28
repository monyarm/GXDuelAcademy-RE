#include "global.h"
#include "game/duel.h"

s32 DiscardHandCard(u32 player, u32 hand_index, u16 by_opponent) {
    u8 location;
    s32 result;
    location = GetCardLocationAtSlot(player, 15, hand_index, hand_index);
    if (location == LOCATION_NONE) {
        result = 0;
    } else {
        result = (u16)DiscardCard(player, location, by_opponent);
    }
    return result;
}

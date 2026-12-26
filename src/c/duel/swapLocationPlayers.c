#include "global.h"
#include "game/duel.h"

/* two locations, one in each byte, as the other side of a link duel counts them: with the players swapped */
u32 SwapLocationPlayers(u16 locations) {
    u32 first, second;
    u8 location;

    if ((u8)locations != LOCATION_NONE) first = LOCATION_SWAP_PLAYER((u8)locations);
    else first = LOCATION_NONE;
    location = HIGH_BYTE(locations);
    if (location != LOCATION_NONE) second = LOCATION_SWAP_PLAYER(location) << 8;
    else second = LOCATION_NONE << 8;
    return second | first;
}

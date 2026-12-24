#include "global.h"
#include "game/duel.h"

/* two locations, one in each byte, as the other side of a link duel counts them: with the players swapped */
u32 SwapLocationPlayers(u16 locations) {
    u32 first, second;
    u8 location;

    if ((u8)locations != LOCATION_NONE)
        first = (((u8)(locations & 0x80) >> 7) ^ 1) << 7 | ((u8)locations & 0x7F);
    else first = LOCATION_NONE;
    location = locations >> 8;
    if (location != LOCATION_NONE) second = ((((location & 0x80) >> 7) ^ 1) << 7 | (location & 0x7F)) << 8;
    else second = LOCATION_NONE << 8;
    return second | first;
}

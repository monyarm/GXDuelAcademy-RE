#include "global.h"
#include "game/duel.h"

s32 DiscardCard(u32 player, u32 location) {
    MoveCardToGraveyard(player, location, LOCATION_NONE);
    return 1;
}

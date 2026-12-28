#include "global.h"

s32 DiscardCard(u32 player, u32 location) {
    MoveCardToGraveyard(player, location, 255);
    return 1;
}

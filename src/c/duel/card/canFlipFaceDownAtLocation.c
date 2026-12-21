#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CanFlipFaceDownAtLocation(s32 location) {
    return (u16)CanFlipFaceDown(LOCATION_CARD(location).card);
}

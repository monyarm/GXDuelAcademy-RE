#include "global.h"
#include "game/duel.h"

void ClearCardFlagAt(s32 location, u16 flag) {
    ClearCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), flag, location);
}

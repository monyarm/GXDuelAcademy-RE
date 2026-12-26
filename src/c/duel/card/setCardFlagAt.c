#include "global.h"

#include "game/duel.h"

/* flag: enum CardFlag */
void SetCardFlagAt(s32 location, u16 flag) {
    SetCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), flag, location);
}

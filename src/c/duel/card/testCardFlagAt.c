#include "global.h"

#include "game/duel.h"

/* flag: enum CardFlag */
s32 TestCardFlagAt(s32 location, u16 flag) {
    return (u16)TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), flag, location);
}

#include "global.h"
#include "structs/DuelCard.h"

#include "game/duel.h"

s32 TestCardFlagAt(s32 location, CardFlag16 flag) {
    return (u16)TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), flag, location);
}

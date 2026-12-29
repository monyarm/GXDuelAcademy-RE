#include "global.h"
#include "structs/DuelCard.h"
#include "game/duel.h"

void ClearCardFlagAt(s32 location, CardFlag16 flag) {
    ClearCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), flag, location);
}

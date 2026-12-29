#include "global.h"
#include "structs/DuelCard.h"

#include "game/duel.h"

void SetCardFlagAt(s32 location, CardFlag16 flag) {
    SetCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), flag, location);
}

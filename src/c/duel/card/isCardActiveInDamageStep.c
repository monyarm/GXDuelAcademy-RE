#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 ActsInDamageStep(u32 card);

u32 IsCardActiveInDamageStep(s32 location) {
    return location != 255 && !IS_TOKEN_SLOT(LOCATION_SLOT(location))
               ? ActsInDamageStep(LOCATION_CARD(location).card)
               : 0;
}

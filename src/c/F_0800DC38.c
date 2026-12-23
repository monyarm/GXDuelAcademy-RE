#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 F_0800DB44(u32 card);

u32 F_0800DC38(s32 location) {
    return location != 255 && !IS_TOKEN_SLOT(location & 127) ? F_0800DB44(LOCATION_CARD(location).card) : 0;
}

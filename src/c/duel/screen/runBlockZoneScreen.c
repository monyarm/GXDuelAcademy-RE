#include "global.h"
#include "structs/DuelState.h"
#include "game/duel.h"

s32 DrawClosedZone(u32 player, s32 zone, s32 blocked);

void RunBlockZoneScreen(void) {
    DrawClosedZone(LOCATION_PLAYER(SCREEN_PARAM_LOW()), LOCATION_SLOT(SCREEN_PARAM_LOW()),
                   SCREEN_PARAM_HIGH() & 1);
    DuelState.screen_running = 0;
}

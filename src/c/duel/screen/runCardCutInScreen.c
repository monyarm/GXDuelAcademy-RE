#include "global.h"
#include "structs/DuelState.h"
#include "game/duel.h"

s32 RunCardCutIn(u16 location, CardCutIn16 kind);

void RunCardCutInScreen(void) {
    u16 location = SCREEN_PARAM_LOW();
    CardCutIn16 kind = SCREEN_PARAM_HIGH();

    if (location == LOCATION_NONE || RunCardCutIn(location, kind)) DuelState.screen_running = 0;
}

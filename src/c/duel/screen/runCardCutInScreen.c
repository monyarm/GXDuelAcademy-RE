#include "global.h"
#include "structs/DuelState.h"
#include "game/duel.h"

s32 F_0808FA20(u16 location, u16 kind);

void RunCardCutInScreen(void) {
    u16 location = SCREEN_PARAM_LOW();
    u16 kind = SCREEN_PARAM_HIGH();

    if (location == LOCATION_NONE || F_0808FA20(location, kind)) DuelState.screen_running = 0;
}

#include "global.h"
#include "structs/DuelState.h"

s32 F_0808E630(u32, u32, u32);

void RunCoinCallScreen(void) {
    u32 param = DuelState.screen_param;

    if (F_0808E630(PARAM_HEADS(param), PARAM_CALLED(param), param & COIN_PARAM_RIGHT))
        DuelState.screen_running = 0;
}

#include "global.h"
#include "structs/DuelState.h"

s32 RunCoinCall(u32, u32, u32);

void RunCoinCallScreen(void) {
    u32 param = DuelState.screen_param;

    if (RunCoinCall(PARAM_HEADS(param), PARAM_CALLED(param), param & COIN_PARAM_RIGHT))
        DuelState.screen_running = 0;
}

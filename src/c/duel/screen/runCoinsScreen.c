#include "global.h"
#include "structs/DuelState.h"

s32 RunCoinToss(u16 count, u16 results, u32 unused);

void RunCoinsScreen(void) {
    u32 param = DuelState.screen_param;

    if (RunCoinToss(PARAM_COINS(param), PARAM_HEADS(param), PARAM_CALLED(param)))
        DuelState.screen_running = 0;
}

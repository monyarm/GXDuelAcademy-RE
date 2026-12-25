#include "global.h"
#include "structs/DuelState.h"

s32 RunCoinToss(u16 count, u16 results, u32 unused);

void RunCoinsScreen(void) {
    u32 param = DuelState.screen_param;

    if (RunCoinToss(FIELD(param, 14, 2), FIELD(param, 11, 3), FIELD(param, 8, 3)))
        DuelState.screen_running = 0;
}

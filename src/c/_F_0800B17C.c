#include "global.h"
#include "structs/DuelState.h"

u32 ShowRoundNumber(u32 round);

void F_0800B17C(void) {
    if (ShowRoundNumber(DuelState.screen_param + 1)) DuelState.screen_running = 0;
}

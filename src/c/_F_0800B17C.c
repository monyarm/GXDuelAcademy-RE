#include "global.h"
#include "structs/DuelState.h"

u32 ShowRoundNumber(u32 round);

void RunRoundNumberScreen(void) {
    if (ShowRoundNumber(DuelState.screen_param + 1)) DuelState.screen_running = 0;
}

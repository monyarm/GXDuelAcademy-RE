#include "global.h"
#include "structs/DuelState.h"

s32 ShowMatchResult(u16 result);

void RunMatchResultScreen(void) {
    if (ShowMatchResult(DuelState.screen_param)) DuelState.screen_running = 0;
}

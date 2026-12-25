#include "global.h"
#include "structs/DuelState.h"

s32 RunDieRoll(u32 player, u16 result);

void RunDieScreen(void) {
    u32 param = DuelState.screen_param;

    if (RunDieRoll(param >> 16, param)) DuelState.screen_running = 0;
}

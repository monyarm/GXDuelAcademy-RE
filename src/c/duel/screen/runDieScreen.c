#include "global.h"
#include "structs/DuelState.h"

s32 RunDieRoll(u32 player, u16 result);

void RunDieScreen(void) {
    if (RunDieRoll(SCREEN_PARAM_HIGH(), SCREEN_PARAM_LOW())) DuelState.screen_running = 0;
}

#include "global.h"
#include "structs/DuelState.h"

s32 ChangeFieldLayout(u16);

void RunFieldLayoutScreen(void) {
    if (ChangeFieldLayout(DuelState.screen_param)) DuelState.screen_running = 0;
}

#include "global.h"
#include "structs/DuelState.h"

s32 RunCardAnimation(void);

void RunCardAnimationScreen(void) {
    if (RunCardAnimation()) DuelState.screen_running = 0;
}

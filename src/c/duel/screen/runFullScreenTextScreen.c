#include "global.h"
#include "structs/DuelState.h"

void OpenFullScreenText(u32 param);
s32 SlideFullScreenText(u32 param);

void RunFullScreenTextScreen(void) {
    u32 param = DuelState.screen_param;

    switch (DuelState.screen_step) {
        case 0:
            OpenFullScreenText(param);
            DuelState.screen_step++;
            break;
        case 1:
            if (SlideFullScreenText(param)) DuelState.screen_step++;
            break;
        default:
            DuelState.screen_running = 0;
            break;
    }
}

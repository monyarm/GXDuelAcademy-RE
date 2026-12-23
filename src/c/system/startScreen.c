#include "global.h"
#include "structs/SysState.h"

/* runs another screen from its first step */
void StartScreen(ScreenFunc screen) {
    SysState.unk_1E4 = 0;
    SysState.unk_1E8 = 0;
    SysState.step_0 = 0;
    SysState.duel_step = 0;
    SysState.duel_substep = 0;
    SysState.step_1 = 0;
    SysState.step_2 = 0;
    SysState.step_3 = 0;
    SysState.step_4 = 0;
    SysState.screen = screen;
}

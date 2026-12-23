#include "global.h"
#include "game/screen.h"

s32 F_0800130C(void) {
    REG_DISPCNT = 0;
    StartScreen(RunTitleScreen);
    return 0;
}

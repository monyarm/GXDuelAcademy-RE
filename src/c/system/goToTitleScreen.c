#include "global.h"
#include "game/screen.h"

s32 GoToTitleScreen(void) {
    REG_DISPCNT = 0;
    StartScreen(RunTitleScreen);
    return 0;
}

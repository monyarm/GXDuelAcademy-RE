#include "global.h"
#include "game/screen.h"

s32 CloseSettingsScreen(void) {
    STOP_SCREEN();
    REG_BLDCNT = 0;
    REG_BLDALPHA = 0;
    return 1;
}

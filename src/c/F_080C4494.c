#include "global.h"
#include "game/screen.h"

s32 F_080C4494(void) {
    STOP_SCREEN();
    REG_BLDCNT = 0;
    REG_BLDALPHA = 0;
    return 1;
}

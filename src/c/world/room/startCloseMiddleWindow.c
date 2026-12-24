#include "global.h"
#include "structs/EventWork.h"

void StartCloseMiddleWindow(void) {
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F1F;
    REG_WIN0H = 240;
    REG_WIN0V = 136 << 8 | 160;
    REG_DISPCNT |= DISPCNT_WIN0;
    REG_BLDCNT = 0x3FD8;
    REG_BLDY = 8;
    EventWork.frames_left = 20;
}

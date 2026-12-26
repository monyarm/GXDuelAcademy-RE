#include "global.h"

void DarkenMessageArea(void) {
    REG_WIN0H = WINDOW_RANGE(4, 236);
    REG_WIN0V = WINDOW_RANGE(92, 156);
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F1F;
    REG_DISPCNT |= DISPCNT_WIN0;
    REG_BLDY = 6;
    REG_BLDCNT = 0x3FC8;
}

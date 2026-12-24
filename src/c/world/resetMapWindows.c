#include "global.h"
#include "structs/ScreenWork.h"

/* same code as ResetWindows */

void ResetMapWindows(void) {
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F3F;
    REG_WIN0H = 0xF0;
    REG_WIN0V = 0xA0;
    REG_DISPCNT &= 0xDFFF;
    REG_BLDCNT = 0x3F3F;
    REG_BLDY = 0;
}

#include "global.h"

extern u8 SaveData;
/* same code as F_0809DB10 */

void F_0809E334(void) {
    REG_BLDCNT = 0x3F3F;
    REG_BLDY = 0;
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F3F;
    REG_WIN0H = 0xF0;
    REG_WIN0V = 0xA0;
    REG_DISPCNT &= 0xDFFF;
}

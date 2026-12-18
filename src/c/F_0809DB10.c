#include "global.h"

extern u8 BaseMemoryAddr;
void F_080E6EF8(void);

void F_0809DB10(void) {
    REG_BLDCNT = 0x3F3F;
    REG_BLDY = 0;
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F3F;
    REG_WIN0H = 0xF0;
    REG_WIN0V = 0xA0;
    REG_DISPCNT &= 0xDFFF;
}

s32 F_0809DD34(u16 *p);

s32 F_0809DD78(u16 *p);

s32 F_0809DDC0(u16 *p);

// compiler: agbcc
#include "global.h"

void DisablePdaWindow(void) {
    (*(s16 *)((s8 *)((void *)&REG_WIN1H) + (0))) = 0;
    (*(s16 *)((s8 *)((void *)&REG_WIN1H) + (4))) = 0;
    *(s16 *)&REG_WINOUT = 0x3F;
    REG_WININ &= 0xF;
    REG_DISPCNT &= 0xBFFF;
}

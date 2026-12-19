// compiler: agbcc
#include "global.h"

void F_080D64DC(void) {
    *(s16 *)&REG_WINOUT = 0x3F;
    *(s16 *)&REG_WININ = 0x3B;
    *(s16 *)&REG_WIN0V = 0xA0;
    *(s16 *)&REG_WIN0H = 0xF0;
    REG_DISPCNT |= 0x2400;
}

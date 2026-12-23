#include "global.h"

void F_080C2F38(u16 lower) {
    s32 top = 42;

    if (lower) top = 84;
    REG_WIN0H = 0x3840;
    REG_WIN0V = (top + 6) | top << 8;
    REG_WINOUT = 63;
    REG_WININ = 47;
    REG_DISPCNT |= DISPCNT_WIN0;
}

#include "global.h"

void F_080C2F38(u16 lower) {
    s32 top = 42;

    if (lower) top = 84;
    REG_WIN0H = WINDOW_RANGE(56, 64);
    REG_WIN0V = WINDOW_RANGE_BYTES(top, top + 6);
    REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    REG_WININ = (WINCNT_ALL & ~WINCNT_OBJ) | WINCNT_BLD;
    REG_DISPCNT |= DISPCNT_WIN0;
}

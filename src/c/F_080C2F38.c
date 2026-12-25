#include "global.h"

void F_080C2F38(u16 lower) {
    s32 top = 42;

    if (lower) top = 84;
    REG_WIN0H = WINDOW_RANGE(56, 64);
    REG_WIN0V = (top + 6) | top << 8;
    REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    REG_WININ = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG2 | WINCNT_BG3 | WINCNT_BLD;
    REG_DISPCNT |= DISPCNT_WIN0;
}

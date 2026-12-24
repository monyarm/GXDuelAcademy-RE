#include "global.h"

/* window 0 around row y, from column x to the end */
void SetPdaRowWindow(u16 x, u16 y) {
    REG_WIN0H = (u8)(x * 12 + 135) << 8 | 230;
    REG_WIN0V = (u8)((y + 1) * 16 + 24) | (u8)(y * 16 + 24) << 8;
}

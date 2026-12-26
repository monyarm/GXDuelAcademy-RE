#include "global.h"

/* window 0 around row y, from column x to the end */
void SetPdaRowWindow(u16 x, u16 y) {
    REG_WIN0H = WINDOW_RANGE_BYTES(x * 12 + 135, 230);
    REG_WIN0V = WINDOW_RANGE_BYTES(y * 16 + 24, (y + 1) * 16 + 24);
}

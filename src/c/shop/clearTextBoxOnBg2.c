#include "global.h"

void ClearTextBoxOnBg2(void) {
    u16 *v0 = (u16 *)(VRAM + 0x1300);
    u16 c = 186;
    s32 v1 = 255;
    do {
        *v0++ = c;
    } while (--v1 >= 0);
}

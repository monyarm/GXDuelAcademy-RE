#include "global.h"

void ClearTextBoxOnBg2(void) {
    u16 *p = (u16 *)(VRAM + 0x1300);
    u16 c = 186;
    s32 i = 255;
    do {
        *p++ = c;
    } while (--i >= 0);
}

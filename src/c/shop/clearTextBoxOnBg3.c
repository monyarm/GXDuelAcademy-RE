#include "global.h"

void ClearTextBoxOnBg3(void) {
    u16 *p = (u16 *)(VRAM + 0x1B00);
    u16 c = 186;
    s32 i = 255;
    do {
        *p++ = c;
    } while (--i >= 0);
}

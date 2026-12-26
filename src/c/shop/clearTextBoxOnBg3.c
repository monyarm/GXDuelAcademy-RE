#include "global.h"

void ClearTextBoxOnBg3(void) {
    u16 *v0 = (u16 *)(VRAM + 0x1B00);
    u16 c = 186;
    s32 v1 = 255;
    do {
        *v0++ = c;
    } while (--v1 >= 0);
}

#include "global.h"

void ClearShopTextRow(u16 a0, u16 a1) {
    u32 n = a1;
    u16 *p = (u16 *)((u32)&VRAM + 0x1000) + a0;

    while (n != 0) {
        p[0] = 186;
        p[32] = 186;
        p++;
        n--;
    }
}

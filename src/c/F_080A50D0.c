#include "global.h"

u32 F_080A50D0(void) {
    u16 *v0;
    u32 v1;
    v0 = (u16 *)((u32)&VRAM + 29120);
    v1 = 0;
    do {
        *v0 = 0;
        v0 = v0 + 1;
        v1 = v1 + 1;
    } while (v1 <= 63);
    return v1;
}

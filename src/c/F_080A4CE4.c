#include "global.h"

void F_080A4CE4(void) {
    u16 *v0;
    u32 v1;
    u16 *v2;
    u32 v3;
    v0 = (u16 *)(192 << 19);
    v1 = 0;
    do {
        *v0 = 0;
        v0 = v0 + 1;
        v1 = v1 + 1;
    } while (v1 <= 15);
    v2 = (u16 *)((u32)&VRAM + 16384);
    v3 = 0;
    do {
        *v2 = 0;
        v2 = v2 + 1;
        v3 = v3 + 1;
    } while (v3 <= 31);
    F_080A4C98();
    return;
}

#include "global.h"

void F_080C9590(void) {
    s32 v0;
    s32 v1;
    v1 = (u32)&VRAM + 2304;
    v0 = 0;
    do {
        F_080C956C(v1, (u16)v0);
        v1 = v1 + 192;
        v0 = v0 + 1;
    } while (v0 <= 4);
}

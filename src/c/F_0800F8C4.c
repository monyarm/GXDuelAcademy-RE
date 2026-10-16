#include "global.h"

extern u32 D_097D94A0;

s32 F_0800F8C4(u32 a0) {
    s32 v0;
    u32 v2;
    v0 = a0;
    v2 = 0;
    do {
        v0 = v0 & ~(1 << *((u16 *)&D_097D94A0 + v2));
        v2 = v2 + 1;
    } while (v2 <= 15);
    return v0;
}

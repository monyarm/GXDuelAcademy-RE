#include "global.h"

extern u32 D_097D94A0;

s32 F_0800DC84(s32 a0, s32 a1) {
    s32 v0;
    s32 v2;
    v2 = -1;
    v0 = 0;
    while (1) {
        if (v0 >= (s32)F_0800DB40()) break;
        v2 = v2 & ~(1 << *((u16 *)&D_097D94A0 + v0));
        v0 = v0 + 1;
    }
    return v2;
}

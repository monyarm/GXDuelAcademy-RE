#include "global.h"

s32 F_080BE928(u32 a0) {
    s32 v0;
    s32 v1;
    v1 = 0;
    v0 = 0;
    do {
        if (F_080BE89C(a0, (u16)v0, 0) << 16 != 0) v1 = v1 + 1;
        v0 = v0 + 1;
    } while (v0 <= 3);
    return v1;
}

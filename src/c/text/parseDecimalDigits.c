#include "global.h"

s32 ParseDecimalDigits(u32 a0, u32 a1) {
    u8 *v0;
    s32 v1;
    s32 v2;
    s32 v3;
    v2 = 1;
    v3 = a1;
    v0 = (u8 *)(a0 + (a1 - v2));
    v2 = 0;
    v1 = 1;
    while (v3 != 0) {
        v2 = v2 + (((*v0) - 48) * v1);
        v1 = v1 * 10;
        v3 = v3 - 1;
        v0 = v0 - 1;
    }

    return v2;
}

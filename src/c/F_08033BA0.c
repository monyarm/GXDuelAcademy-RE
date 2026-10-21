#include "global.h"

s32 F_08033BA0(u8 *a0) {
    s32 v0;
    s32 v1;
    s32 v2;
    v1 = 0;
    v0 = 1;
    do {
        if (F_0800E874(v0 - ((u32)(*a0 << 31) >> 31), v1) != 0) {
            if (F_0800E888(v0 - ((u32)(*a0 << 31) >> 31), v1) != 0) {
                v2 = 1;
                return v2;
            }
        }
        v1 = v1 + 1;
    } while (v1 <= 4);
    v2 = 0;
    return v2;
}

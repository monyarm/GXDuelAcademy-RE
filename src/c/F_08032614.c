#include "global.h"

s32 F_08032614(u8 *a0, u32 a1) {
    s32 v0;
    s32 v1;
    v0 = *a0;
    if (F_0802D1C0((u32)(v0 << 31) >> 31, v0) != 0) {
        v1 = (u16)F_080318E4(a0, a1);
    } else {
        v1 = 0;
    }
    return v1;
}

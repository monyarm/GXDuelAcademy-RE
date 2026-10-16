#include "global.h"

extern u32 OBJ_PLTT;

void F_080A6224(u32 a0, u16 a1) {
    u32 v0;
    u16 *v1;
    s32 v2;
    s32 v3;
    if (a1 == 1) {
        v3 = a0 << 1;
        v2 = &OBJ_PLTT;
    } else {
        v3 = a0 << 1;
        v2 = 160 << 19;
    }
    v1 = (u16 *)(v3 + v2);
    v0 = 0;
    do {
        *v1 = (v0 & 31) << 10 | (v0 & 31) << 5 | v0 & 31;
        v1 = v1 + 1;
        v0 = v0 + 1;
    } while (v0 <= 31);
}

#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080C43F4(void) {
    volatile u16 *v0;
    s32 v1;
    if (F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1) == 0) {
        v1 = 0;
    } else {
        *(u16 *)67108944 = 5186;
        *(u16 *)67108946 = 2056;
        v0 = (u16 *)(128 << 19);
        *v0 = *v0 | 128 << 2;
        v1 = 1;
    }
    return v1;
}

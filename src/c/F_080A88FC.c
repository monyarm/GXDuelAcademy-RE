#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080A88FC(void) {
    s32 v0;
    if (F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1) == 0) {
        v0 = 0;
    } else {
        *(volatile u16 *)67108944 = 253 << 6;
        *(volatile u16 *)67108946 = 1546;
        v0 = 1;
    }
    return v0;
}

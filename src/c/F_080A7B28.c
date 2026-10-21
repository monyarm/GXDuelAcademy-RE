#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080A7B28(void) {
    u16 v0;
    v0 = F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1);
    if (v0 == 1) {
        *(u16 *)(128 << 19) = 0;
        F_080E6E10();
    }
    return v0;
}

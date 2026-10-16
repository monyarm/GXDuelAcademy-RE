#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080E8334(void) {
    s32 v0;
    if (F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1) == 0) {
        v0 = 0;
    } else {
        *(u16 *)(128 << 19) = 0;
        v0 = 1;
    }
    return v0;
}

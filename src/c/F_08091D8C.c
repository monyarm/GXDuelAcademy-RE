#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_08091D8C(u16 a0, u16 a1, u16 a2) {
    u16 v0;
    if (BIT(BaseMemoryAddr, 6) == 0) {
        v0 = F_080910D8(a0, a1, a2);
    } else {
        v0 = F_08091B90(a0, a1, a2);
    }
    return v0;
}

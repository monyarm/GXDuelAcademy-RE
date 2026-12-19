#include "global.h"

extern u32 BaseMemoryAddr;

extern u8 BaseMemoryAddr__u8[] asm("BaseMemoryAddr");
s32 F_080E6B1C(void) {
    s32 v1;
    u32 v2;
    v1 = 0;
    v2 = 0;
    do {
        if (BaseMemoryAddr__u8[24132 + (v2 << 2)] << 31 != 0) v1 = v1 + 1;
        v2 = v2 + 1;
    } while (v2 <= 99);
    return v1;
}

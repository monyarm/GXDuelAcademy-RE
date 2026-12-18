#include "global.h"

extern u8 BaseMemoryAddr[];

u32 F_080CB5D4(void) {
    u32 r = 0;
    u32 v = BaseMemoryAddr[0x4CE8];
    if (((v << 26) >> 28) <= 2) {
        r = 0xE6;
    }
    return r;
}

u32 F_080CB5F4(void);

u32 F_080CB6DC(void);

u32 F_080CB724(void);

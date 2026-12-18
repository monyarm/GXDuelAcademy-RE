#include "global.h"

void F_080E6EF8(void);

extern u8 BaseMemoryAddr[];

s32 F_0809DD34(u16 *p) {
    u8 *b = BaseMemoryAddr;
    b[p[0] * 12 + 0x4CEC] |= 1;
    b[p[0] * 12 + 0x4CEC] |= 4;
    F_080E6EF8();
    return 1;
}

s32 F_0809DD78(u16 *p);

s32 F_0809DDC0(u16 *p);

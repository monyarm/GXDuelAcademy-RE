#include "global.h"

void F_080E6EF8(void);

extern u8 BaseMemoryAddr[];

s32 F_0809DD34(u16 *p);

s32 F_0809DD78(u16 *p);

s32 F_0809DDC0(u16 *p) {
    u8 *b = BaseMemoryAddr;
    b[p[0] * 4 + 0x4E9C] |= 1;
    F_080E6EF8();
    return 1;
}

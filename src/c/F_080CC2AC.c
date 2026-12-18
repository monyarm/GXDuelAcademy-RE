#include "global.h"

extern u8 BaseMemoryAddr[];

void F_080CC2AC(void) {
    u32 i = 0;
    u8 *b = BaseMemoryAddr;
    u32 m = 3;
    u8 *p;
    p = b + 0x4E9C;
    do {
        *p &= m;
        p += 4;
        i++;
    } while (i <= 0x19);
}

void F_080CC2F8(void);

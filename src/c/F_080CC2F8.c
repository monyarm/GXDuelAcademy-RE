#include "global.h"

extern u8 SaveData[];

void F_080CC2AC(void);

void F_080CC2F8(void) {
    u32 i = 1;
    u8 *b = SaveData;
    u32 m = ~2;
    u8 *p;
    p = b + 0x4EA0;
    do {
        *p &= m;
        p += 4;
        i++;
    } while (i <= 0x19);
}

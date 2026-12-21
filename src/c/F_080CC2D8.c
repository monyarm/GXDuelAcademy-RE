#include "global.h"

extern u8 SaveData[];

void F_080CC2D8(void) {
    u32 i = 0;
    u8 *p = SaveData;
    u32 z = 0;
    u16 *q;
    p += 0x4E9E;
    q = (u16 *)p;
    do {
        *q = (u16)z;
        q = (u16 *)((u8 *)q + 4);
        i++;
    } while (i <= 0x19);
}

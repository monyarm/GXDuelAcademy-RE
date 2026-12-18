#include "global.h"

extern u8 BaseMemoryAddr[];
extern s32 GetFlag(u32);

void F_080CC2D8(void) {
    u32 i = 0;
    u8 *p = BaseMemoryAddr;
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

void F_080CC2AC(void);

void F_080CC2F8(void);

u32 F_080CB8E8(void);

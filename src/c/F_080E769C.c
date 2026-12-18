#include "global.h"

/* identical to F_080E70B8 (matched), with its names changed by decompdecomp */
typedef struct {
    u8 pad0[0x3856];
    u16 field_3856;
    u8 pad1[0x6184 - 0x3856 - 2];
    u16 field_6184;
} BaseMemoryT;

extern BaseMemoryT BaseMemoryAddr;

void FastClearMemory(void *dst, s32 size);
void F_080E1484(void);
s32 F_080E6E70(void);
s32 F_080E6E38(void);

void F_080E769C(void) {
    u16 *p;
    u16 v;
    s32 n;

    FastClearMemory((void *)0x06000000, 0x800);
    p = (u16 *)0x06000140;
    v = 0x10;
    n = 0xBF;
    do {
        u16 t = v;
        v = t + 1;
        *p = t;
        p++;
        n--;
    } while (n >= 0);
    p = (u16 *)0x060000C0;
    v = 0xD0;
    n = 0x3F;
    do {
        u16 t = v;
        v = t + 1;
        *p = t;
        p++;
        n--;
    } while (n >= 0);
}

void F_080E6F18(void);

void F_080E6EF8(void);

s32 CheckConsistencyWRAMB(void);

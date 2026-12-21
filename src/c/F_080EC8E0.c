#include "global.h"

extern u8 UnkRam_03001860[];

void F_080A8164(s32);

void F_080EC8E0(void) {
    u32 *new_var2;
    u32 *base = (u32 *)UnkRam_03001860;
    u32 *new_var;
    u32 i = 0;
    do {
        u32 j = 0;
        u32 *next = base + 7;
        u32 n = i + 1;
        u32 *q = base;
        do {
            F_080A8164(*(new_var2 = q++));
            j++;
        } while (j <= 3);
        new_var = *(&next);
        base = new_var;
        i = n;
    } while (i <= 6);
}

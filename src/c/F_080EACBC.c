#include "global.h"

/* identical to F_080C99FC (matched), with its names changed by decompdecomp */
void F_080EA9E0(u16, u16, u16);
void F_080E2DF4(u32, u16, u16);

void F_080EACBC(u16 arg0, u16 arg1) {
    s32 i;
    F_080EA9E0(0xB8, (u32)((arg0 << 0x10) + 0xA0000) >> 0x10, arg1);
    i = 0;
    do {
        F_080E2DF4((i << 5) | ((arg0 + 8) << 0x10), 0x4080,
                     (u16)(((i << 2) + 0x100) | -0xC00));
        i += 1;
    } while (i <= 5);
}

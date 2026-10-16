#include "global.h"

extern u32 UnkRam_03000D6C;

void F_080F12C0(u32 a0) {
    u8 *v0;
    s32 v1;
    v0 = (u8 *)&UnkRam_03000D6C;
    v1 = 8;
    do {
        if ((128 & v0[31]) != 0 && *(s16 *)(v0 + 14) == a0) v0[31] = v0[31] | 8;
        v0 = v0 + 40;
        v1 = v1 - 1;
    } while (v1 != 0);
}

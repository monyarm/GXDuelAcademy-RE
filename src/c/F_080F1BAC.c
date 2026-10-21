// compiler: agbcc
#include "global.h"

extern u32 UnkRam_03001054;

void F_080F1BAC(u8 *a0) {
    u8 *v0;
    s32 v1;
    s32 *p0;
    p0 = (s32 *)&UnkRam_03001054;
    *p0 = (s32)a0;
    p0[10] = 0;
    p0[5] = 0;
    v0 = a0;
    v1 = 0;
    do {
        *v0 = 0;
        v0 = v0 + 1;
        v1 = v1 + 1;
    } while (v1 <= 8191);
}

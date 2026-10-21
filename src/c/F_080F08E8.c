// compiler: agbcc
#include "global.h"

extern u32 UnkRam_03000E84;

s32 F_080F08E8(void) {
    u8 *v0;
    s32 v1;
    s32 v2;
    v1 = 16;
    v2 = 7;
    v0 = (u8 *)&UnkRam_03000E84;
    do {
        if ((128 & v0[31]) != 0) {
            if (*(v0 + 36) < v1) v1 = *(v0 + 36);
        }
        v0 = v0 - 40;
        v2 = v2 - 1;
    } while (v2 >= 0);
    return v1;
}

#include "global.h"

extern u32 UnkRam_03002F10;

s32 F_080ED0EC(u32 a0) {
    u16 *v0;
    s32 v1;
    if (a0 << 16 == 0) {
        v0 = (u16 *)UnkRam_03002F10;
        v1 = 128 << 2 | ((u16 *)UnkRam_03002F10)[6];
    } else {
        v0 = (u16 *)UnkRam_03002F10;
        v1 = 64767 & ((u16 *)UnkRam_03002F10)[6];
    }
    v0[6] = v1;
    return v1;
}

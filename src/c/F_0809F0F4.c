#include "global.h"

extern u32 UnkRam_03002EC0;

s32 F_0809F0F4(void) {
    s32 v0;
    s32 v1;
    u16 *p0;
    v0 = F_08000C7C();
    p0 = (u16 *)&UnkRam_03002EC0;
    p0[18] = v0;
    if (v0 << 16 == 0) {
        v1 = 0;
    } else {
        p0[19] = 10;
        v1 = 1;
    }
    return v1;
}

#include "global.h"

extern u8 UnkRam_0200A240;

s32 F_0808591C(u16 a0) {
    s32 v0;
    if ((u16)((a0 & 127) - 100) <= 26) {
        v0 = 2 | UnkRam_0200A240;
        UnkRam_0200A240 = v0;
    } else {
        v0 = (u16)((a0 & 127) - 100);
    }
    return v0;
}

#include "global.h"

s32 F_080577BC(s32 *a0, u32 a1) {
    s32 v0;
    if ((*a0 & 523776) != 140 << 7) {
        v0 = 1;
    } else {
        v0 = (u16)F_08051758(a0, a1, a0, a1);
    }
    return v0;
}

#include "global.h"

s32 F_0802B38C(s32 *a0, u16 a1) {
    s32 v0;
    if ((*a0 & 252 << 11) != 224 << 8) {
        v0 = 1;
    } else {
        v0 = (u16)F_080295E4(a0, a1);
    }
    return v0;
}

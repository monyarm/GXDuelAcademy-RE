#include "global.h"

s32 F_0802A008(s32 *a0, u16 a1) {
    s32 v0;
    if ((*a0 & 523776) != 228 << 9) {
        v0 = (u16)F_080296D0(a0, a1, a0, a1);
    } else {
        v0 = 1;
    }
    return v0;
}

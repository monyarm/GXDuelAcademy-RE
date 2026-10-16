#include "global.h"

s32 F_08032578(u32 a0, u32 a1) {
    s32 v0;
    if (F_080317F8(a0, a1) << 16 != 0) {
        v0 = (u16)F_080318E4(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

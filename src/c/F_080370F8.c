#include "global.h"

s32 F_080370F8(u32 a0, u32 a1) {
    s32 v0;
    if (F_08031FD0(a0, a1) != 0) {
        v0 = (u16)F_08032578(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

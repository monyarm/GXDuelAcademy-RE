#include "global.h"

s32 F_080347D4(u32 a0, u32 a1) {
    s32 v0;
    if (F_08031FD0(a0) == 0) {
        v0 = 0;
    } else {
        v0 = (u16)F_08032614(a0, a1);
    }
    return v0;
}

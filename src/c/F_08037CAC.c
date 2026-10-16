#include "global.h"

s32 F_08037CAC(u32 a0, u32 a1) {
    s32 v0;
    if (F_08030304(a0, a1) != 0) {
        v0 = (u16)F_080318E4(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

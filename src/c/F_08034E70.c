#include "global.h"

s32 F_08034E70(s32 *a0, u32 a1) {
    s32 v0;
    if ((*a0 & 252 << 11) != 224 << 8) {
        v0 = (u16)F_08034DE8(a0, a1, a0, a1);
    } else {
        v0 = 1;
    }
    return v0;
}

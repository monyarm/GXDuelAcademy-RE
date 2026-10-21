#include "global.h"

s32 F_08032270(u8 *a0) {
    s32 v0;
    if ((s32)F_08010C10(1 - ((u32)(*a0 << 31) >> 31), 1, 0) > 0) {
        v0 = 1;
    } else {
        v0 = 0;
    }
    return v0;
}

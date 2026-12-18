#include "global.h"

s32 F_08042FBC(u8 *a0) {
    if ((8 & a0[2]) == 0) F_0801ABF0(1 - ((u32)(*a0 << 31) >> 31), 250 << 1);
    return 0;
}

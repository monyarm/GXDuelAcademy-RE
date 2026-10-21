#include "global.h"

s32 F_0803CA38(u8 *a0) {
    if ((15 & a0[8]) == 1) {
        if (F_080616B8(a0, a0[9]) != 0) F_0801A36C((u32)(*a0 << 31) >> 31, a0[9], 0, 0);
    }
    return 0;
}

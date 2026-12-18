#include "global.h"

s32 F_080340D0(u8 *a0) {
    if (F_08011A88((u32)(*a0 << 31) >> 31) == 0) {
        return 0;
    } else {
        if ((s32)F_0805AEB0((u32)(*a0 << 31) >> 31, 5109, 0) > 0) {
            return 1;
        } else {
            return 0;
        }
    }
}

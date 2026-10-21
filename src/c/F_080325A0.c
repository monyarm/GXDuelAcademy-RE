#include "global.h"

s32 F_080325A0(u8 *a0) {
    if ((s32)F_08010BEC((u32)(*a0 << 31) >> 31) > 1) {
        if ((s32)F_08010BEC(1 - ((u32)(*a0 << 31) >> 31)) > 0) return 1;
    }
    return 0;
}

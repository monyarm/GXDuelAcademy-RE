#include "global.h"

s32 ConditionRayOfHope(u8 *a0) {
    if ((s32)F_0805AEB0((u32)(*a0 << 31) >> 31, 5800, 0) <= 1) {
        return 0;
    } else {
        return 1;
    }
}

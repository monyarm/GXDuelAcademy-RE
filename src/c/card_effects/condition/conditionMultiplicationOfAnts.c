#include "global.h"

s32 ConditionMultiplicationOfAnts(u8 *a0, u32 a1) {
    if (ConditionCanActivate(a0, a1) != 0) {
        if ((s32)CountEmptyFieldSlots((u32)(*a0 << 31) >> 31) > 1) return 1;
    }
    return 0;
}

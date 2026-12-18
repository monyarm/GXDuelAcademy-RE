#include "global.h"

s32 ConditionAgido(u8 *a0, u32 a1) {
    if (ConditionTokenSummon(a0, a1) != 0) {
        if (CountEmptyFieldSlots((u32)(*a0 << 31) >> 31) != 0) return 1;
    }
    return 0;
}

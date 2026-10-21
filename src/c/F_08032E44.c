#include "global.h"

s32 F_08032E44(u8 *a0) {
    if (F_08010BEC(1 - ((u32)(*a0 << 31) >> 31)) != 0) {
        if (CountEmptyFieldSlots((u32)(*a0 << 31) >> 31) != 0) return 1;
    }
    return 0;
}

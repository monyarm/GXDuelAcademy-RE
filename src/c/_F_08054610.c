#include "global.h"

s32 SelectTargetEquip(s32 *, s32);

s32 F_08054610(s32 *a0, s32 a1) {
    if ((*a0 & 0x7FE00) == 0x4A00) return 1;
    return (u16)SelectTargetEquip(a0, a1);
}

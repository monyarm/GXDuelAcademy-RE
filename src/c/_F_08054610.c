#include "global.h"

s32 SelectTargetEquip(s32 *args, s32 target);

s32 F_08054610(s32 *args, s32 target) {
    if ((*args & 0x7FE00) == 0x4A00) return 1;
    return (u16)SelectTargetEquip(args, target);
}

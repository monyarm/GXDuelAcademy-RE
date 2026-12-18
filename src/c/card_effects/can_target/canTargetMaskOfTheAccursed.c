#include "global.h"

s32 CanTargetEquip();
s32 CanTargetMaskOfTheAccursed(s32 *a0, u16 a1) {
    s32 v0;
    if ((*a0 & 523776) != 152 << 7) {
        v0 = (u16)CanTargetEquip(a0, a1, a0, a1);
    } else {
        v0 = 1;
    }
    return v0;
}

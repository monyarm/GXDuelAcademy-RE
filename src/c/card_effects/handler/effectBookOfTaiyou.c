#include "global.h"

s32 EffectBookOfTaiyou(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0 && FIELD(a0[8], 0, 4) == 1) {
        v0 = a0[9];
        if (F_080616B8(a0, v0) != 0) F_0801A36C((u32)(*a0 << 31) >> 31, v0, 1, 1);
    }
    return 0;
}

#include "global.h"

s32 F_08044F24(u8 *a0, u32 a1) {
    u16 v0;
    if ((30 & a0[1]) != 12) {
        v0 = F_08039FF4(a0);
    } else {
        v0 = EffectDispatchExecute(a0, a1);
    }
    return v0;
}

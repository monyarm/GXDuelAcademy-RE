#include "global.h"

void FormatTimeMMSS(u32 a0, u8 *a1) {
    s32 v0;
    s32 v1;
    v0 = F_080F240C(a0, 60);
    v1 = F_080F24A4(a0, 60);
    *a1 = F_080F24A4(F_080F240C(v0, 10), 10) + 48;
    a1[1] = F_080F24A4(v0, 10) + 48;
    a1[2] = 58;
    a1[3] = F_080F24A4(F_080F240C(v1, 10), 10) + 48;
    a1[4] = F_080F24A4(v1, 10) + 48;
    a1[5] = 0;
}

#include "global.h"

void FormatTimeMMSS(u32 a0, u8 *a1) {
    s32 v0;
    s32 v1;
    v0 = __divsi3(a0, 60);
    v1 = __modsi3(a0, 60);
    *a1 = __modsi3(__divsi3(v0, 10), 10) + 48;
    a1[1] = __modsi3(v0, 10) + 48;
    a1[2] = 58;
    a1[3] = __modsi3(__divsi3(v1, 10), 10) + 48;
    a1[4] = __modsi3(v1, 10) + 48;
    a1[5] = 0;
}

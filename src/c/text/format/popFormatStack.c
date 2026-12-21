#include "global.h"

u32 PopFormatStack(u32 *a0, u16 *a1) {
    u32 v = *a1;
    u32 r;
    if (v == 0) return 0;
    *a1 = v - 1;
    v = *a1;
    r = a0[v];
    a0[v] = 0;
    return r;
}

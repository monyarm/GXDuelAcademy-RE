#include "global.h"

extern u32 BaseMemoryAddr;

s32 F_080CF774(u32 a0, u32 a1, u32 a2) {
    u32 v0;
    s32 *p0;
    v0 = F_080DC880(a0, a1, a2);
    p0 = (s32 *)&BaseMemoryAddr;
    if (p0[3601] > v0) v0 = p0[3601];
    return v0;
}

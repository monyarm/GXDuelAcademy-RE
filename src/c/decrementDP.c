#include "global.h"

extern u32 BaseMemoryAddr;

void DecrementDP(u32 a0) {
    s32 *p0;
    p0 = (s32 *)&BaseMemoryAddr;
    if (p0[3602] > a0) {
        p0[3602] = p0[3602] - a0;
    } else {
        p0[3602] = 0;
    }
    F_080E6EF8();
    return;
}

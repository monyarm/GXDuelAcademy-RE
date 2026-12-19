#include "global.h"

extern u32 SaveData;

void DecrementDP(u32 a0) {
    s32 *p0;
    p0 = (s32 *)&SaveData;
    if (p0[3602] > a0) {
        p0[3602] = p0[3602] - a0;
    } else {
        p0[3602] = 0;
    }
    UpdateHeadChecksum();
    return;
}

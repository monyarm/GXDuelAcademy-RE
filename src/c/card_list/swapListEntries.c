#include "global.h"

s32 SwapListEntries(u16 *a0, u32 a1, u32 a2) {
    s32 v0;
    s32 v1;
    v0 = a0[a1];
    v1 = a0[a2];
    a0[a1] = v1;
    a0[a2] = v0;
    return v1;
}

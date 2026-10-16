#include "global.h"

s32 F_080CE754(u32 a0, u32 a1, u32 a2, u32 a3) {
    u32 v0;
    s32 v1;
    s32 v2;
    v0 = F_080DC914(a0, a1, 1, a3);
    v1 = F_080DC880(a0, a1, 1);
    if (v0 <= a3) {
        v2 = v1 + (a3 - v0) + (a2 - 1) * 7;
    } else {
        v2 = v1 + (a3 - v0) + a2 * 7;
    }
    return v2;
}

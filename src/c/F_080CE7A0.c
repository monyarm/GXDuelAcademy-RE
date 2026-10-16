#include "global.h"

s32 F_080CE7A0(u32 a0, u32 a1) {
    if (a1 == 8) {
        a1 = 9;
    } else {
        if (a1 == 12) {
            a1 = 1;
            a0 = a0 + 1;
        }
    }
    F_080DC914(a0, a1, 1);
    F_080DC880(a0, a1, 1);
    return F_080CE754(a0, a1, 4, 5);
}

#include "global.h"

s32 F_08037314(u32 a0, u32 a1) {
    s32 v0;
    if (F_08032CE4(a0, a1) == 0) {
        v0 = 0;
    } else {
        v0 = (u16)F_080318E4(a0, a1);
    }
    return v0;
}

#include "global.h"

s32 F_080E22A0(u8 *a0, u8 *a1) {
    u8 *v0;
    u8 *v1;
    s32 v2;
    v0 = a0;
    v1 = a1;
    while (*v0 == *v1) {
        if (*v0 == 0) {
            v2 = 0;
            return v2;
        } else {
            v0 = v0 + 1;
            v1 = v1 + 1;
        }
    }
    v2 = *v0 - *v1;
    return v2;
}

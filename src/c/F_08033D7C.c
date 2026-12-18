#include "global.h"

s32 F_08033D7C(void) {
    s32 v0;
    v0 = F_08010C10(0, 1, 0);
    if ((s32)(v0 + F_08010C10(1, 1, 0)) <= 1) {
        return 0;
    } else {
        return 1;
    }
}

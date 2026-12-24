#include "global.h"

s32 F_08006160(void) {
    s32 v0;
    if (F_08009EB0() == 0) {
        v0 = 0;
    } else {
        RestoreAnimationOptions();
        v0 = 1;
    }
    return v0;
}

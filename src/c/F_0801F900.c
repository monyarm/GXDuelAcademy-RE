#include "global.h"

s32 F_0801F900(void) {
    s32 v0;
    v0 = F_08011270();
    if (v0 == 4340 || v0 == 5387) {
        return 1;
    } else {
        return 0;
    }
}

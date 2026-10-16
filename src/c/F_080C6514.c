#include "global.h"

s32 F_080C6514(void) {
    s32 v0;
    if (F_080E6EA8() << 16 == 0) {
        v0 = 0;
    } else {
        F_080E6F38();
        v0 = 1;
    }
    return v0;
}

#include "global.h"

s32 F_08083A38(void) {
    s32 v0;
    if (F_080E26A4(1) == 0) {
        v0 = 0;
    } else {
        *(u16 *)(128 << 19) = 132 << 6;
        F_080E6DAC(15, 128 << 19, 132 << 6);
        v0 = 1;
    }
    return v0;
}

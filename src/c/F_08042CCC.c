#include "global.h"

s32 F_08042CCC(u8 *a0) {
    if ((8 & a0[2]) == 0 && (15 & a0[8]) == 1) F_0800E874(a0[9], 0);
    return 0;
}

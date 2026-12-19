#include "global.h"

s32 F_08042CCC(u8 *a0) {
    if (BIT(a0[2], 3) == 0 && LOW_BITS(a0[8], 4) == 1) F_0800E874(a0[9], 0);
    return 0;
}

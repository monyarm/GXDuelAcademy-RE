#include "global.h"

s32 F_08042CCC(u8 *a0) {
    if (BIT(a0[2], 3) == 0 && FIELD(a0[8], 0, 4) == 1) GetMonsterCardNumber(a0[9], 0);
    return 0;
}

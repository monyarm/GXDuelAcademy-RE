#include "global.h"

s32 F_08042CCC(u8 *args) {
    if (BIT(args[2], 3) == 0 && FIELD(args[8], 0, 4) == 1) GetMonsterCardNumber(args[9], 0);
    return 0;
}

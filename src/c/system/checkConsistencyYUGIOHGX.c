#include "global.h"

extern u32 UnkRam_0200384E;
extern u32 str_yugiohgx;

s32 CheckConsistencyYUGIOHGX(void) {
    if (StringIsDifferent(&str_yugiohgx, &UnkRam_0200384E, 8) == 0) {
        if (F_080E6EA8() << 16 != 0) return 1;
    }
    return 0;
}

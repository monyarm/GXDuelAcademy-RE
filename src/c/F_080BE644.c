#include "global.h"

s32 F_080E2E6C(s32, s32, s32); /* extern */

void F_080BE644(s32 arg0, s32 arg1) {
    s32 temp_r4;
    s32 temp_r5;

    temp_r5 = (arg0 * 0xD) + 0xE;
    temp_r4 = arg1 * 0x13;
    F_080E2E6C(((temp_r4 + 0x26) << 0x10) | temp_r5, 0x40, 0xA680);
    F_080E2E6C(temp_r5 | ((temp_r4 + 0x36) << 0x10), 0x4000, 0xA6C0);
}

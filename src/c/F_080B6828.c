#include "global.h"

void F_080B6828(s32 arg0) {
    u16 temp_r0;
    int new_var;
    temp_r0 = arg0 * 4;
    *((s16 *)&REG_BLDCNT) = 0x3F40;
    *((s16 *)&REG_BLDALPHA) = (new_var = ((u8)temp_r0) | ((u16)((0x10 - temp_r0) << 8)));
}

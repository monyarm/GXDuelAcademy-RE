#include "global.h"

typedef s32 M2C_UNK;

typedef s8 M2C_UNK8;

typedef s16 M2C_UNK16;

typedef s32 M2C_UNK32;

void F_080B6828(s32 arg0) {
    u16 temp_r0;
    int new_var;
    temp_r0 = arg0 * 4;
    *((s16 *)0x04000050) = 0x3F40;
    *((s16 *)0x04000052) = (new_var = ((u8)temp_r0) | ((u16)((0x10 - temp_r0) << 8)));
}

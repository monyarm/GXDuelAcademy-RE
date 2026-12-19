#include "global.h"

s32 F_08051650(s32, u32);
void F_080516C8(s32 arg0, s32 arg1) {
    u32 temp_r4;
    temp_r4 = arg1;
    temp_r4 = temp_r4 << 0x10;
    do {
        F_08051650(arg0, ((u32)(temp_r4 << 8)) >> 0x18);
    } while (0);
    F_08051650(arg0, temp_r4 >> 0x18);
}

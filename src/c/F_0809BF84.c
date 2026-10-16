#include "global.h"

extern u32 UnkRam_03002EF0;

void F_0809BF84(void) {
    u16 *p0;
    F_08001DCC(0, 0, 0);
    F_08001DCC(1, 240 << 1, 112);
    p0 = (u16 *)&UnkRam_03002EF0;
    p0[90] = 1;
    p0[176] = 1;
}

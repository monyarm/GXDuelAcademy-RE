#include "global.h"

void F_0809E2D8(void) {
    int new_var;
    volatile u16 *v0;
    u16 *p0;
    p0 = (u16 *)(&(*((vu16 *)&REG_WIN0H)));
    *p0 = 1260;
    ((u16 *)(&(*((vu16 *)&REG_WIN0H))))[2] = 23708;
    ;
    *((u16 *)((((u32)(&(*((vu16 *)&REG_WIN0H)))) + 4) + 4)) = 16191;
    *((u16 *)(((((u32)(&(*((vu16 *)&REG_WIN0H)))) + 4) + 4) + 2)) = 16159;
    v0 = (u16 *)&REG_DISPCNT;
    *v0 = (*v0) | ((128 << 2) << 4);
    *((u16 *)(&(*((vu16 *)&REG_BLDY)))) = 6;
    *((u16 *)(((u32)(&(*((vu16 *)&REG_BLDY)))) - 4)) = 16328;
    return 16328;
}

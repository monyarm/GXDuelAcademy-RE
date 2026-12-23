#include "global.h"

extern u32 UnkRam_03003280;

u32 StartMessage(u32 a0, u32 a1) {
    u16 *p0;
    p0 = (u16 *)&UnkRam_03003280;
    *p0 = 0;
    p0[1] = 0;
    ((s32 *)&UnkRam_03003280)[1] = a0;
    p0[4] = a1;
    return a0;
}

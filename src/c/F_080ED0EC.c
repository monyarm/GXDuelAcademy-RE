#include "global.h"

extern u32 MapBand;

s32 F_080ED0EC(u32 a0) {
    u16 *v0;
    s32 v1;
    if (a0 << 16 == 0) {
        v0 = (u16 *)MapBand;
        v1 = 128 << 2 | ((u16 *)MapBand)[6];
    } else {
        v0 = (u16 *)MapBand;
        v1 = 64767 & ((u16 *)MapBand)[6];
    }
    v0[6] = v1;
    return v1;
}

#include "global.h"

s32 F_08015A24(u32 a0, u32 a1) {
    u8 sp0[12];
    F_080159B8(a0, a1, sp0, 24);
    return (u32)(((u8 *)sp0)[3] << 28) >> 28;
}

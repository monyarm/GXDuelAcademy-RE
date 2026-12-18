// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void F_080F0F38(u32 a0) {
    u8 *p0;
    p0 = (u8 *)&SoundDriver;
    *(u16 *)((u32)&SoundDriver + (217 << 2)) = 65279 & *(u16 *)((u32)&SoundDriver + (217 << 2));
    p0[897] = 16;
    p0[224 << 2] = a0;
}

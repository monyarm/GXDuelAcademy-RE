#include "global.h"
#include "structs/SoundDriver.h"


s32 F_080F0E90(u32 a0) {
    u8 *p0;
    p0 = (u8 *)&SoundDriver;
    if ((128 & *(u16 *)((u32)&SoundDriver + (217 << 2))) != 0 && p0[897] != a0) {
        *(u16 *)((u32)&SoundDriver + (217 << 2)) = 1024 | *(u16 *)((u32)&SoundDriver + (217 << 2));
        p0[897] = a0;
        p0[224 << 2] = 64;
        return *(s16 *)((u32)&SoundDriver + 874 + 0);
    } else {
        return -1;
    }
}

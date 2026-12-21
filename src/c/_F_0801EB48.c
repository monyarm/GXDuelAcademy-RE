#include "global.h"

extern u8 UnkRam_020214E0;
s32 F_08009EA0(void);
struct Overlay
{
    u8 pad[0x910];
    u8 f;
};

void F_0801EB48(void) {
    if (F_08009EA0() != 0) {
        struct Overlay *p = (struct Overlay *)&UnkRam_020214E0;
        u32 mask = 0x20;
        p->f &= ~mask;
    }
}

#include "global.h"

extern u8 BaseMemoryAddr;
extern u32 UnkRam_02019D70;

struct Off0
{
    u8 _pad0[1];
    u8 m1;
};
s32 F_080C7FD4(void) {
    s32 v0;
    if (((struct Off0 *)&UnkRam_02019D70)->m1 != 0) {
        F_080C6EF8(((struct Off0 *)&UnkRam_02019D70)->m1);
        v0 = (u16)F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1);
    } else {
        F_080C7AA4(0);
        ((struct Off0 *)&UnkRam_02019D70)->m1 = ((struct Off0 *)&UnkRam_02019D70)->m1 + 1;
        v0 = 0;
    }
    return v0;
}

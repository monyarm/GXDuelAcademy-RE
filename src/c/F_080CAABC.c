#include "global.h"

extern u8 BaseMemoryAddr;
extern u32 UnkRam_02019DB0;

struct Off0
{
    u8 _pad0[1];
    u8 m1;
};
s32 F_080CAABC(void) {
    s32 v0;
    F_080CA2F8();
    if (F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1) == 0) {
        v0 = 0;
    } else {
        ((struct Off0 *)&UnkRam_02019DB0)->m1 = ((struct Off0 *)&UnkRam_02019DB0)->m1 + 1;
        v0 = 1;
    }
    return v0;
}

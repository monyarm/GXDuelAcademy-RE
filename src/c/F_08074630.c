#include "global.h"

extern u32 UnkRam_02019EF0;

struct Off0
{
    u8 _pad0[2];
    u8 m2;
    u8 m3;
};
s32 F_08074630(void) {
    s32 v0;
    v0 = ((struct Off0 *)&UnkRam_02019EF0)->m2;
    if (v0 == 0) {
        if (F_0807414C(1) << 16 != 0) {
            ((struct Off0 *)&UnkRam_02019EF0)->m2 = v0;
            ((struct Off0 *)&UnkRam_02019EF0)->m3 = v0;
        }
        return 0;
    } else {
        return 1;
    }
}

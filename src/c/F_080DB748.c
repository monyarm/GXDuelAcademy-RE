#include "global.h"

extern s32 D_097F3AE0[];
extern u32 UnkRam_02019E60;

struct Off0
{
    u8 _pad0[1];
    u8 m1;
    u8 _pad1[1];
    u8 m3;
    u8 m4;
};
s32 F_080DB748(void) {
    s32 v0;
    v0 = D_097F3AE0[((struct Off0 *)&UnkRam_02019E60)->m1];
    if (v0 != 0) {
        if (CallFunctionBxR0() << 16 != 0) {
            ((struct Off0 *)&UnkRam_02019E60)->m1 = ((struct Off0 *)&UnkRam_02019E60)->m1 + 1;
            ((struct Off0 *)&UnkRam_02019E60)->m3 = 0;
            ((struct Off0 *)&UnkRam_02019E60)->m4 = 0;
        }
        return 0;
    } else {
        ((struct Off0 *)&UnkRam_02019E60)->m1 = v0;
        ((struct Off0 *)&UnkRam_02019E60)->m3 = v0;
        ((struct Off0 *)&UnkRam_02019E60)->m4 = v0;
        return 1;
    }
}

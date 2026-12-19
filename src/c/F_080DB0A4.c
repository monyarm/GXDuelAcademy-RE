#include "global.h"

extern s32 D_097F3ABC[];
extern u32 UnkRam_02019E60;

struct Off0
{
    u8 _pad0[1];
    u8 m1;
    u8 _pad1[1];
    u8 m3;
    u8 m4;
    u8 _pad2[5];
    u8 m10;
    u8 m11;
    u8 _pad3[2];
    u16 m14;
};
struct Struct0
{
    u8 _pad0[1];
    u8 field_1;
    u8 _pad1[1];
    u8 field_3;
    u8 field_4;
    u8 _pad2[5];
    u8 field_10;
    u8 field_11;
    u8 _pad3[2];
    u16 field_14;
};
s32 F_080DB0A4(void) {
    s32 v0;
    v0 = D_097F3ABC[((struct Off0 *)&UnkRam_02019E60)->m1];
    if (v0 != 0) {
        if (CallFunctionBxR0() << 16 != 0) {
            ((struct Off0 *)&UnkRam_02019E60)->m1 = ((struct Off0 *)&UnkRam_02019E60)->m1 + 1;
            ((struct Off0 *)&UnkRam_02019E60)->m3 = 0;
            ((struct Off0 *)&UnkRam_02019E60)->m4 = 0;
            ((struct Off0 *)&UnkRam_02019E60)->m10 = 0;
            ((struct Off0 *)&UnkRam_02019E60)->m11 = 0;
            ((struct Off0 *)&UnkRam_02019E60)->m14 = 0;
        }
        return 0;
    } else {
        ((struct Off0 *)&UnkRam_02019E60)->m1 = v0;
        ((struct Off0 *)&UnkRam_02019E60)->m3 = v0;
        ((struct Off0 *)&UnkRam_02019E60)->m4 = v0;
        return 1;
    }
}

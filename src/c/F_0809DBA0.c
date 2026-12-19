#include "global.h"

extern u32 UnkRam_03003280;

struct Struct0
{
    u16 field_0;
    u16 field_2;
    s32 field_4;
    u16 field_8;
};
u32 F_0809DBA0(u32 a0, u32 a1) {
    u16 *p0;
    p0 = (u16 *)&UnkRam_03003280;
    *p0 = 0;
    p0[1] = 0;
    ((s32 *)&UnkRam_03003280)[1] = a0;
    p0[4] = a1;
    return a0;
}

#include "global.h"

extern u32 UnkRam_020214E0;

struct B
{
    u8 a:5;
    u8 b:1;
    u8 c:2;
};

s32 F_0800E918(u32, u32, u32, u32);

void F_0801C534(void) {
    u16 *p0;
    u8 *p1;
    u32 v0, v1, v2, v3;

    p0 = (u16 *)&UnkRam_020214E0;
    p1 = (u16 *)&UnkRam_020214E0;
    v0 = (u32)*p0 >> 15;
    v2 = p0[1];
    v3 = p0[2];
    v1 = p0[3];
    F_0800E918(v0, v1, v2, v3);
    ((struct B *)(p1 + 0x910))->b = 0;
}

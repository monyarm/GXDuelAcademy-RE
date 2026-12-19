#include "global.h"

/* identical to F_0801C988 (matched), with its names changed by decompdecomp */
extern u32 UnkRam_020214E0;
extern u8 LifePoints[];

struct B
{
    u8 a:5;
    u8 b:1;
    u8 c:2;
};
struct C
{
    u8 a:2;
    u8 f:3;
    u8 b:3;
};
struct D
{
    u8 a:4;
    u8 f:1;
    u8 b:3;
};

s32 F_0800BB70(u16, u16);
s32 F_0800E918(u32, u16, u16, u16);

void F_0801F2DC(void) {
    u16 *p0;
    u8 *p1;
    p0 = (u16 *)&UnkRam_020214E0;
    p1 = (u8 *)&UnkRam_020214E0;
    F_0800BB70(p0[1], p0[2]);
    ((struct B *)(p1 + 0x910))->b = 0;
}

void F_0801C92C(void);

void F_0801C5D4(void);

void F_0801C534(void);

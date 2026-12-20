#include "global.h"
#include "structs/SysState.h"

extern u32 UnkRam_020214E0;

extern u8 UnkRam_02020C20[];

extern u8 LifePoints[];

extern u8 SysState_[] asm("SysState");

struct B
{
    u8 a:5;
    u8 b:1;
    u8 c:2;
};

s32 SetCardFlag(u32, u32, u16);

void ActionTakeControl(void) {
    u8 *p1;
    short new_var;
    s32 v;
    p1 = (u8 *)(&UnkRam_020214E0);
    v = *((u16 *)(p1 + 2));
    new_var = v;
    SetCardFlag(((((u32)(v & 0x80)) << 16) >> 14) >> 9, new_var & 0x7F, *((u16 *)(p1 + 4)));
    ((struct B *)(p1 + 0x910))->b = 0;
}

void F_0801B9A0(void);

void F_0801BAA4(void);

#include "global.h"
#include "structs/DuelState.h"

struct PDD
{
    u8 pad0[0x2B23];
    u8 count:7;
    u8 countHi:1;
    u8 pad1[0x2B2C - 0x2B24];
    u16 list[1];
    u8 pad2[0x5669 - 0x2B2E];
    u8 flag0:1;
    u8 flag1:7;
};
extern struct PDD LifePoints;

struct DST
{
    u8 pad[0x1C];
    u32 f1C;
};
extern struct DST DuelState_ asm("DuelState");

struct B2
{
    u8 a;
    u8 b;
    u8 f0:1;
    u8 f1:7;
};

s32 IsSameNameCard(u32, u16);
void F_08071778(void);
void DrawDialogueNumber(s32, u32, s32);
void F_0806C578(s32, u32);

s32 F_08072110(s32 arg0, s32 arg1);

void F_08071890(struct B2 *arg0, u8 arg1, u8 arg2, u16 arg3) {
    arg0->a = arg1;
    arg0->b = arg2;
    arg0->f0 = arg3 & 1;
    F_08071778();
}

void F_08077F68(void);

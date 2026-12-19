#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"

s32 CallFunctionBxR0(void *);
void ObjAnimeSetAnim(s32, s32, s32);
void ObjAnimeDraw(s32, s32, s32, s32);
void FastClearMemory(void *, s32);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 __bss_end[];
extern u8 UnkRam_0202B038[];

typedef struct
{
    u8 unk[0x1C];
    u8 b0:3;
    u8 idx:3;
    u8 b1:2;
} TimedDuelScreen_t;
extern TimedDuelScreen_t TimedDuelScreen_ asm("TimedDuelScreen");
extern u32 D_097FD74C[];

void F_080EA6E4(u16 arg0);

s32 F_080EA480(void);

void F_080EAB8C(u32 arg0) {
    u32 x;
    u32 a;
    u32 b;

    x = arg0 << 16;
    a = (x & 0x30000) >> 16;
    b = x >> 18;
    ObjAnimeSetAnim(((u32)&UnkRam_0202B038), 1, 0);
    ObjAnimeDraw(((u32)&UnkRam_0202B038), ((a * 7 + 1) << 3) | ((b * 3 + 6) << 19), 0, 2);
}

void F_080EAF8C(void);

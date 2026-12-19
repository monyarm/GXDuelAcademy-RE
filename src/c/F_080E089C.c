#include "global.h"
#include "structs/TextState.h"

s32 F_080DFB34(u16 a0, s32 a1, s32 a2, u16 a3);
s32 F_080DFB58(u8 a0, s32 a1, s32 a2, u16 a3);
s32 __divsi3(s32 a0, s32 a1);
s32 __modsi3(s32 a0, s32 a1);

void F_080E089C(s32 a0, s32 a1, s32 a2, s32 a3) {
    s32 r5 = a0;
    s32 r7 = a1;
    s32 r4 = a3;
    u16 r6 = a2;

    do {
        r5 -= F_080DFB34((u16)(__modsi3(r4, 10) - 0x7DB1), r5, r7, r6);
        r4 = __divsi3(r4, 10);
    } while (r4 != 0);
}

void F_080E08DC(s32 a0, s32 a1, s32 a2, s32 a3);

typedef struct
{
    u8 pad0[0x10];
    u8 flags;
    u8 pad11[3];
    u32 f14;
    u8 pad18[8];
    u16 f20;
    u16 f22;
    u16 f24;
    u16 f26;
    u16 f28;
    u16 f2a;
} TextState_t;

extern TextState_t TextState_ asm("TextState");

void F_080E1218(s32 a0, s32 a1, u16 a2);
